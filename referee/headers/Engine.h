#pragma once

#include <atomic>
#include <memory>
#include <optional>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace akhara {

// Base time plus increment per move, both in milliseconds; or, with `nodes`, no clock at all:
// so many nodes for every move (UCI "go nodes N"), and a result that does not depend on how
// busy the machine is.
struct TimeControl {
  int base_ms{ 10000 };
  int increment_ms{ 100 };
  long long nodes{ };
  bool operator==(const TimeControl&) const = default;
};

// The protocol an engine speaks: UCI, or xboard/CECP version 2 or 1 (found at the start: a
// version 1 engine answers protover 2 with no feature; one that then answers "uci" with
// uciok does not speak xboard and fails to start).
enum class Protocol { uci, xboard };

[[nodiscard]] inline const char* protocol_name(const Protocol protocol) { return protocol == Protocol::xboard ? "xboard" : "UCI"; }

// One engine as the user configured it: `command` is the executable followed by its
// arguments (split on whitespace, double quotes group), run without a shell in
// `directory` (empty = Akhara's own); a relative executable path is resolved there.
struct EngineConfig {
  std::string name;
  std::string command;
  std::string directory;
  Protocol protocol{ Protocol::uci };
  // options in the order given: UCI "setoption name N value V" after uciok, xboard
  // "option N=V" after the features (a check option's true/false sent as 1/0; not sent to
  // version 1 engines, which have no options)
  std::vector<std::pair<std::string, std::string>> options;
  // xboard: "variant V" after every "new" (empty = none, orthodox chess); UCI engines take
  // option.UCI_Variant instead. UCI_Chess960 is akhara's to set (Engine::set_rules)
  std::string variant;
  // the number of the board's first rank in the engine's moves: 1 (Fairy-Stockfish, UCI)
  // or 0 (Pikafish and the UCCI xiangqi engines, "h2e2" for Fairy-Stockfish's "h3e3");
  // akhara translates the moves it sends and receives
  int first_rank{ 1 };
  // echo the engine traffic to stderr
  bool debug{ };
  // own time control; empty = the tournament's
  std::optional<TimeControl> tc;
  // a fresh process for every game; otherwise a tournament keeps the process between
  // games (and starts a new one only after a failure, or when an xboard engine has reuse=0
  // or no ping)
  bool restart{ };
};

// Splits a command line into arguments: whitespace separates, "double quotes" group,
// backslash escapes a following backslash, quote, space or tab and is kept before any
// other character (so C:\engines\fsf.exe stays as written). Throws std::invalid_argument
// on an open quote.
std::vector<std::string> split_command(const std::string& command);

// A move in coordinates ("h3e3", "a10a9", "e7e8q", "P@e4") with every square's rank
// number moved by `delta` ("h3e3", -1 -> "h2e2"); text without squares ("0000") unchanged.
std::string shift_move_ranks(const std::string& move, int delta);

// The engine's evaluation from the side to move's point of view, from its last
// "info ... score" line of a search. Mate scores are folded into centipawns as
// ±(mate_score - plies to mate), so a faster mate is a bigger number. `depth` is the
// search depth on that line (0 when the engine gave none).
struct Score {
  int cp{ };
  bool mate{ };
  int depth{ };
  static constexpr int mate_score{ 100000 };
};

// One "option name N type T ..." line of the engine's uci reply. `default_value` is the
// text after "default" up to the next keyword (empty when absent or "<empty>").
struct EngineOption {
  std::string name;
  std::string type;  // check, spin, combo, button, string
  std::string default_value;
  std::optional<long long> min, max;
  std::vector<std::string> vars;  // combo choices
  bool operator==(const EngineOption&) const = default;
};

// Whether an option is UCI_Chess960 (option names ignore case).
[[nodiscard]] bool is_chess960_option(const std::string& name);

// Parses an "option name ..." line; nothing for any other line or one without a type.
std::optional<EngineOption> parse_option_line(const std::string& line);

struct BestMove {
  // in the referee's coordinate form (e2e4, e7e8q); an xboard engine's castling (O-O) or
  // SAN is translated when it names a legal move, otherwise kept as the engine wrote it
  std::string move;
  std::optional<Score> score;
  // an xboard engine sent "resign" instead of a move (`move` is empty)
  bool resigned{ };
  // an xboard engine claimed a result ("1/2-1/2 {Draw}") instead of moving; Akhara asks for
  // a move only while its referee sees the game going on, so the claim is false unless
  // every legal move ends the game with that result (Rules::forced_end)
  std::string claim;
};

class EngineError : public std::runtime_error {
 public:
  enum class Kind { start_failed, crashed, timed_out, protocol };
  EngineError(Kind kind, const std::string& what) : std::runtime_error(what), kind_(kind) {}
  [[nodiscard]] Kind kind() const { return kind_; }

 private:
  Kind kind_;
};

// Thrown by an Engine that was waiting for its process when the flag of set_cancel was
// raised. Not an EngineError: the engine did nothing wrong.
class EngineCancelled : public std::runtime_error {
 public:
  EngineCancelled() : std::runtime_error("cancelled") {}
};

// An engine running as a child process (POSIX: fork/exec and pipes; Windows:
// CreateProcess, an anonymous pipe in and an overlapped named pipe out). Every failure throws
// EngineError; the process is killed on destruction, with every process it started (an
// engine behind a wrapper script): a process group of its own on POSIX, a job on Windows. One Engine is used by one thread at a
// time; different Engines may run on different threads.
class Engine {
 public:
  explicit Engine(EngineConfig config);
  ~Engine();
  Engine(const Engine&) = delete;
  Engine& operator=(const Engine&) = delete;

  // spawns the process and runs uci / setoption / isready (xboard: xboard / protover 2,
  // the features, option, ping); EngineError start_failed when the engine does not answer
  // in its protocol (no uciok; xboard: no feature after protover 2, but uciok after uci)
  void start(int timeout_ms = 10000);
  // ucinewgame / isready (xboard: new, variant, force, post, easy, ping)
  void new_game(int timeout_ms = 10000);
  // "position fen <start_fen> moves <moves>" + "go wtime .. btime .. winc .. binc .."; waits
  // (with `nodes`: "go nodes N", UCI only)
  // at most timeout_ms for "bestmove" (EngineError timed_out after that, the process killed).
  // xboard: the engine stays in force mode; the first call of a game sends level and
  // setboard (none for the orthodox start position), every call the moves it has not seen
  // (usermove when the engine asked for it, SAN when it asked for san=1), time, otim and go,
  // and waits for "move". A version 1 engine is not in force mode: it gets time, otim and
  // the opponent's move, which it answers, and go only to start the game
  BestMove go(const std::string& start_fen, const std::vector<std::string>& moves, int white_ms,
              int black_ms, int white_increment_ms, int black_increment_ms, int timeout_ms, long long nodes = 0);
  // The referee of the games to come (GameConfig::variant), set before start: xboard engines
  // get their moves in its notation and may answer in SAN; UCI engines get UCI_Chess960 as
  // the game castles, whatever their configured value
  void set_rules(std::string variant) { rules_variant_ = std::move(variant); }
  // Once `cancel` is true every wait for the engine ends with EngineCancelled. A thinking
  // engine is told to move (UCI "stop", xboard "?") and its answer dropped; one that does
  // not answer within cancel_grace_ms, or was not thinking, is killed. Null = never.
  void set_cancel(const std::atomic<bool>* cancel) { cancel_ = cancel; }
  static constexpr int cancel_grace_ms{ 500 };
  // "quit", then kills what is still running after grace_ms
  void stop(int grace_ms = 500);
  [[nodiscard]] bool running() const;
  [[nodiscard]] const EngineConfig& config() const { return config_; }
  // the engine's "id name", once started
  [[nodiscard]] const std::string& id_name() const { return id_name_; }
  [[nodiscard]] const std::string& id_author() const { return id_author_; }
  // the options the engine advertised before uciok, in its order
  [[nodiscard]] const std::vector<EngineOption>& options() const { return options_; }
  // xboard: the games of the engine's "variants" feature; empty when it named none
  [[nodiscard]] const std::vector<std::string>& variants() const { return variants_; }

 private:
  // starts the process (no handshake); EngineError start_failed when it cannot
  void spawn();
  void send(const std::string& line);
  // the next line, or nothing when the deadline (steady clock, ms) passes
  std::optional<std::string> read_line(long long deadline_ms);
  std::string wait_for(const std::string& token, int timeout_ms);
  void kill_process();
  // read_line's answer to a raised cancel flag
  [[noreturn]] void abandon();
  void start_xboard(int timeout_ms);
  void new_game_xboard(int timeout_ms);
  BestMove go_xboard(const std::string& start_fen, const std::vector<std::string>& moves, int white_ms, int black_ms,
                     int white_increment_ms, int black_increment_ms, int timeout_ms);
  // "ping N", waits for "pong N" (nothing when the engine has no ping feature)
  void ping(int timeout_ms);

  EngineConfig config_;
  std::string rules_variant_;
  std::string id_name_, id_author_;
  std::vector<EngineOption> options_;
  std::vector<std::string> variants_;
  // xboard features the engine asked for and the game as the engine knows it
  struct Xboard {
    bool setboard{ }, usermove{ }, san{ }, ping{ }, reuse{ true };
    // 1: no features, no ping, no setboard; not kept in force mode
    int version{ 2 };
    int pings{ };
    int games{ };
    // a game set up by new_game waits for level and setboard at its first go
    bool fresh{ };
    std::string start_fen;
    std::vector<std::string> moves;
  } xboard_;
  std::string buffer_;
  const std::atomic<bool>* cancel_{ };
  // between "go" and the move
  bool thinking_{ };
#ifdef _WIN32
  // process and pipe handles plus the pending overlapped read (Engine.cpp)
  struct Win32Process;
  std::unique_ptr<Win32Process> process_;
#else
  int input_{ -1 }, output_{ -1 };
  int process_{ -1 };
#endif
};

// The CLI's: a signal that ends Akhara (Ctrl-C, SIGTERM, SIGHUP, SIGQUIT) kills the engines
// first. In process groups of their own they no longer get the terminal's Ctrl-C. Nothing to
// do on Windows, where the jobs end with Akhara, however it ends.
void kill_engines_on_signals();

// Parses "info ... score cp N" / "score mate N" (bounds ignored); nothing without a score.
std::optional<Score> parse_info_score(const std::string& line);

// xboard: the NAME=VALUE pairs of a "feature ..." line (VALUE unquoted); empty for any
// other line.
std::vector<std::pair<std::string, std::string>> parse_feature_line(const std::string& line);

// xboard: the value of an option feature ("Hash -spin 64 1 1024", "Style -combo Solid ///
// *Normal", ...) as an EngineOption: -spin/-slider spin, -check check (default true/false),
// -string/-file/-path string, -combo combo, -button/-save/-reset button.
std::optional<EngineOption> parse_xboard_option(const std::string& value);

// xboard thinking output "PLY SCORE TIME NODES PV": the score in centipawns; 100000 + N is
// mate in N moves (and -100000 - N being mated), folded as UCI mate scores are.
std::optional<Score> parse_thinking_score(const std::string& line);

// An xboard engine's move as the referee writes it, in the position after `moves` from
// `start_fen`: coordinates as sent (promotion letter lowercased, "=" dropped), O-O / O-O-O
// and SAN translated when they name a legal move; otherwise the text unchanged.
// `variant` is the referee (make_rules).
std::string xboard_move_to_uci(const std::string& start_fen, const std::vector<std::string>& moves, const std::string& text,
                               const std::string& variant = {});

}  // namespace akhara
