#include "Game.h"

#include "Bitboard.h"
#include "Constants.h"
#include "Move.h"
#include "Notation.h"

#include <algorithm>
#include <cctype>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <ctime>
#include <sstream>
#include <stdexcept>

namespace akhara {

using namespace maharajah;

namespace {

long long now_ms() {
  using namespace std::chrono;
  return duration_cast<milliseconds>(steady_clock::now().time_since_epoch()).count();
}

std::string today() {
  const std::time_t t = std::time(nullptr);
  std::tm tm{ };
#ifdef _WIN32
  localtime_s(&tm, &t);
#else
  localtime_r(&t, &tm);
#endif
  char text[16];
  std::strftime(text, sizeof text, "%Y.%m.%d", &tm);
  return text;
}

char upper_letter(const Pieces piece) {
  return static_cast<char>(std::toupper(static_cast<unsigned char>(Fen::piece_chars[piece])));
}

int file_of(const Squares square) { return square % 8; }
int rank_of(const Squares square) { return 8 - square / 8; }

std::string seconds_text(const int ms) {
  std::ostringstream out;
  out << ms / 1000;
  if(ms % 1000) {
    std::string fraction = std::to_string(1000 + ms % 1000).substr(1);
    while(fraction.back() == '0') fraction.pop_back();
    out << '.' << fraction;
  }
  return out.str();
}

// a start position that orthodox chess tools can read: no fairy pieces, no variant sides
bool orthodox(const BoardState& state) {
  return !state.has_fairy_pieces() && !state.side_variant[white] && !state.side_variant[black];
}

// cutechess's comment after a move: "+0.34/18 4.45s" - the score in pawns from the
// mover's side ("+M3" / "-M3" for a mate in moves), the depth, the think time; without a
// score the time alone.
std::string move_comment(const GameRecord::MoveNote& note) {
  char time[32];
  std::snprintf(time, sizeof time, "%.2fs", note.time_ms / 1000.0);
  if(!note.score) return time;
  const Score& score = *note.score;
  char text[64];
  if(score.mate) {
    const int moves = Score::mate_score - std::abs(score.cp);
    std::snprintf(text, sizeof text, "%sM%d", score.cp > 0 ? "+" : "-", moves);
  } else {
    std::snprintf(text, sizeof text, "%+.2f", score.cp / 100.0);
  }
  std::string comment = text;
  if(score.depth > 0) comment += "/" + std::to_string(score.depth);
  return comment + " " + time;
}

}  // namespace

void PauseGate::hold() {
  std::lock_guard lock(mutex_);
  held_ = true;
}

void PauseGate::release() {
  {
    std::lock_guard lock(mutex_);
    held_ = false;
  }
  changed_.notify_all();
}

bool PauseGate::held() const {
  std::lock_guard lock(mutex_);
  return held_;
}

void PauseGate::wake() const {
  // the lock orders the caller's cancel flag before a waiter's next look at it
  { std::lock_guard lock(mutex_); }
  changed_.notify_all();
}

void PauseGate::wait(const std::atomic<bool>* cancel) const {
  std::unique_lock lock(mutex_);
  changed_.wait(lock, [&] { return !held_ || (cancel && cancel->load()); });
}

TimeControl parse_tc(const std::string& text) {
  if(text.rfind("nodes=", 0) == 0) {
    const std::string digits = text.substr(6);
    if(digits.empty() || digits.size() > 12 || !std::all_of(digits.begin(), digits.end(), [](const char c) { return c >= '0' && c <= '9'; }) ||
       std::stoll(digits) == 0)
      throw std::invalid_argument("bad limit '" + text + "' (expected nodes=N, 1 to 999999999999)");
    return { .base_ms = 0, .increment_ms = 0, .nodes = std::stoll(digits) };
  }
  const auto plus = text.find('+');
  const auto to_ms = [&](const std::string& part) {
    size_t used = 0;
    double seconds = -1;
    try {
      seconds = std::stod(part, &used);
    } catch(const std::exception&) {
    }
    if(used != part.size() || part.empty() || !(seconds >= 0) || seconds > 1e6)
      throw std::invalid_argument("bad time control '" + text + "' (expected SECONDS[+INCREMENT], e.g. 10+0.1, or nodes=N)");
    return static_cast<int>(std::lround(seconds * 1000));
  };
  TimeControl tc;
  tc.base_ms = to_ms(text.substr(0, plus));
  tc.increment_ms = plus == std::string::npos ? 0 : to_ms(text.substr(plus + 1));
  if(tc.base_ms <= 0) throw std::invalid_argument("time control '" + text + "' has no base time");
  return tc;
}

int nodes_timeout_ms(const long long nodes) {
  constexpr long long minute = 60'000;
  return static_cast<int>(std::min(minute + 10 * nodes, 60 * minute));
}

std::string format_tc(const TimeControl& tc) {
  if(tc.nodes > 0) return "nodes=" + std::to_string(tc.nodes);
  return seconds_text(tc.base_ms) + (tc.increment_ms ? "+" + seconds_text(tc.increment_ms) : "");
}

const char* termination_text(const Termination termination) {
  switch(termination) {
    case Termination::checkmate: return "checkmate";
    case Termination::stalemate: return "stalemate";
    case Termination::repetition: return "threefold repetition";
    case Termination::fifty_moves: return "fifty-move rule";
    case Termination::insufficient_material: return "insufficient material";
    case Termination::adjudicated_draw: return "draw adjudication";
    case Termination::adjudicated_resign: return "resign adjudication";
    case Termination::max_moves: return "move limit";
    case Termination::illegal_move: return "illegal move";
    case Termination::time_forfeit: return "time forfeit";
    case Termination::engine_failure: return "engine failure";
    case Termination::resignation: return "resignation";
    case Termination::false_claim: return "false result claim";
    case Termination::variant_rule: return "variant rule";
  }
  return "?";
}

const char* result_text(const Outcome outcome) {
  switch(outcome) {
    case Outcome::white_wins: return "1-0";
    case Outcome::black_wins: return "0-1";
    case Outcome::draw: return "1/2-1/2";
  }
  return "*";
}

std::string to_san(Board& board, const int move) {
  const Pieces piece = Move::get_move_piece(move);
  const Squares source = Move::get_move_source(move);
  const Squares target = Move::get_move_target(move);
  const bool capture = Move::get_move_capture(move);
  std::string san;

  if(Move::get_move_castling(move)) {
    san = file_of(target) > file_of(source) ? "O-O" : "O-O-O";
  } else if(piece == P || piece == p) {
    if(capture) {
      san += static_cast<char>('a' + file_of(source));
      san += 'x';
    }
    san += Notation::square_to_coordinates[target];
    if(Move::is_promotion(move)) {
      san += '=';
      san += upper_letter(Move::get_move_promoted(move));
    }
  } else {
    san += upper_letter(piece);
    // other legal moves of the same kind of piece to the same square
    MoveList list;
    board.generate_moves(list);
    bool rivals = false, same_file = false, same_rank = false;
    for(const int other : list) {
      if(other == move || Move::get_move_piece(other) != piece || Move::get_move_target(other) != target) continue;
      if(!board.make_move(other, TypeMove::all_moves)) continue;
      board.pop_state();
      const Squares from = Move::get_move_source(other);
      rivals = true;
      same_file |= file_of(from) == file_of(source);
      same_rank |= rank_of(from) == rank_of(source);
    }
    if(rivals) {
      if(!same_file) san += static_cast<char>('a' + file_of(source));
      else if(!same_rank) san += static_cast<char>('0' + rank_of(source));
      else san += Notation::square_to_coordinates[source];
    }
    if(capture) san += 'x';
    san += Notation::square_to_coordinates[target];
  }

  if(board.make_move(move, TypeMove::all_moves)) {
    if(board.in_check()) san += board.has_legal_move() ? '+' : '#';
    board.pop_state();
  }
  return san;
}

std::string to_pgn(const GameRecord& record) {
  std::string variant_tag;
  if(record.variant.empty()) {
    Board board;
    if(!board.parse_fen(record.start_fen)) throw std::invalid_argument("invalid FEN in game record");
    if(!orthodox(board.state)) variant_tag = "akhara17";
  } else if(record.variant != "chess") {
    variant_tag = record.variant;
  }
  const bool standard_start = record.start_fen == Fen::start_position;

  std::ostringstream out;
  const auto tag = [&](const char* name, const std::string& value) {
    std::string escaped;
    for(const char ch : value) {
      if(ch == '"' || ch == '\\') escaped += '\\';
      escaped += ch;
    }
    out << '[' << name << " \"" << escaped << "\"]\n";
  };
  tag("Event", record.event);
  tag("Site", "?");
  tag("Date", record.date);
  tag("Round", record.round);
  tag("White", record.white);
  tag("Black", record.black);
  tag("Result", result_text(record.outcome));
  if(!variant_tag.empty()) tag("Variant", variant_tag);
  if(!standard_start) {
    tag("SetUp", "1");
    tag("FEN", record.start_fen);
  }
  // "-": no time control (PGN standard); the nodes in a tag of Akhara's own
  const auto time_control = [](const TimeControl& tc) { return tc.nodes > 0 ? std::string("-") : format_tc(tc); };
  if(record.white_tc == record.black_tc) {
    tag("TimeControl", time_control(record.white_tc));
    if(record.white_tc.nodes > 0) tag("NodesPerMove", std::to_string(record.white_tc.nodes));
  } else {
    tag("WhiteTimeControl", time_control(record.white_tc));
    tag("BlackTimeControl", time_control(record.black_tc));
    if(record.white_tc.nodes > 0) tag("WhiteNodesPerMove", std::to_string(record.white_tc.nodes));
    if(record.black_tc.nodes > 0) tag("BlackNodesPerMove", std::to_string(record.black_tc.nodes));
  }
  tag("PlyCount", std::to_string(record.san_moves.size()));
  const bool adjudicated = record.termination == Termination::adjudicated_draw ||
                           record.termination == Termination::adjudicated_resign ||
                           record.termination == Termination::max_moves;
  tag("Termination", record.termination == Termination::time_forfeit       ? "time forfeit"
                     : record.termination == Termination::illegal_move      ? "rules infraction"
                     : record.termination == Termination::engine_failure    ? "abandoned"
                     : adjudicated                                          ? "adjudication"
                                                                            : "normal");
  out << '\n';

  // movetext tokens, numbered from the start position's move number and side
  std::istringstream fields(record.start_fen);
  std::string field;
  int move_number = 1;
  bool white_to_move = true;
  for(int i = 0; i < 6 && fields >> field; ++i) {
    if(i == 1) white_to_move = field != "b";
    if(i == 5) move_number = std::max(1, std::atoi(field.c_str()));
  }

  std::vector<std::string> tokens;
  for(size_t i = 0; i < record.san_moves.size(); ++i) {
    if(white_to_move) tokens.push_back(std::to_string(move_number) + ".");
    else if(i == 0) tokens.push_back(std::to_string(move_number) + "...");
    tokens.push_back(record.san_moves[i]);
    if(i < record.notes.size()) tokens.push_back("{" + move_comment(record.notes[i]) + "}");
    if(!white_to_move) ++move_number;
    white_to_move = !white_to_move;
  }
  std::string comment = termination_text(record.termination);
  if(!record.detail.empty()) comment += ": " + record.detail;
  for(char& ch : comment)
    if(ch == '}' || ch == '\n') ch = ' ';
  tokens.push_back("{" + comment + "}");
  tokens.push_back(result_text(record.outcome));

  size_t column = 0;
  for(const auto& token : tokens) {
    if(column > 0 && column + 1 + token.size() > 80) {
      out << '\n';
      column = 0;
    } else if(column > 0) {
      out << ' ';
      ++column;
    }
    out << token;
    column += token.size();
  }
  out << "\n\n";
  return out.str();
}

GameRecord play_game(const EngineConfig& white_config, const EngineConfig& black_config, const GameConfig& config,
                     GameObserver* observer) {
  Engine white_engine(white_config), black_engine(black_config);
  return play_game(white_engine, black_engine, config, observer);
}

GameRecord play_game(Engine& white_engine, Engine& black_engine, const GameConfig& config, GameObserver* observer) {
  const auto rules = make_rules(config.variant);
  if(const auto error = rules->set_fen(config.start_fen)) throw std::invalid_argument(*error + ": " + config.start_fen);
  white_engine.set_rules(config.variant);
  black_engine.set_rules(config.variant);
  white_engine.set_cancel(config.cancel);
  black_engine.set_cancel(config.cancel);

  Engine* const engines[2]{ &white_engine, &black_engine };
  const TimeControl tcs[2]{ white_engine.config().tc.value_or(config.tc), black_engine.config().tc.value_or(config.tc) };

  GameRecord record;
  record.white = white_engine.config().name;
  record.black = black_engine.config().name;
  record.variant = config.variant;
  record.start_fen = config.start_fen;
  record.white_tc = tcs[white];
  record.black_tc = tcs[black];
  record.event = config.event;
  record.round = config.round;
  record.game_number = config.game_number;
  record.date = today();
  if(observer) observer->game_started(record);

  const auto finish = [&](const Outcome outcome, const Termination termination, std::string detail = {}) {
    record.outcome = outcome;
    record.termination = termination;
    record.detail = std::move(detail);
    if(observer) observer->game_finished(record);
    return record;
  };
  const auto loss_for = [](const Colors side) { return side == white ? Outcome::black_wins : Outcome::white_wins; };

  // a failed engine is stopped: whatever state it is in, the next game needs a new process
  const auto failure = [&](const Colors side, const Termination termination, const EngineError& e) {
    engines[side]->stop(0);
    return finish(loss_for(side), termination, e.what());
  };
  const auto cancelled = [&] {
    if(observer) observer->game_cancelled(record);
    return GameCancelled();
  };
  for(const Colors side : { white, black }) {
    try {
      engines[side]->start();
      engines[side]->new_game();
    } catch(const EngineError& e) {
      return failure(side, Termination::engine_failure, e);
    } catch(const EngineCancelled&) {
      throw cancelled();
    }
  }

  const Adjudication& adj = config.adjudication;
  int clocks[2]{ tcs[white].base_ms, tcs[black].base_ms };
  int draw_streak = 0;       // consecutive plies with a drawish score from the mover
  int resign_streak[2]{ };   // consecutive own moves with a losing score
  const int first_move_number = [&] {
    std::istringstream fields(config.start_fen);
    std::string field;
    int number = 1;
    for(int i = 0; i < 6 && fields >> field; ++i)
      if(i == 5) number = std::max(1, std::atoi(field.c_str()));
    return number;
  }();
  const bool black_starts = !rules->white_to_move();

  while(true) {
    // the position as the rules see it, before the side to move is asked
    if(const auto end = rules->game_end()) return finish(end->outcome, end->termination, end->detail);

    const int plies = static_cast<int>(record.uci_moves.size());
    // full moves completed by both sides since the start position
    const int full_moves = (plies + (black_starts ? 1 : 0)) / 2;
    if(adj.max_moves > 0 && full_moves >= adj.max_moves && rules->white_to_move() != black_starts)
      return finish(Outcome::draw, Termination::max_moves);

    // the time a game waits here is on nobody's clock: it runs only around engine.go
    if(config.pause && config.pause->held()) {
      if(observer) observer->game_paused(record);
      config.pause->wait(config.cancel);
      if(observer && !(config.cancel && config.cancel->load())) observer->game_resumed(record);
    }
    if(config.cancel && config.cancel->load()) throw cancelled();
    const Colors side = rules->white_to_move() ? white : black;
    Engine& engine = *engines[side];
    const long long before = now_ms();
    const long long nodes = tcs[side].nodes;
    // against an engine without a clock, the one with a clock is told its own for both
    const auto shown = [&](const Colors of) { return tcs[of].nodes > 0 ? side : of; };
    BestMove best;
    try {
      best = engine.go(config.start_fen, record.uci_moves, clocks[shown(white)], clocks[shown(black)],
                       tcs[shown(white)].increment_ms, tcs[shown(black)].increment_ms,
                       nodes > 0 ? nodes_timeout_ms(nodes) : clocks[side] + config.time_margin_ms, nodes);
    } catch(const EngineError& e) {
      if(nodes > 0) return failure(side, Termination::engine_failure, e);
      return failure(side, e.kind() == EngineError::Kind::timed_out ? Termination::time_forfeit : Termination::engine_failure, e);
    } catch(const EngineCancelled&) {
      // it moved only because it was told to: the game is not to go on from that
      throw cancelled();
    }
    const int elapsed = static_cast<int>(now_ms() - before);
    if(nodes == 0) clocks[side] -= elapsed;
    if(nodes == 0 && clocks[side] + config.time_margin_ms < 0)
      return finish(loss_for(side), Termination::time_forfeit, engine.config().name + " used " + std::to_string(elapsed) + " ms");

    if(best.resigned) return finish(loss_for(side), Termination::resignation, engine.config().name + " resigns");
    if(!best.claim.empty()) {
      // true when every legal move ends the game with the claimed result
      const std::string claimed = best.claim.substr(0, best.claim.find(' '));
      if(const auto forced = rules->forced_end()) {
        const char* result = forced->outcome == Outcome::white_wins ? "1-0" : forced->outcome == Outcome::black_wins ? "0-1" : "1/2-1/2";
        if(claimed == result) return finish(forced->outcome, forced->termination, engine.config().name + ": " + best.claim);
      }
      return finish(loss_for(side), Termination::false_claim, engine.config().name + ": " + best.claim);
    }

    const std::string san = rules->san(best.move);
    if(san.empty() || !rules->play(best.move)) return finish(loss_for(side), Termination::illegal_move, best.move);
    clocks[side] = std::max(clocks[side], 0) + tcs[side].increment_ms;
    record.uci_moves.push_back(best.move);
    record.san_moves.push_back(san);
    record.notes.push_back({ best.score, elapsed });

    if(observer) {
      MoveEvent event;
      event.ply = plies + 1;
      event.uci = best.move;
      event.san = san;
      event.fen = rules->fen();
      event.score = best.score;
      event.time_ms = elapsed;
      event.white_clock_ms = clocks[white];
      event.black_clock_ms = clocks[black];
      observer->move_played(record, event);
    }

    // adjudication on the scores the engines report
    if(adj.resign_move_count > 0) {
      if(best.score && best.score->cp <= -adj.resign_score) {
        if(++resign_streak[side] >= adj.resign_move_count)
          return finish(loss_for(side), Termination::adjudicated_resign, engine.config().name + " score " + std::to_string(best.score->cp));
      } else {
        resign_streak[side] = 0;
      }
    }
    if(adj.draw_move_count > 0) {
      const int move_number = first_move_number + (plies + (black_starts ? 1 : 0)) / 2;
      if(best.score && std::abs(best.score->cp) <= adj.draw_score && move_number >= adj.draw_move_number) {
        if(++draw_streak >= 2 * adj.draw_move_count) return finish(Outcome::draw, Termination::adjudicated_draw);
      } else {
        draw_streak = 0;
      }
    }
  }
}

}  // namespace akhara
