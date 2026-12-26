// Akhara Sparring: a small UCI engine for Akhara's tests, the only one besides
// Fairy-Stockfish that plays all 17 pieces of the base (and Maharajah's A, C, M with the
// per-side rules of FEN fields 7/8). It plays through the referee's own move generator
// (headers/Board.h), so its moves are legal by the same rules akhara judges them by.
//
// Search: iterative deepening, alpha-beta with principal variation search, a
// transposition table, null-move pruning, late move reductions, killer and history
// ordering, check extension, quiescence over captures and promotions.
// Evaluation (no network): material (Fairy-Stockfish's values for the custom pieces, see
// docs/BALANCE.md, on the scale rook = 500), mobility, pawn advance and passed pawns, the
// king behind its pawns in the middlegame and central in the endgame.
//
// Options: Hash (MB), Seed (0 = none: otherwise a small deterministic noise in the
// evaluation, so that two copies with different seeds play different games), Depth
// (0 = no limit: the deepest iteration, a weaker sparring partner when small).

#include "Bitboard.h"
#include "Board.h"
#include "Constants.h"
#include "Move.h"
#include "MoveList.h"

#include <algorithm>
#include <atomic>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <sstream>
#include <string>
#include <thread>
#include <vector>

using namespace maharajah;

namespace {

using Clock = std::chrono::steady_clock;

constexpr int max_ply = Limits::max_ply;
constexpr int infinity = Scores::infinity;
constexpr int mate_value = Scores::mate_value;
constexpr int mate_score = Scores::mate_score;

// Middlegame / endgame values of the white kinds, indexed by Pieces (P..K, then W..RFN):
// Fairy-Stockfish's values (docs/BALANCE.md) divided so that the rook is 500.
struct PieceValue {
  int mg, eg;
};

constexpr PieceValue value_of_kind(const Pieces white_kind) {
  switch(white_kind) {
  case P: return { 100, 130 };
  case N: return { 306, 310 };
  case B: return { 323, 331 };
  case R: return { 500, 500 };
  case Q: return { 994, 972 };
  case A: return { 778, 740 };
  case C: return { 877, 874 };
  case M: return { 1464, 1404 };
  case W: return { 146, 151 };
  case F: return { 146, 151 };
  case WN: return { 471, 490 };
  case FN: return { 471, 490 };
  case WFN: return { 651, 680 };
  case BW: return { 590, 546 };
  case RF: return { 682, 670 };
  case BWN: return { 980, 949 };
  case RFN: return { 1085, 1094 };
  default: return { 0, 0 };
  }
}

Pieces white_kind(const Pieces piece) {
  const int group = piece < PieceCount::game ? 0 : PieceCount::game;
  return to_piece(group + (piece - group) % PieceCount::per_side);
}

int value_mg(const Pieces piece) {
  return piece == no_pieces ? 0 : value_of_kind(white_kind(piece)).mg;
}

// phase weight of a piece: how much of the middlegame it carries (queen 4, rook 2, minor 1)
int phase_weight(const Pieces white_piece) {
  const int value = value_of_kind(white_piece).mg;
  if(white_piece == P || white_piece == K) return 0;
  return std::max(1, value / 250);
}

constexpr int full_phase = 24;

int file_of(const Squares square) {
  return square % 8;
}

// rank 0..7 as seen from `side` (0 = its own back rank)
int relative_rank(const Squares square, const Colors side) {
  const int rank_from_white = 7 - square / 8;
  return side == white ? rank_from_white : 7 - rank_from_white;
}

int centre_distance(const Squares square) {
  const int file = file_of(square), rank = square / 8;
  return std::max(std::abs(2 * file - 7), std::abs(2 * rank - 7)) / 2;
}

u64 file_mask(const int file) {
  return 0x0101010101010101ULL << file;
}

// squares in front of a pawn of `side` on `square`, on its file and the two beside it
u64 front_span(const Squares square, const Colors side) {
  const int file = file_of(square);
  u64 files = file_mask(file);
  if(file > 0) files |= file_mask(file - 1);
  if(file < 7) files |= file_mask(file + 1);
  const int rank_index = square / 8;  // 0 = rank 8
  u64 ahead{ };
  for(int r = 0; r < 8; ++r) {
    const bool in_front = side == white ? r < rank_index : r > rank_index;
    if(in_front) ahead |= 0xFFULL << (8 * r);
  }
  return files & ahead;
}

struct TtEntry {
  u64 key{ };
  int move{ };
  int16_t score{ };
  int8_t depth{ };
  uint8_t flag{ };
};

enum : uint8_t { tt_none, tt_exact, tt_lower, tt_upper };

class Engine {
 public:
  Engine() { resize_hash(16); }

  void resize_hash(const int mb) {
    const size_t count = std::max<size_t>(1024, static_cast<size_t>(mb) * 1024 * 1024 / sizeof(TtEntry));
    tt_.assign(count, TtEntry{ });
  }

  void clear() {
    std::fill(tt_.begin(), tt_.end(), TtEntry{ });
    for(auto& row : history_) row.fill(0);
  }

  bool set_position(const std::string& fen, const std::vector<std::string>& moves, std::string& error) {
    Board fresh;
    if(const auto parsed = fresh.parse_fen(fen); !parsed) {
      error = std::string(parsed.error());
      return false;
    }
    for(const auto& text : moves) {
      const int move = fresh.parse_move(text);
      fresh.remember_position();
      if(!move || !fresh.make_move(move, TypeMove::all_moves)) {
        error = "illegal move " + text;
        return false;
      }
    }
    board_ = fresh;
    return true;
  }

  struct SearchLimits {
    int64_t soft_ms{ -1 }, hard_ms{ -1 };
    int depth{ max_ply - 1 };
    uint64_t nodes{ };  // 0 = no limit
  };

  SearchLimits limits_for(const int64_t time_ms, const int64_t increment_ms, const int moves_to_go, const int64_t move_time_ms, const int depth) {
    SearchLimits limits;
    limits.depth = std::min(depth > 0 ? depth : max_ply - 1, max_depth_ > 0 ? max_depth_ : max_ply - 1);
    if(move_time_ms > 0) {
      limits.soft_ms = limits.hard_ms = std::max<int64_t>(1, move_time_ms - 10);
    } else if(time_ms >= 0) {
      const int64_t left = std::max<int64_t>(1, time_ms - 50);
      const int moves = moves_to_go > 0 ? std::min(moves_to_go, 30) : 30;
      const int64_t soft = left / moves + increment_ms * 3 / 4;
      limits.soft_ms = std::max<int64_t>(1, std::min(soft, left / 4));
      limits.hard_ms = std::max<int64_t>(1, std::min(limits.soft_ms * 3, left / 3));
    }
    return limits;
  }

  // Searches the position and returns the best move in UCI coordinates ("0000" if there is none).
  std::string search(const SearchLimits& limits, std::atomic<bool>& stop) {
    stop_ = &stop;
    limits_ = limits;
    start_ = Clock::now();
    nodes_ = 0;
    root_repetition_ = board_.repetition_index;
    for(auto& k : killers_) k = { 0, 0 };

    int best_move = first_legal_move();
    if(!best_move) return "0000";

    for(int depth = 1; depth <= limits_.depth; ++depth) {
      pv_length_.fill(0);
      const int score = negamax(-infinity, infinity, depth, 0, false);
      if(stopped()) break;
      if(pv_length_[0] > 0) best_move = pv_[0][0];
      report(depth, score);
      if(std::abs(score) > mate_score && depth > 2 * (mate_value - std::abs(score))) break;
      if(limits_.soft_ms >= 0 && elapsed_ms() > limits_.soft_ms / 2) break;
    }
    return Board::move_to_string(best_move);
  }

  int max_depth_{ 0 };
  unsigned seed_{ 0 };

 private:
  Board board_;
  std::vector<TtEntry> tt_;
  std::atomic<bool>* stop_{ };
  SearchLimits limits_;
  Clock::time_point start_;
  uint64_t nodes_{ };
  bool aborted_{ };
  int root_repetition_{ };
  std::array<std::array<int, max_ply + 1>, max_ply + 1> pv_{ };
  std::array<int, max_ply + 1> pv_length_{ };
  std::array<std::array<int, 2>, max_ply + 1> killers_{ };
  std::array<std::array<int, 64>, PieceCount::all> history_{ };

  int64_t elapsed_ms() const {
    return std::chrono::duration_cast<std::chrono::milliseconds>(Clock::now() - start_).count();
  }

  bool stopped() {
    if(aborted_) return true;
    // counted at every node: the same nodes give the same move on any machine
    if(limits_.nodes > 0 && nodes_ >= limits_.nodes) aborted_ = true;
    if((nodes_ & 1023) == 0) {
      if(stop_->load() || (limits_.hard_ms >= 0 && elapsed_ms() >= limits_.hard_ms)) aborted_ = true;
    }
    return aborted_;
  }

  int first_legal_move() {
    aborted_ = false;
    MoveList list;
    board_.generate_moves(list);
    for(const int move : list) {
      if(board_.make_move(move, TypeMove::all_moves)) {
        board_.pop_state();
        return move;
      }
    }
    return 0;
  }

  void report(const int depth, const int score) {
    const int64_t ms = elapsed_ms();
    std::ostringstream out;
    out << "info depth " << depth << " score ";
    if(const int mate = Scores::mate_in_moves(score); mate != 0) out << "mate " << mate;
    else out << "cp " << score;
    out << " nodes " << nodes_ << " nps " << (ms > 0 ? nodes_ * 1000 / ms : nodes_) << " time " << ms << " pv";
    for(int i = 0; i < pv_length_[0]; ++i) out << ' ' << Board::move_to_string(pv_[0][i]);
    std::cout << out.str() << std::endl;
  }

  // ---- evaluation ----

  int evaluate() const {
    const BoardState& s = board_.state;
    int mg[2]{ }, eg[2]{ }, phase = 0;
    const u64 occupancy = s.occupancies[both];

    for(int index = 0; index < PieceCount::all; ++index) {
      const Pieces piece = to_piece(index);
      const Pieces kind = white_kind(piece);
      const Colors side = piece_color(piece);
      const PieceValue value = value_of_kind(kind);
      u64 pieces = s.bitboards[piece];
      while(pieces) {
        const Squares square = pop_ls1b(pieces);
        if(kind == P) {
          const int rank = relative_rank(square, side);
          mg[side] += value.mg + rank * 4 - (file_of(square) == 0 || file_of(square) == 7 ? 8 : 0);
          eg[side] += value.eg + rank * rank * 3;
          if(!(front_span(square, side) & s.bitboards[colored(P, opponent(side))])) {
            mg[side] += rank * rank * 2;
            eg[side] += rank * rank * 6;
          }
        } else if(kind == K) {
          const int rank = relative_rank(square, side);
          const u64 shield = attack_tables.king[square] & s.bitboards[colored(P, side)];
          mg[side] += -rank * 20 + count_bits(shield) * 12 + (centre_distance(square) >= 2 ? 10 : 0);
          eg[side] += (3 - centre_distance(square)) * 12;
        } else {
          phase += phase_weight(kind);
          const u64 reach = get_piece_attacks(piece, square, occupancy) & ~s.occupancies[side];
          const int mobility = count_bits(reach);
          const int centre = 3 - centre_distance(square);
          mg[side] += value.mg + mobility * 3 + centre * 4;
          eg[side] += value.eg + mobility * 3 + centre * 3;
        }
      }
    }

    phase = std::min(phase, full_phase);
    const int mg_score = mg[white] - mg[black];
    const int eg_score = eg[white] - eg[black];
    int score = (mg_score * phase + eg_score * (full_phase - phase)) / full_phase;
    if(seed_) {
      u64 noise = (s.hash_key ^ (static_cast<u64>(seed_) * 0x9E3779B97F4A7C15ULL)) * 0xBF58476D1CE4E5B9ULL;
      noise ^= noise >> 31;
      score += static_cast<int>(noise % 21) - 10;
    }
    score += s.side == white ? 10 : -10;
    return s.side == white ? score : -score;
  }

  // ---- search ----

  TtEntry* probe(const u64 key) {
    TtEntry& entry = tt_[key % tt_.size()];
    return entry.key == key ? &entry : nullptr;
  }

  static int to_tt(const int score, const int ply) {
    if(score > mate_score) return score + ply;
    if(score < -mate_score) return score - ply;
    return score;
  }

  static int from_tt(const int score, const int ply) {
    if(score > mate_score) return score - ply;
    if(score < -mate_score) return score + ply;
    return score;
  }

  void store(const u64 key, const int move, const int score, const int depth, const uint8_t flag, const int ply) {
    TtEntry& entry = tt_[key % tt_.size()];
    if(entry.key != key || depth >= entry.depth || flag == tt_exact) {
      entry.key = key;
      if(move || entry.key != key) entry.move = move;
      entry.score = static_cast<int16_t>(to_tt(score, ply));
      entry.depth = static_cast<int8_t>(depth);
      entry.flag = flag;
    }
  }

  bool draw_by_rule() const {
    const BoardState& s = board_.state;
    if(board_.is_search_repetition(root_repetition_)) return true;
    if(s.standard_rules && s.halfmove >= 100) return true;
    return board_.is_insufficient_material();
  }

  int victim_of(const int move) const {
    if(Move::get_move_enpassant(move)) return value_mg(P);
    return value_mg(board_.state.piece_on(Move::get_move_target(move), opponent(board_.state.side)));
  }

  void order(MoveList& list, std::array<int, maharajah::Limits::max_moves>& keys, const int tt_move, const int ply) const {
    for(int i = 0; i < list.count; ++i) {
      const int move = list[i];
      int key = 0;
      if(move == tt_move) key = 1 << 30;
      else if(Move::get_move_capture(move) || Move::is_promotion(move)) {
        key = (1 << 28) + victim_of(move) * 16 - value_mg(Move::get_move_piece(move)) / 16;
        if(Move::is_promotion(move)) key += value_mg(Move::get_move_promoted(move));
      } else if(move == killers_[ply][0]) key = (1 << 27) + 1;
      else if(move == killers_[ply][1]) key = 1 << 27;
      else key = history_[Move::get_move_piece(move)][Move::get_move_target(move)];
      keys[i] = key;
    }
  }

  static int pick(MoveList& list, std::array<int, maharajah::Limits::max_moves>& keys, const int from) {
    int best = from;
    for(int i = from + 1; i < list.count; ++i)
      if(keys[i] > keys[best]) best = i;
    std::swap(list[from], list[best]);
    std::swap(keys[from], keys[best]);
    return list[from];
  }

  bool make(const int move, const TypeMove type) {
    board_.remember_position();
    if(!board_.make_move(move, type)) {
      board_.forget_position();
      return false;
    }
    return true;
  }

  void unmake() {
    board_.pop_state();
    board_.forget_position();
  }

  int quiescence(int alpha, const int beta, const int ply) {
    ++nodes_;
    pv_length_[ply] = 0;
    if(stopped()) return 0;
    if(ply >= max_ply) return evaluate();

    const bool in_check = board_.in_check();
    int best = -infinity;
    if(!in_check) {
      best = evaluate();
      if(best >= beta) return best;
      alpha = std::max(alpha, best);
    }

    MoveList list;
    board_.generate_moves(list, in_check ? TypeMove::all_moves : TypeMove::only_captures);
    std::array<int, maharajah::Limits::max_moves> keys{ };
    order(list, keys, 0, ply);
    int legal = 0;
    for(int i = 0; i < list.count; ++i) {
      const int move = pick(list, keys, i);
      if(!make(move, in_check ? TypeMove::all_moves : TypeMove::only_captures)) continue;
      ++legal;
      const int score = -quiescence(-beta, -alpha, ply + 1);
      unmake();
      if(aborted_) return 0;
      if(score > best) {
        best = score;
        if(score > alpha) {
          alpha = score;
          if(score >= beta) break;
        }
      }
    }
    if(in_check && legal == 0) return -mate_value + ply;
    return best;
  }

  int negamax(int alpha, int beta, int depth, const int ply, const bool after_null) {
    pv_length_[ply] = 0;
    const bool root = ply == 0;
    if(!root) {
      if(draw_by_rule()) return 0;
      // mate distance pruning
      alpha = std::max(alpha, -mate_value + ply);
      beta = std::min(beta, mate_value - ply - 1);
      if(alpha >= beta) return alpha;
    }
    if(ply >= max_ply) return evaluate();

    const bool in_check = board_.in_check();
    if(in_check) ++depth;
    if(depth <= 0) return quiescence(alpha, beta, ply);

    ++nodes_;
    if(stopped()) return 0;

    const bool pv_node = beta - alpha > 1;
    const u64 key = board_.state.hash_key;
    int tt_move = 0;
    if(const TtEntry* entry = probe(key)) {
      tt_move = entry->move;
      if(!root && !pv_node && entry->depth >= depth) {
        const int score = from_tt(entry->score, ply);
        if(entry->flag == tt_exact || (entry->flag == tt_lower && score >= beta) || (entry->flag == tt_upper && score <= alpha))
          return score;
      }
    }

    if(!pv_node && !in_check && !after_null && depth >= 3 && board_.state.non_pawn_pieces(board_.state.side) && evaluate() >= beta) {
      board_.make_null_move();
      board_.remember_position();
      const int reduction = 2 + depth / 4;
      const int score = -negamax(-beta, -beta + 1, depth - 1 - reduction, ply + 1, true);
      board_.forget_position();
      board_.pop_state();
      if(aborted_) return 0;
      if(score >= beta && std::abs(score) < mate_score) return beta;
    }

    MoveList list;
    board_.generate_moves(list);
    std::array<int, maharajah::Limits::max_moves> keys{ };
    order(list, keys, tt_move, ply);

    const int original_alpha = alpha;
    int best = -infinity, best_move = 0, legal = 0;
    for(int i = 0; i < list.count; ++i) {
      const int move = pick(list, keys, i);
      if(!make(move, TypeMove::all_moves)) continue;
      ++legal;
      const bool quiet = !Move::get_move_capture(move) && !Move::is_promotion(move);
      const bool gives_check = board_.in_check();

      int score;
      if(legal == 1) {
        score = -negamax(-beta, -alpha, depth - 1, ply + 1, false);
      } else {
        int reduction = 0;
        if(depth >= 3 && legal > 3 && quiet && !in_check && !gives_check) reduction = legal > 8 ? 2 : 1;
        score = -negamax(-alpha - 1, -alpha, depth - 1 - reduction, ply + 1, false);
        if(score > alpha && reduction) score = -negamax(-alpha - 1, -alpha, depth - 1, ply + 1, false);
        if(score > alpha && score < beta) score = -negamax(-beta, -alpha, depth - 1, ply + 1, false);
      }
      unmake();
      if(aborted_) return 0;

      if(score > best) {
        best = score;
        best_move = move;
        if(score > alpha) {
          alpha = score;
          pv_[ply][0] = move;
          for(int j = 0; j < pv_length_[ply + 1]; ++j) pv_[ply][j + 1] = pv_[ply + 1][j];
          pv_length_[ply] = pv_length_[ply + 1] + 1;
          if(score >= beta) {
            if(quiet) {
              if(killers_[ply][0] != move) {
                killers_[ply][1] = killers_[ply][0];
                killers_[ply][0] = move;
              }
              int& h = history_[Move::get_move_piece(move)][Move::get_move_target(move)];
              h = std::min(h + depth * depth, 1 << 20);
            }
            break;
          }
        }
      }
    }

    if(legal == 0) return in_check ? -mate_value + ply : 0;

    const uint8_t flag = best >= beta ? tt_lower : best > original_alpha ? tt_exact : tt_upper;
    store(key, best_move, best, depth, flag, ply);
    return best;
  }
};

}  // namespace

int main() {
  std::ios::sync_with_stdio(false);
  Engine engine;
  std::string fen{ Fen::start_position };
  std::vector<std::string> moves;
  std::atomic<bool> stop{ false };
  std::thread searcher;

  const auto finish_search = [&] {
    if(searcher.joinable()) {
      stop = true;
      searcher.join();
    }
    stop = false;
  };

  std::string line;
  while(std::getline(std::cin, line)) {
    std::istringstream in(line);
    std::string command;
    in >> command;
    if(command == "uci") {
      std::cout << "id name Akhara Sparring\nid author Akhara tests\n"
                << "option name Hash type spin default 16 min 1 max 1024\n"
                << "option name Seed type spin default 0 min 0 max 1000000\n"
                << "option name Depth type spin default 0 min 0 max 63\n"
                << "uciok" << std::endl;
    } else if(command == "isready") {
      std::cout << "readyok" << std::endl;
    } else if(command == "setoption") {
      finish_search();
      std::string word, name, value;
      bool in_value = false;
      in >> word;  // "name"
      while(in >> word) {
        if(word == "value") { in_value = true; continue; }
        auto& target = in_value ? value : name;
        target += (target.empty() ? "" : " ") + word;
      }
      try {
        if(name == "Hash") engine.resize_hash(std::clamp(std::stoi(value), 1, 1024));
        else if(name == "Seed") engine.seed_ = static_cast<unsigned>(std::stoul(value));
        else if(name == "Depth") engine.max_depth_ = std::clamp(std::stoi(value), 0, 63);
      } catch(const std::exception&) {
        std::cout << "info string bad value for " << name << std::endl;
      }
    } else if(command == "ucinewgame") {
      finish_search();
      engine.clear();
    } else if(command == "position") {
      finish_search();
      std::string kind, word, new_fen;
      std::vector<std::string> new_moves;
      in >> kind;
      if(kind == "startpos") {
        new_fen = std::string(Fen::start_position);
        in >> word;  // "moves", if any
      } else {
        while(in >> word && word != "moves") new_fen += (new_fen.empty() ? "" : " ") + word;
      }
      while(in >> word) new_moves.push_back(word);
      std::string error;
      if(engine.set_position(new_fen, new_moves, error)) {
        fen = new_fen;
        moves = new_moves;
      } else {
        std::cout << "info string " << error << std::endl;
      }
    } else if(command == "go") {
      finish_search();
      int64_t wtime = -1, btime = -1, winc = 0, binc = 0, movetime = -1;
      int movestogo = 0, depth = 0;
      uint64_t nodes = 0;
      bool infinite = false;
      std::string word;
      while(in >> word) {
        if(word == "infinite") infinite = true;
        else if(word == "wtime") in >> wtime;
        else if(word == "btime") in >> btime;
        else if(word == "winc") in >> winc;
        else if(word == "binc") in >> binc;
        else if(word == "movestogo") in >> movestogo;
        else if(word == "movetime") in >> movetime;
        else if(word == "depth") in >> depth;
        else if(word == "nodes") in >> nodes;
      }
      std::string error;
      engine.set_position(fen, moves, error);
      const bool white_to_move = [&] {
        std::istringstream f(fen);
        std::string placement, side;
        f >> placement >> side;
        return (side == "w") == (moves.size() % 2 == 0);
      }();
      const int64_t time = infinite ? -1 : white_to_move ? wtime : btime;
      const int64_t increment = white_to_move ? winc : binc;
      auto limits = engine.limits_for(time, increment, movestogo, infinite ? -1 : movetime, depth);
      limits.nodes = infinite ? 0 : nodes;
      searcher = std::thread([&engine, &stop, limits] {
        const std::string best = engine.search(limits, stop);
        std::cout << "bestmove " << best << std::endl;
      });
    } else if(command == "stop") {
      finish_search();
    } else if(command == "quit") {
      finish_search();
      return 0;
    }
  }
  finish_search();
  return 0;
}
