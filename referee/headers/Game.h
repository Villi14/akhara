#pragma once

#include "Board.h"
#include "Constants.h"
#include "Engine.h"
#include "Rules.h"

#include <atomic>
#include <condition_variable>
#include <mutex>
#include <optional>
#include <stdexcept>
#include <string>
#include <vector>

namespace akhara {

// Parses "SECONDS[+INCREMENT]" (cutechess style, e.g. "10+0.1", "60") or "nodes=N"; throws
// std::invalid_argument on anything else. `format_tc` writes the same.
TimeControl parse_tc(const std::string& text);
std::string format_tc(const TimeControl& tc);

// How long an engine may take over a move of `nodes` nodes before it counts as hanging (an
// engine failure, not a loss on time): a minute and 10 ms a node, an hour at most.
[[nodiscard]] int nodes_timeout_ms(long long nodes);

// Adjudication in the spirit of cutechess-cli; every rule is off while its count is 0.
// Scores are each engine's own report from its side's point of view.
struct Adjudication {
  // draw once both engines report |score| <= draw_score for draw_move_count consecutive
  // moves each, from full move draw_move_number on
  int draw_move_number{ };
  int draw_move_count{ };
  int draw_score{ };
  // an engine loses once it reports score <= -resign_score for resign_move_count
  // consecutive moves of its own
  int resign_move_count{ };
  int resign_score{ };
  // draw after this many full moves
  int max_moves{ };
};

// The UI's pause: while held, games wait before asking for their next move (no clock
// runs, the engine on move finishes its search first) and no new game starts.
// Thread-safe; it outlives every game that waits on it.
class PauseGate {
 public:
  void hold();
  void release();
  [[nodiscard]] bool held() const;
  // Wakes the waiters to look at their cancel flag again: call after setting it.
  void wake() const;
  // Blocks while held, until released or `cancel` is set.
  void wait(const std::atomic<bool>* cancel) const;

 private:
  mutable std::mutex mutex_;
  mutable std::condition_variable changed_;
  bool held_{ };
};

struct GameConfig {
  // the referee: empty = Akhara's own (the 17-piece base), otherwise a Fairy-Stockfish
  // variant (see make_rules); the engines are told the variant by their own options
  std::string variant;
  std::string start_fen{ maharajah::Fen::start_position };
  // for an engine without its own EngineConfig::tc
  TimeControl tc;
  // time an engine may overstep its clock before it loses on time
  int time_margin_ms{ };
  Adjudication adjudication;
  // PGN tags
  std::string event{ "Akhara" };
  std::string round{ "1" };
  // the game's number in its tournament (0 = none), copied to the record
  int game_number{ };
  // once true the game stops (GameCancelled), even while an engine thinks or starts
  const std::atomic<bool>* cancel{ };
  // checked before every move: while held the game waits (game_paused, game_resumed)
  const PauseGate* pause{ };
};

// Thrown by play_game when GameConfig::cancel is set; the game has no result.
class GameCancelled : public std::runtime_error {
 public:
  GameCancelled() : std::runtime_error("game cancelled") {}
};

[[nodiscard]] const char* termination_text(Termination termination);
[[nodiscard]] const char* result_text(Outcome outcome);

struct GameRecord {
  std::string white, black;
  // GameConfig::variant
  std::string variant;
  std::string start_fen;
  TimeControl white_tc, black_tc;
  std::string event, round, date;
  int game_number{ };
  std::vector<std::string> uci_moves;
  std::vector<std::string> san_moves;
  // per move, what the engine that played it reported: its last score (from its own side)
  // and how long it thought; the PGN writes them as {+0.34/18 4.45s} after the move
  // (cutechess's comments). May be shorter than san_moves: a move without one gets none.
  struct MoveNote {
    std::optional<Score> score;
    int time_ms{ };
  };
  std::vector<MoveNote> notes;
  Outcome outcome{ Outcome::draw };
  Termination termination{ Termination::max_moves };
  // human-readable detail: the illegal move, the engine's error, ...
  std::string detail;
};

// What a running game reports; the CLI prints it, the UI will subscribe to it.
struct MoveEvent {
  int ply{ };
  std::string uci, san;
  // the position after the move (Akhara FEN, fields 7/8 included; the variant's FEN)
  std::string fen;
  std::optional<Score> score;
  int time_ms{ };
  int white_clock_ms{ }, black_clock_ms{ };
};

class GameObserver {
 public:
  virtual ~GameObserver() = default;
  virtual void game_started(const GameRecord& /*record*/) {}
  virtual void move_played(const GameRecord& /*record*/, const MoveEvent& /*move*/) {}
  virtual void game_finished(const GameRecord& /*record*/) {}
  // a started game stopped by GameConfig::cancel; game_finished does not follow
  virtual void game_cancelled(const GameRecord& /*record*/) {}
  // the game waits on GameConfig::pause before its next move; game_resumed follows when
  // it goes on (not when it is cancelled while waiting)
  virtual void game_paused(const GameRecord& /*record*/) {}
  virtual void game_resumed(const GameRecord& /*record*/) {}
};

// Plays one game; every engine failure ends the game as a loss for that engine
// (a failure to start included). Throws std::invalid_argument on an unknown variant or a
// bad start FEN and
// GameCancelled once GameConfig::cancel is set: the engine on move is told to move at once
// and its answer dropped (Engine::set_cancel).
GameRecord play_game(const EngineConfig& white, const EngineConfig& black, const GameConfig& config,
                     GameObserver* observer = nullptr);

// The same with engines the caller keeps: each is started if it is not running, then sent
// ucinewgame. An engine that fails is stopped, so the next game starts a fresh process.
GameRecord play_game(Engine& white, Engine& black, const GameConfig& config, GameObserver* observer = nullptr);

// Standard algebraic notation of `move` (pseudo-legal, legal or not is not checked) in
// `board`'s position, with the + / # suffix. Pieces use the FEN letters, uppercase.
std::string to_san(maharajah::Board& board, int move);

// The game as PGN: FEN/SetUp tags unless it starts from the orthodox position, a Variant
// tag for a Fairy-Stockfish variant (but chess) and for an Akhara start position that is
// not orthodox chess (akhara17), TimeControl (White/BlackTimeControl
// when the sides differ), SAN movetext wrapped at 80 columns.
std::string to_pgn(const GameRecord& record);

}  // namespace akhara
