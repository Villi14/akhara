#pragma once

#include <memory>
#include <optional>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace akhara {

// Base time plus increment per move, both in milliseconds.
struct TimeControl {
  int base_ms{ 10000 };
  int increment_ms{ 100 };
  bool operator==(const TimeControl&) const = default;
};

// One engine as the user configured it: `command` is the executable followed by its
// arguments (split on whitespace, double quotes group), run without a shell in
// `directory` (empty = Akhara's own); a relative executable path is resolved there.
struct EngineConfig {
  std::string name;
  std::string command;
  std::string directory;
  // UCI options in the order given, sent as "setoption name N value V" after uciok
  std::vector<std::pair<std::string, std::string>> options;
  // echo the UCI traffic to stderr
  bool debug{ };
  // own time control; empty = the tournament's
  std::optional<TimeControl> tc;
  // a fresh process for every game; otherwise a tournament keeps the process between
  // games (and starts a new one only after a failure)
  bool restart{ };
};

// Splits a command line into arguments: whitespace separates, "double quotes" group,
// backslash escapes a following backslash, quote, space or tab and is kept before any
// other character (so C:\engines\fsf.exe stays as written). Throws std::invalid_argument
// on an open quote.
std::vector<std::string> split_command(const std::string& command);

// The engine's evaluation from the side to move's point of view, from its last
// "info ... score" line of a search. Mate scores are folded into centipawns as
// ±(mate_score - plies to mate), so a faster mate is a bigger number.
struct Score {
  int cp{ };
  bool mate{ };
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

// Parses an "option name ..." line; nothing for any other line or one without a type.
std::optional<EngineOption> parse_option_line(const std::string& line);

struct BestMove {
  std::string move;
  std::optional<Score> score;
};

class EngineError : public std::runtime_error {
 public:
  enum class Kind { start_failed, crashed, timed_out, protocol };
  EngineError(Kind kind, const std::string& what) : std::runtime_error(what), kind_(kind) {}
  [[nodiscard]] Kind kind() const { return kind_; }

 private:
  Kind kind_;
};

// A UCI engine running as a child process (POSIX: fork/exec and pipes; Windows:
// CreateProcess, an anonymous pipe in and an overlapped named pipe out). Every failure throws
// EngineError; the process is killed on destruction. One Engine is used by one thread at a
// time; different Engines may run on different threads.
class Engine {
 public:
  explicit Engine(EngineConfig config);
  ~Engine();
  Engine(const Engine&) = delete;
  Engine& operator=(const Engine&) = delete;

  // spawns the process and runs uci / setoption / isready
  void start(int timeout_ms = 10000);
  void new_game(int timeout_ms = 10000);
  // "position fen <start_fen> moves <moves>" + "go wtime .. btime .. winc .. binc .."; waits
  // at most timeout_ms for "bestmove" (EngineError timed_out after that, the process killed)
  BestMove go(const std::string& start_fen, const std::vector<std::string>& moves, int white_ms,
              int black_ms, int white_increment_ms, int black_increment_ms, int timeout_ms);
  // "quit", then kills the process if it has not exited within grace_ms
  void stop(int grace_ms = 500);
  [[nodiscard]] bool running() const;
  [[nodiscard]] const EngineConfig& config() const { return config_; }
  // the engine's "id name", once started
  [[nodiscard]] const std::string& id_name() const { return id_name_; }
  [[nodiscard]] const std::string& id_author() const { return id_author_; }
  // the options the engine advertised before uciok, in its order
  [[nodiscard]] const std::vector<EngineOption>& options() const { return options_; }

 private:
  // starts the process (no handshake); EngineError start_failed when it cannot
  void spawn();
  void send(const std::string& line);
  // the next line, or nothing when the deadline (steady clock, ms) passes
  std::optional<std::string> read_line(long long deadline_ms);
  std::string wait_for(const std::string& token, int timeout_ms);
  void kill_process();

  EngineConfig config_;
  std::string id_name_, id_author_;
  std::vector<EngineOption> options_;
  std::string buffer_;
#ifdef _WIN32
  // process and pipe handles plus the pending overlapped read (Engine.cpp)
  struct Win32Process;
  std::unique_ptr<Win32Process> process_;
#else
  int input_{ -1 }, output_{ -1 };
  int process_{ -1 };
#endif
};

// Parses "info ... score cp N" / "score mate N" (bounds ignored); nothing without a score.
std::optional<Score> parse_info_score(const std::string& line);

}  // namespace akhara
