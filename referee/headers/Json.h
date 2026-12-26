#pragma once

#include "Engine.h"
#include "Rules.h"
#include "Tournament.h"

#include <iosfwd>
#include <string>

namespace akhara {

// The line protocol the UI reads from `akhara --json`: one JSON object per line on
// stdout, each with an "event" field (docs/PROTOCOL.md lists them). Lines are flushed
// as written.

// `text` as a JSON string literal, quotes included (UTF-8 passed through, control
// characters escaped).
std::string json_string(const std::string& text);

// {"event":"game", "variant", "files", "ranks", "hands", "start_fen",
//  "pieces":[{"letter","name","betza"}]}: the game the tournament plays.
std::string game_json(const GameDescription& game);

// {"event":"variants", "variants":[names], "file":[the names --variant-file defines]}
std::string variants_json(const std::vector<std::string>& variants, const std::vector<std::string>& file);

// {"event":"engine", "name", "author", "options":[...]} for a started engine.
std::string engine_json(const Engine& engine);

class JsonObserver : public TournamentObserver {
 public:
  explicit JsonObserver(std::ostream& out) : out_(out) {}

  void tournament_started(const std::vector<Pairing>& schedule) override;
  void game_started(const GameRecord& record) override;
  void move_played(const GameRecord& record, const MoveEvent& move) override;
  void game_finished(const GameRecord& record) override;
  void game_cancelled(const GameRecord& record) override;
  void game_paused(const GameRecord& record) override;
  void game_resumed(const GameRecord& record) override;
  void standings_updated(const std::vector<Standing>& standings, const GameRecord& last_game) override;
  void sprt_updated(const SprtStatus& status) override;
  void engine_warned(const EngineWarning& warning) override;

  // {"event":"tournament_finished","cancelled":..,"standings":[..]}
  void tournament_finished(const std::vector<Standing>& standings, bool cancelled);
  // {"event":"error","message":..}
  void error(const std::string& message);
  // any other complete line, e.g. engine_json
  void line(const std::string& json);

 private:
  std::ostream& out_;
};

}  // namespace akhara
