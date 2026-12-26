// The xboard/CECP side of Engine: handshake, new game, and a move asked in force mode
// (protocol version 2) or by sending the opponent's move (version 1: an engine that sends
// no features and does not answer "uci"). The UCI side and the process layer are in
// Engine.cpp.

#include "Rules.h"
#include "Constants.h"
#include "Engine.h"
#include "Game.h"
#include "MoveList.h"

#include <algorithm>
#include <cctype>
#include <chrono>
#include <cstring>
#include <sstream>

namespace akhara {

using namespace maharajah;

namespace {

long long now_ms() {
  using namespace std::chrono;
  return duration_cast<milliseconds>(steady_clock::now().time_since_epoch()).count();
}

bool parse_int(const std::string& text, long long& value) {
  try {
    size_t used = 0;
    value = std::stoll(text, &used);
    return used == text.size();
  } catch(const std::exception&) {
    return false;
  }
}

// "10", "0.1": seconds as xboard's level takes the increment
std::string seconds_text(const int ms) {
  std::string text = std::to_string(ms / 1000);
  if(ms % 1000) {
    std::string fraction = std::to_string(1000 + ms % 1000).substr(1);
    while(fraction.back() == '0') fraction.pop_back();
    text += '.' + fraction;
  }
  return text;
}

// "level 0 BASE INC": BASE in minutes, "M:SS" when it is not whole minutes
std::string level_command(const int base_ms, const int increment_ms) {
  const int seconds = std::max(base_ms, 0) / 1000;
  std::string base = std::to_string(seconds / 60);
  if(seconds % 60) base += ':' + std::string(seconds % 60 < 10 ? "0" : "") + std::to_string(seconds % 60);
  // a clock under a second would read as no time at all
  if(seconds == 0) base = "0:01";
  return "level 0 " + base + ' ' + seconds_text(std::max(increment_ms, 0));
}

// the rules after `moves` from `start_fen`; nothing when the FEN or a move does not parse
std::unique_ptr<Rules> replay(const std::string& variant, const std::string& start_fen,
                              const std::vector<std::string>& moves) {
  auto rules = make_rules(variant);
  if(rules->set_fen(start_fen)) return nullptr;
  for(const auto& move : moves)
    if(!rules->play(move)) return nullptr;
  return rules;
}

}  // namespace

std::vector<std::pair<std::string, std::string>> parse_feature_line(const std::string& line) {
  std::vector<std::pair<std::string, std::string>> features;
  if(line.rfind("feature ", 0) != 0) return features;
  size_t i = 8;
  while(i < line.size()) {
    while(i < line.size() && line[i] == ' ') ++i;
    const size_t eq = line.find('=', i);
    if(eq == std::string::npos) break;
    std::string name = line.substr(i, eq - i);
    std::string value;
    i = eq + 1;
    if(i < line.size() && line[i] == '"') {
      const size_t close = line.find('"', i + 1);
      value = line.substr(i + 1, close == std::string::npos ? std::string::npos : close - i - 1);
      i = close == std::string::npos ? line.size() : close + 1;
    } else {
      const size_t end = std::min(line.find(' ', i), line.size());
      value = line.substr(i, end - i);
      i = end;
    }
    if(!name.empty() && name.find(' ') == std::string::npos) features.emplace_back(std::move(name), std::move(value));
  }
  return features;
}

std::optional<EngineOption> parse_xboard_option(const std::string& value) {
  static constexpr const char* types[]{ "spin", "slider", "check", "string", "file", "path", "combo", "button", "save", "reset" };
  // the first " -TYPE" that is followed by a space or the end
  for(size_t at = value.find(" -"); at != std::string::npos; at = value.find(" -", at + 1)) {
    const size_t start = at + 2;
    const size_t end = std::min(value.find(' ', start), value.size());
    const std::string type = value.substr(start, end - start);
    if(std::find(std::begin(types), std::end(types), type) == std::end(types)) continue;
    EngineOption option;
    option.name = value.substr(0, at);
    const std::string rest = end < value.size() ? value.substr(end + 1) : "";
    if(type == "spin" || type == "slider") {
      option.type = "spin";
      std::istringstream in(rest);
      std::string word;
      long long number{ };
      if(in >> word) option.default_value = word;
      if(in >> word && parse_int(word, number)) option.min = number;
      if(in >> word && parse_int(word, number)) option.max = number;
    } else if(type == "check") {
      option.type = "check";
      option.default_value = rest.rfind('1', 0) == 0 ? "true" : "false";
    } else if(type == "combo") {
      option.type = "combo";
      size_t from = 0;
      while(true) {
        const size_t sep = rest.find(" /// ", from);
        std::string choice = rest.substr(from, sep == std::string::npos ? std::string::npos : sep - from);
        if(!choice.empty() && choice.front() == '*') {
          choice.erase(0, 1);
          option.default_value = choice;
        }
        option.vars.push_back(choice);
        if(sep == std::string::npos) break;
        from = sep + 5;
      }
      if(option.default_value.empty() && !option.vars.empty()) option.default_value = option.vars.front();
    } else if(type == "button" || type == "save" || type == "reset") {
      option.type = "button";
    } else {
      option.type = "string";
      option.default_value = rest;
    }
    if(option.name.empty()) return std::nullopt;
    return option;
  }
  return std::nullopt;
}

std::optional<Score> parse_thinking_score(const std::string& line) {
  std::istringstream in(line);
  std::string ply, score, time, nodes;
  if(!(in >> ply >> score >> time >> nodes)) return std::nullopt;
  long long number{ }, value{ }, depth{ };
  // WinBoard allows a non-digit after the depth ("12&")
  const auto digits = std::find_if(ply.begin(), ply.end(), [](const char c) { return !std::isdigit(static_cast<unsigned char>(c)); });
  if(digits == ply.begin() || !parse_int(std::string(ply.begin(), digits), depth)) return std::nullopt;
  if(!parse_int(score, value) || !parse_int(time, number) || !parse_int(nodes, number)) return std::nullopt;
  const int plies = static_cast<int>(std::clamp(depth, 0LL, 10000LL));
  constexpr long long mate = 100000;
  if(value >= mate) return Score{ static_cast<int>(Score::mate_score - std::min(value - mate, mate - 1)), true, plies };
  if(value <= -mate) return Score{ static_cast<int>(-Score::mate_score + std::min(-value - mate, mate - 1)), true, plies };
  return Score{ static_cast<int>(value), false, plies };
}

std::string xboard_move_to_uci(const std::string& start_fen, const std::vector<std::string>& moves, const std::string& text,
                               const std::string& variant) {
  const auto rules = replay(variant, start_fen, moves);
  if(!rules) return text;
  const std::string uci = rules->to_uci(text);
  return uci.empty() ? text : uci;
}

void Engine::ping(const int timeout_ms) {
  if(!xboard_.ping) return;
  const std::string pong = "pong " + std::to_string(++xboard_.pings);
  send("ping " + std::to_string(xboard_.pings));
  const long long deadline = now_ms() + timeout_ms;
  while(true) {
    auto line = read_line(deadline);
    if(!line) throw EngineError(EngineError::Kind::timed_out, config_.name + ": no " + pong + " within " + std::to_string(timeout_ms) + " ms");
    if(*line == pong) return;
  }
}

void Engine::start_xboard(const int timeout_ms) {
  options_.clear();
  variants_.clear();
  // a process started again is the same engine: no need to wait 4 s for features again
  const bool version_1 = xboard_.version == 1;
  xboard_ = { };
  send("xboard");
  send("protover 2");
  if(version_1) {
    xboard_.version = 1;
    return;
  }
  // protocol version 2 engines answer at once; one that says done=0 may take the whole
  // timeout. One that sends no feature within 2 s is a version 1 engine or a UCI engine set
  // to xboard by mistake, which would never move: "uci" tells them apart, only the latter
  // answers uciok (within 2 s more; a late feature still makes it version 2)
  constexpr int features_ms = 2000;
  long long deadline = now_ms() + std::min(timeout_ms, features_ms);
  bool asked_for_time = false, any_feature = false, asked_uci = false;
  while(true) {
    auto line = read_line(deadline);
    if(!line) {
      if(asked_for_time)
        throw EngineError(EngineError::Kind::timed_out, config_.name + ": no feature done=1 within " + std::to_string(timeout_ms) + " ms");
      if(any_feature) break;
      if(asked_uci) {
        // version 1 has neither options nor ping
        xboard_.version = 1;
        return;
      }
      asked_uci = true;
      send("uci");
      deadline = now_ms() + std::min(timeout_ms, features_ms);
      continue;
    }
    if(asked_uci && !any_feature && *line == "uciok")
      throw EngineError(EngineError::Kind::protocol,
                        config_.name + ": does not speak xboard (no feature after protover 2, but uciok after uci); set its protocol to UCI");
    bool done = false;
    const auto features = parse_feature_line(*line);
    if(!features.empty()) any_feature = true;
    for(const auto& [name, value] : features) {
      const bool on = value == "1";
      if(name == "done") {
        if(on) done = true;
        else {
          asked_for_time = true;
          deadline = now_ms() + timeout_ms;
        }
      } else if(name == "setboard") xboard_.setboard = on;
      else if(name == "usermove") xboard_.usermove = on;
      else if(name == "san") xboard_.san = on;
      else if(name == "ping") xboard_.ping = on;
      else if(name == "reuse") xboard_.reuse = value != "0";
      else if(name == "myname") id_name_ = value;
      else if(name == "variants") {
        std::istringstream names(value);
        for(std::string game; std::getline(names, game, ',');) {
          std::erase(game, ' ');
          // "10x8+0_capablanca": the board and hand size before the name
          if(const auto size = game.find('_'); size != std::string::npos && std::isdigit(static_cast<unsigned char>(game[0])))
            game.erase(0, size + 1);
          if(!game.empty()) variants_.push_back(game);
        }
      }
      else if(name == "option") {
        if(auto option = parse_xboard_option(value)) options_.push_back(std::move(*option));
      }
      send("accepted " + name);
    }
    if(done) break;
  }
  for(const auto& [name, value] : config_.options) {
    const auto advertised = std::find_if(options_.begin(), options_.end(), [&](const EngineOption& o) { return o.name == name; });
    std::string sent = value;
    if(advertised != options_.end() && advertised->type == "check") {
      std::string lower = value;
      for(char& c : lower) c = static_cast<char>(std::tolower(static_cast<unsigned char>(c)));
      if(lower == "true") sent = "1";
      else if(lower == "false") sent = "0";
    }
    if(advertised != options_.end() && advertised->type == "button") send("option " + name);
    else send("option " + name + "=" + sent);
  }
  ping(timeout_ms);
}

void Engine::new_game_xboard(const int timeout_ms) {
  // reuse=0: the engine wants a new process for every game. Without ping nothing tells
  // where the last game's output ends: a result announced after the mating move ("0-1
  // {Black mates}") would be read as a claim in the next game
  if((!xboard_.reuse || !xboard_.ping) && xboard_.games > 0) {
    stop();
    start(timeout_ms);
  }
  send("new");
  if(!config_.variant.empty()) send("variant " + config_.variant);
  // a version 1 engine is left to answer the moves it gets (go_xboard)
  if(xboard_.version > 1) send("force");
  send("post");
  send("easy");
  ping(timeout_ms);
  ++xboard_.games;
  xboard_.fresh = true;
  xboard_.start_fen.clear();
  xboard_.moves.clear();
}

BestMove Engine::go_xboard(const std::string& start_fen, const std::vector<std::string>& moves, const int white_ms,
                           const int black_ms, const int white_increment_ms, const int black_increment_ms,
                           const int timeout_ms) {
  const auto rules = make_rules(rules_variant_);
  if(rules->set_fen(start_fen))
    throw EngineError(EngineError::Kind::protocol, config_.name + ": bad start position " + start_fen);
  const bool continues = !xboard_.fresh && xboard_.start_fen == start_fen && xboard_.moves.size() <= moves.size() &&
                         std::equal(xboard_.moves.begin(), xboard_.moves.end(), moves.begin());
  if(!xboard_.fresh && !continues) new_game_xboard(10000);

  const bool white_to_move = rules->white_to_move() == (moves.size() % 2 == 0);
  if(xboard_.fresh) {
    send(white_to_move ? level_command(white_ms, white_increment_ms) : level_command(black_ms, black_increment_ms));
    if(start_fen != rules->start_fen()) {
      if(!xboard_.setboard)
        throw EngineError(EngineError::Kind::protocol, config_.name + ": cannot start from a position (no setboard feature)");
      send("setboard " + start_fen);
    }
    xboard_.fresh = false;
    xboard_.start_fen = start_fen;
  }

  const int own_ms = white_to_move ? white_ms : black_ms, other_ms = white_to_move ? black_ms : white_ms;
  const auto send_clocks = [&] {
    send("time " + std::to_string(std::max(own_ms, 0) / 10));
    send("otim " + std::to_string(std::max(other_ms, 0) / 10));
  };
  // Version 2: the moves the engine has not seen in force mode (after its own move it would
  // think on the opponent's), then go. Version 1, as xboard itself plays: the opponent's
  // move alone, which the engine answers; simple engines (MicroChess) have no force mode
  // and would move twice. Go only starts the game, or follows several moves at once.
  const size_t unseen = moves.size() - xboard_.moves.size();
  const bool answers_move = xboard_.version == 1 && unseen == 1;
  if(answers_move) send_clocks();
  else if(xboard_.version > 1 || unseen > 1) send("force");
  for(size_t i = 0; i < moves.size(); ++i) {
    const std::string san = rules->san(moves[i]);
    if(san.empty()) throw EngineError(EngineError::Kind::protocol, config_.name + ": cannot replay " + moves[i]);
    if(i >= xboard_.moves.size()) send((xboard_.usermove ? "usermove " : "") + (xboard_.san ? san : shift_move_ranks(moves[i], config_.first_rank - 1)));
    rules->play(moves[i]);
  }
  xboard_.moves = moves;

  if(!answers_move) {
    send_clocks();
    send("go");
  }
  thinking_ = true;
  const struct Done {
    bool& thinking;
    ~Done() { thinking = false; }
  } done{ thinking_ };

  BestMove result;
  const long long deadline = now_ms() + timeout_ms;
  while(true) {
    auto line = read_line(deadline);
    if(!line) {
      // the engine is still thinking: it lost on time, and its process is of no further use
      kill_process();
      throw EngineError(EngineError::Kind::timed_out, config_.name + ": no move in time");
    }
    std::istringstream in(*line);
    std::string word;
    in >> word;
    if(word == "move") {
      std::string text;
      if(!(in >> text)) throw EngineError(EngineError::Kind::protocol, config_.name + ": malformed '" + *line + "'");
      // coordinates in the engine's rank numbering; SAN carries Fairy-Stockfish's
      const std::string written = xboard_.san ? text : shift_move_ranks(text, 1 - config_.first_rank);
      std::string uci = rules->to_uci(written);
      // version 1 engines that only promote to a queen may leave the letter out ("a7a8")
      if(uci.empty() && xboard_.version == 1) uci = rules->to_uci(written + 'q');
      result.move = uci.empty() ? text : uci;
      xboard_.moves.push_back(result.move);
      return result;
    }
    if(word == "resign") {
      result.resigned = true;
      return result;
    }
    if(word == "1-0" || word == "0-1" || word == "1/2-1/2") {
      result.claim = *line;
      return result;
    }
    // the engine refuses a move the referee accepted: it plays another game than Akhara
    if(line->rfind("Illegal move", 0) == 0) throw EngineError(EngineError::Kind::protocol, config_.name + ": " + *line);
    if(auto score = parse_thinking_score(*line)) result.score = score;
  }
}

}  // namespace akhara
