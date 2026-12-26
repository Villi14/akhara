#include "Json.h"

#include <cmath>
#include <cstdio>
#include <ostream>

namespace akhara {

namespace {

std::string number(const double value) {
  if(!std::isfinite(value)) return "null";
  char text[32];
  std::snprintf(text, sizeof text, "%.2f", value);
  return std::string(text) == "-0.00" ? "0.00" : text;
}

// stable names for the protocol; termination_text is for people
const char* termination_code(const Termination termination) {
  switch(termination) {
    case Termination::checkmate: return "checkmate";
    case Termination::stalemate: return "stalemate";
    case Termination::repetition: return "repetition";
    case Termination::fifty_moves: return "fifty_moves";
    case Termination::insufficient_material: return "insufficient_material";
    case Termination::adjudicated_draw: return "adjudicated_draw";
    case Termination::adjudicated_resign: return "adjudicated_resign";
    case Termination::max_moves: return "max_moves";
    case Termination::illegal_move: return "illegal_move";
    case Termination::time_forfeit: return "time_forfeit";
    case Termination::engine_failure: return "engine_failure";
    case Termination::resignation: return "resignation";
    case Termination::false_claim: return "false_claim";
    case Termination::variant_rule: return "variant_rule";
  }
  return "unknown";
}

std::string score_json(const std::optional<Score>& score) {
  if(!score) return "null";
  const std::string depth = score->depth > 0 ? ",\"depth\":" + std::to_string(score->depth) : "";
  if(score->mate) {
    const int moves = Score::mate_score - std::abs(score->cp);
    return "{\"mate\":" + std::to_string(score->cp > 0 ? moves : -moves) + depth + "}";
  }
  return "{\"cp\":" + std::to_string(score->cp) + depth + "}";
}

std::string standings_json(const std::vector<Standing>& standings) {
  std::string out = "[";
  for(size_t i = 0; i < standings.size(); ++i) {
    const Standing& s = standings[i];
    const EloEstimate e = estimate_elo(s);
    if(i) out += ',';
    out += "{\"name\":" + json_string(s.name) + ",\"wins\":" + std::to_string(s.wins) + ",\"draws\":" +
           std::to_string(s.draws) + ",\"losses\":" + std::to_string(s.losses) + ",\"points\":" + number(s.points()) +
           ",\"elo\":" + (e.elo ? number(*e.elo) : "null") + ",\"margin\":" + (e.margin ? number(*e.margin) : "null") +
           ",\"los\":" + number(e.los) + "}";
  }
  return out + "]";
}

std::string game_head(const char* event, const GameRecord& record) {
  return std::string("{\"event\":\"") + event + "\",\"game\":" + std::to_string(record.game_number);
}

}  // namespace

std::string json_string(const std::string& text) {
  std::string out = "\"";
  for(const char ch : text) {
    switch(ch) {
      case '"': out += "\\\""; break;
      case '\\': out += "\\\\"; break;
      case '\n': out += "\\n"; break;
      case '\r': out += "\\r"; break;
      case '\t': out += "\\t"; break;
      default:
        if(static_cast<unsigned char>(ch) < 0x20) {
          char code[8];
          std::snprintf(code, sizeof code, "\\u%04x", static_cast<unsigned>(static_cast<unsigned char>(ch)));
          out += code;
        } else out += ch;
    }
  }
  return out + '"';
}

std::string engine_json(const Engine& engine) {
  std::string out = "{\"event\":\"engine\",\"name\":" + json_string(engine.id_name()) +
                    ",\"author\":" + json_string(engine.id_author()) + ",\"options\":[";
  bool first = true;
  for(const auto& option : engine.options()) {
    if(!first) out += ',';
    first = false;
    out += "{\"name\":" + json_string(option.name) + ",\"type\":" + json_string(option.type) +
           ",\"default\":" + json_string(option.default_value);
    if(option.min) out += ",\"min\":" + std::to_string(*option.min);
    if(option.max) out += ",\"max\":" + std::to_string(*option.max);
    if(!option.vars.empty()) {
      out += ",\"vars\":[";
      for(size_t i = 0; i < option.vars.size(); ++i) out += (i ? "," : "") + json_string(option.vars[i]);
      out += ']';
    }
    out += '}';
  }
  return out + "]}";
}

std::string game_json(const GameDescription& game) {
  std::string out = "{\"event\":\"game\",\"variant\":" + json_string(game.variant) + ",\"board_style\":" +
                    json_string(game.board_style) + ",\"files\":" + std::to_string(game.files) + ",\"ranks\":" + std::to_string(game.ranks) +
                    ",\"hands\":" + (game.hands ? "true" : "false") + ",\"start_fen\":" + json_string(game.start_fen) +
                    ",\"pieces\":[";
  for(size_t i = 0; i < game.pieces.size(); ++i) {
    const auto& piece = game.pieces[i];
    out += std::string(i ? "," : "") + "{\"letter\":" + json_string(std::string(1, piece.letter)) +
           ",\"name\":" + json_string(piece.name) + ",\"betza\":" + json_string(piece.betza) + "}";
  }
  return out + "]}";
}

std::string variants_json(const std::vector<std::string>& variants, const std::vector<std::string>& file) {
  const auto list = [](const std::vector<std::string>& names) {
    std::string out = "[";
    for(size_t i = 0; i < names.size(); ++i) out += (i ? "," : "") + json_string(names[i]);
    return out + "]";
  };
  return "{\"event\":\"variants\",\"variants\":" + list(variants) + ",\"file\":" + list(file) + "}";
}

void JsonObserver::line(const std::string& json) { out_ << json << '\n' << std::flush; }

void JsonObserver::tournament_started(const std::vector<Pairing>& schedule) {
  std::string games = "[";
  for(size_t i = 0; i < schedule.size(); ++i) {
    const Pairing& p = schedule[i];
    if(i) games += ',';
    games += "{\"game\":" + std::to_string(p.game) + ",\"round\":" + std::to_string(p.round) + ",\"white\":" +
             std::to_string(p.white) + ",\"black\":" + std::to_string(p.black) + ",\"fen\":" + json_string(p.fen) + "}";
  }
  line("{\"event\":\"tournament_started\",\"schedule\":" + games + "]}");
}

void JsonObserver::game_started(const GameRecord& record) {
  line(game_head("game_started", record) + ",\"round\":" + json_string(record.round) + ",\"white\":" +
       json_string(record.white) + ",\"black\":" + json_string(record.black) + ",\"fen\":" + json_string(record.start_fen) +
       ",\"white_tc\":" + json_string(format_tc(record.white_tc)) + ",\"black_tc\":" + json_string(format_tc(record.black_tc)) +
       ",\"white_clock_ms\":" + std::to_string(record.white_tc.base_ms) +
       ",\"black_clock_ms\":" + std::to_string(record.black_tc.base_ms) + "}");
}

void JsonObserver::move_played(const GameRecord& record, const MoveEvent& move) {
  line(game_head("move", record) + ",\"ply\":" + std::to_string(move.ply) + ",\"uci\":" + json_string(move.uci) +
       ",\"san\":" + json_string(move.san) + ",\"fen\":" + json_string(move.fen) + ",\"score\":" + score_json(move.score) +
       ",\"time_ms\":" + std::to_string(move.time_ms) + ",\"white_clock_ms\":" + std::to_string(move.white_clock_ms) +
       ",\"black_clock_ms\":" + std::to_string(move.black_clock_ms) + "}");
}

void JsonObserver::game_finished(const GameRecord& record) {
  line(game_head("game_finished", record) + ",\"result\":" + json_string(result_text(record.outcome)) +
       ",\"termination\":\"" + termination_code(record.termination) + "\",\"reason\":" +
       json_string(termination_text(record.termination)) + ",\"detail\":" + json_string(record.detail) +
       ",\"pgn\":" + json_string(to_pgn(record)) + "}");
}

void JsonObserver::game_cancelled(const GameRecord& record) { line(game_head("game_cancelled", record) + "}"); }
void JsonObserver::game_paused(const GameRecord& record) { line(game_head("game_paused", record) + "}"); }
void JsonObserver::game_resumed(const GameRecord& record) { line(game_head("game_resumed", record) + "}"); }

void JsonObserver::standings_updated(const std::vector<Standing>& standings, const GameRecord& last_game) {
  line("{\"event\":\"standings\",\"after_game\":" + std::to_string(last_game.game_number) +
       ",\"standings\":" + standings_json(standings) + "}");
}

void JsonObserver::sprt_updated(const SprtStatus& status) {
  const char* decision = status.decision == SprtDecision::accept_h0   ? "\"H0\""
                         : status.decision == SprtDecision::accept_h1 ? "\"H1\""
                                                                      : "null";
  line("{\"event\":\"sprt\",\"llr\":" + number(status.llr) + ",\"lower\":" + number(status.lower) +
       ",\"upper\":" + number(status.upper) + ",\"decision\":" + decision + "}");
}

void JsonObserver::engine_warned(const EngineWarning& warning) {
  const char* kind = "";
  switch(warning.kind) {
    case EngineWarning::Kind::no_variant: kind = "no_variant"; break;
    case EngineWarning::Kind::other_variant: kind = "other_variant"; break;
    case EngineWarning::Kind::no_chess960: kind = "no_chess960"; break;
    case EngineWarning::Kind::repeated_failures: kind = "repeated_failures"; break;
    case EngineWarning::Kind::pgn_unwritten: kind = "pgn_unwritten"; break;
    case EngineWarning::Kind::pgn_incomplete: kind = "pgn_incomplete"; break;
  }
  line(std::string("{\"event\":\"warning\",\"kind\":\"") + kind + "\",\"engine\":" + json_string(warning.engine) +
       ",\"game\":" + json_string(warning.game) + ",\"value\":" + json_string(warning.value) +
       ",\"held\":" + (warning.held ? "true" : "false") + "}");
}

void JsonObserver::tournament_finished(const std::vector<Standing>& standings, const bool cancelled) {
  line(std::string("{\"event\":\"tournament_finished\",\"cancelled\":") + (cancelled ? "true" : "false") +
       ",\"standings\":" + standings_json(standings) + "}");
}

void JsonObserver::error(const std::string& message) {
  line("{\"event\":\"error\",\"message\":" + json_string(message) + "}");
}

}  // namespace akhara
