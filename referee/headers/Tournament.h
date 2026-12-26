#pragma once

#include "Engine.h"
#include "Game.h"

#include <atomic>
#include <cstdint>
#include <iosfwd>
#include <optional>
#include <string>
#include <vector>

namespace akhara {

// Start positions, one per line: a FEN (Akhara's fields 7 and 8 allowed), or an EPD
// line (four fields, opcodes after them ignored, "0 1" supplied). Blank lines and lines
// starting with '#' are skipped. Throws std::invalid_argument naming the bad line.
// `variant` is the referee that reads them (make_rules; empty = Akhara's own).
std::vector<std::string> read_openings(std::istream& in, const std::string& source_name = "openings",
                                       const std::string& variant = {});

enum class Format { round_robin, gauntlet };

struct Pairing {
  int game{ };   // 1-based number in the tournament
  int round{ };  // 1-based
  int white{ }, black{ };  // indices into the engine list
  std::string fen;
};

// Every round, each encounter (all pairs for a round robin, the first engine against each
// other one for a gauntlet) plays one opening twice with the colours swapped. Openings
// are taken in order, one per encounter, and cycle; no openings = the orthodox start.
std::vector<Pairing> make_schedule(Format format, int engine_count, int rounds, const std::vector<std::string>& openings);

struct Standing {
  std::string name;
  int wins{ }, draws{ }, losses{ };
  [[nodiscard]] int games() const { return wins + draws + losses; }
  [[nodiscard]] double points() const { return wins + 0.5 * draws; }
};

// Elo difference implied by the standing's score against its opponents, with the 95%
// error margin (normal approximation over the per-game results, as cutechess-cli prints
// it) and the likelihood of superiority. Elo is absent at 0% or 100%; the margin too
// whenever the 95% interval reaches either end.
struct EloEstimate {
  std::optional<double> elo;
  std::optional<double> margin;
  double los{ 0.5 };
};
EloEstimate estimate_elo(const Standing& standing);

// Fisher-Yates over a 64-bit Mersenne twister (both fully specified, unlike std::shuffle),
// so a seed gives the same order on every platform.
std::vector<std::string> shuffle_openings(std::vector<std::string> openings, std::uint64_t seed);

// Sequential probability ratio test of the first engine against the second: H0 = its Elo
// advantage is elo0, H1 = it is elo1 (logistic Elo; generalized SPRT over the W/D/L
// frequencies with maximum-likelihood distributions, as fishtest computes it, but
// trinomial: game pairs are not pentanomial yet).
struct Sprt {
  double elo0{ 0 }, elo1{ 5 };
  double alpha{ 0.05 }, beta{ 0.05 };
};
enum class SprtDecision { none, accept_h0, accept_h1 };
struct SprtStatus {
  double llr{ };
  double lower{ }, upper{ };  // ln(beta / (1 - alpha)), ln((1 - beta) / alpha)
  SprtDecision decision{ SprtDecision::none };
};
// Throws std::invalid_argument unless elo0 < elo1 and alpha, beta lie in (0, 0.5).
SprtStatus sprt_status(const Sprt& sprt, const Standing& first);

// The table, best score first: rank, name, Elo ± margin, games, points, W/D/L, draw %.
// Best first: score percentage, then points, then the given order; engines without a game last.
// The app ranks the same (Standing.ranked). By points alone the first engine of a gauntlet,
// which plays in every game, would lead whatever its results.
std::vector<Standing> ranked(std::vector<Standing> standings);
std::string format_standings(std::vector<Standing> standings);

// Something the user should know about one engine of a tournament.
struct EngineWarning {
  enum class Kind {
    // the engine lists the games it plays, and `game` is not one of them
    no_variant,
    // the engine is set to play `value`, not `game`
    other_variant,
    // `game` castles as Chess960 and the engine has no UCI_Chess960
    no_chess960,
    // the engine lost its last max_own_failures games by its own failure (own_failure)
    repeated_failures,
    // games could not be written to `value`, the --pgnout file (no `engine`); they are kept
    // and written with the next game that can be
    pgn_unwritten,
    // the tournament is over and `value` still lacks games
    pgn_incomplete,
  };
  Kind kind{ };
  std::string engine;
  std::string game, value;
  // the tournament waits for the user (TournamentConfig::hold_on_trouble)
  bool held{ };
};

// What a started engine says about playing `variant` (GameConfig::variant): nothing when it
// names no games at all, as an engine of one game may not (Pikafish; Maharajah plays
// maharajahd without UCI_Variant), or when a VariantPath may have added to its list.
std::optional<EngineWarning> check_game(const Engine& engine, const std::string& variant);

// An end that is the loser's own fault, not its play: an illegal move, a crash, a false claim.
[[nodiscard]] bool own_failure(Termination termination);
inline constexpr int max_own_failures = 2;

class TournamentObserver : public GameObserver {
 public:
  virtual void tournament_started(const std::vector<Pairing>& /*schedule*/) {}
  virtual void pairing_started(const Pairing& /*pairing*/) {}
  virtual void standings_updated(const std::vector<Standing>& /*standings*/, const GameRecord& /*last_game*/) {}
  // after each standings update while the test is undecided, and once at the decision
  virtual void sprt_updated(const SprtStatus& /*status*/) {}
  // before the first game (check_game), or after a game (repeated_failures, once an engine)
  virtual void engine_warned(const EngineWarning& /*warning*/) {}
};

struct TournamentConfig {
  Format format{ Format::round_robin };
  int rounds{ 1 };
  std::vector<std::string> openings;
  GameConfig game;
  // PGN appended here after each game; empty = no PGN
  std::string pgn_path;
  // shuffle the openings with `seed` before the schedule takes them in order
  bool random_openings{ };
  std::uint64_t seed{ };
  // games played at the same time
  int concurrency{ 1 };
  // stop once the test decides (exactly two engines); `rounds` is then the upper bound
  std::optional<Sprt> sprt;
  // once true no new game starts and running games stop, even while an engine thinks (they
  // count nowhere); run_tournament then returns the standings so far
  const std::atomic<bool>* cancel{ };
  // while held no new game starts and running games wait before their next move
  // (GameConfig::pause); call pause->wake() after setting cancel
  PauseGate* pause{ };
  // hold `pause` at every engine_warned while games are left to play; the user goes on
  // (release) or stops (cancel)
  bool hold_on_trouble{ };
};

// Every engine of a tournament speaks one protocol (all UCI or all xboard):
// std::invalid_argument naming the first engine that differs from the first one.
void check_same_protocol(const std::vector<EngineConfig>& engines);

// A limit of nodes needs UCI: std::invalid_argument naming the first xboard engine that would
// play by one, its own or `tc`.
void check_node_limits(const std::vector<EngineConfig>& engines, const TimeControl& tc);

// Plays the schedule on `concurrency` threads, each with its own engine processes, which
// it keeps between games unless an engine has `restart` (or failed). Engines of different
// protocols throw std::invalid_argument (check_same_protocol). Every engine is
// started once first, and an engine that cannot start aborts the tournament
// (std::runtime_error) before any game is played. Observer calls are serialized (one at a
// time, from the worker threads); with concurrency > 1 the moves of different games
// interleave, GameRecord::game_number tells them apart, and standings follow the order in
// which games finish, as does the PGN file. After an SPRT decision no new game starts;
// games already running finish and count.
std::vector<Standing> run_tournament(const std::vector<EngineConfig>& engines, const TournamentConfig& config,
                                     TournamentObserver* observer = nullptr);

}  // namespace akhara
