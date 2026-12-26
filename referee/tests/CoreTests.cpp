// Tournament core: engine processes, games, adjudication, SAN/PGN, schedule, Elo, CLI.
// End-to-end tests play the fake UCI engine (tests/fake_engine).

#include "../headers/Book.h"
#include "../headers/Cli.h"
#include "../headers/Engine.h"
#include "../headers/Game.h"
#include "../headers/Json.h"
#include "../headers/Tournament.h"
#include "gtest/gtest.h"

#ifndef _WIN32
#include <signal.h>
#include <sys/resource.h>
#endif

#include <algorithm>
#include <atomic>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <filesystem>
#include <fstream>
#include <set>
#include <sstream>
#include <string>
#include <thread>
#include <tuple>
#include <vector>

using namespace akhara;

namespace {

EngineConfig fake(const std::string& name, const std::string& args = "") {
  EngineConfig config;
  config.name = name;
  config.command = std::string("\"") + AKHARA_FAKE_ENGINE + "\" --name " + name + (args.empty() ? "" : " " + args);
  return config;
}

GameConfig quick_game(const int max_moves = 0) {
  GameConfig config;
  config.tc = { 5000, 50 };
  config.adjudication.max_moves = max_moves;
  return config;
}

std::string temp_path(const std::string& name) {
  const auto path = std::filesystem::temp_directory_path() / ("akhara_test_" + name);
  std::filesystem::remove(path);
  return path.string();
}

std::vector<std::string> lines_of(const std::string& path) {
  std::ifstream in(path);
  std::vector<std::string> lines;
  for(std::string line; std::getline(in, line);) lines.push_back(line);
  return lines;
}

std::string san_of(const std::string& fen, const std::string& uci) {
  maharajah::Board board;
  EXPECT_TRUE(board.parse_fen(fen).has_value()) << fen;
  const int move = board.parse_move(uci);
  EXPECT_NE(move, 0) << uci;
  return to_san(board, move);
}

}  // namespace

// --- engine process -------------------------------------------------------------------

TEST(core_engine, split_command_handles_quotes_and_escapes) {
  EXPECT_EQ(split_command("./fsf  --a \"b c\" d\\ e"), (std::vector<std::string>{ "./fsf", "--a", "b c", "d e" }));
  EXPECT_THROW(split_command("\"open"), std::invalid_argument);
  // a backslash before any other character is part of the word: Windows paths as typed
  EXPECT_EQ(split_command("C:\\engines\\fsf.exe --x"), (std::vector<std::string>{ "C:\\engines\\fsf.exe", "--x" }));
  EXPECT_EQ(split_command("\"C:\\\\My Engines\\\\fsf.exe\" a\\\"b"),
            (std::vector<std::string>{ "C:\\My Engines\\fsf.exe", "a\"b" }));
}

TEST(core_engine, parse_info_score_reads_cp_and_mate) {
  EXPECT_EQ(parse_info_score("info depth 3 score cp -42 nodes 5")->cp, -42);
  EXPECT_EQ(parse_info_score("info depth 9 score mate 3 pv e2e4")->cp, Score::mate_score - 3);
  EXPECT_TRUE(parse_info_score("info score mate -2")->mate);
  EXPECT_EQ(parse_info_score("info score mate -2")->cp, -Score::mate_score + 2);
  EXPECT_FALSE(parse_info_score("info depth 3 nodes 5").has_value());
  EXPECT_FALSE(parse_info_score("bestmove e2e4").has_value());
  EXPECT_EQ(parse_info_score("info depth 18 seldepth 25 score cp 34 nodes 9 pv e2e4")->depth, 18);
  EXPECT_EQ(parse_info_score("info score cp 34")->depth, 0);
  EXPECT_EQ(parse_info_score("info depth 9 multipv 1 score cp 20 pv a2a3")->cp, 20);
  EXPECT_FALSE(parse_info_score("info depth 9 multipv 2 score cp -900 pv h2h3").has_value());
  EXPECT_FALSE(parse_info_score("info depth 9 score cp -900 multipv 2 pv h2h3").has_value());
  // a "depth" inside the principal variation is a move, not the depth
  EXPECT_EQ(parse_info_score("info depth 7 score cp 1 pv e2e4 depth")->depth, 7);
}

TEST(core_engine, handshake_sends_options_in_order_and_reads_id_name) {
  const auto log = temp_path("handshake.log");
  auto config = fake("Alpha", "--log " + log);
  config.options = { { "Hash", "64" }, { "UCI_Variant", "akhara17" } };
  Engine engine(config);
  engine.start();
  EXPECT_EQ(engine.id_name(), "Alpha");
  engine.stop();
  const auto lines = lines_of(log);
  ASSERT_GE(lines.size(), 4u);
  EXPECT_EQ(lines[0], "uci");
  EXPECT_EQ(lines[1], "setoption name Hash value 64");
  EXPECT_EQ(lines[2], "setoption name UCI_Variant value akhara17");
  EXPECT_EQ(lines[3], "isready");
}

TEST(core_engine, parse_option_line_reads_every_type) {
  const auto spin = parse_option_line("option name Hash type spin default 16 min 1 max 33554432");
  ASSERT_TRUE(spin.has_value());
  EXPECT_EQ(*spin, (EngineOption{ "Hash", "spin", "16", 1, 33554432, { } }));
  // names with spaces, a combo's choices
  EXPECT_EQ(*parse_option_line("option name Use NNUE type check default true"), (EngineOption{ "Use NNUE", "check", "true", { }, { }, { } }));
  EXPECT_EQ(parse_option_line("option name UCI_Variant type combo default chess var 3check var akhara17")->vars,
            (std::vector<std::string>{ "3check", "akhara17" }));
  // a string default runs to the end of the line, keywords included; "<empty>" is empty
  EXPECT_EQ(parse_option_line("option name Path type string default a var b min c")->default_value, "a var b min c");
  EXPECT_EQ(parse_option_line("option name EvalFile type string default <empty>")->default_value, "");
  EXPECT_EQ(parse_option_line("option name Debug Log File type string default")->default_value, "");
  EXPECT_EQ(parse_option_line("option name Clear Hash type button")->type, "button");
  EXPECT_FALSE(parse_option_line("option name NoType").has_value());
  EXPECT_FALSE(parse_option_line("id name Foo").has_value());
}

TEST(core_engine, handshake_collects_author_and_options) {
  Engine engine(fake("Alpha"));
  engine.start();
  EXPECT_EQ(engine.id_author(), "Akhara tests");
  ASSERT_EQ(engine.options().size(), 4u);
  EXPECT_EQ(engine.options()[1].name, "Use NNUE");
  EXPECT_EQ(engine.options()[2].vars, (std::vector<std::string>{ "Solid", "Normal" }));
  EXPECT_EQ(engine.options()[3].default_value, "my net.nnue");
  // a restart does not list them twice
  engine.stop();
  engine.start();
  EXPECT_EQ(engine.options().size(), 4u);
}

TEST(core_engine, missing_executable_fails_to_start_with_the_reason) {
  EngineConfig config{ .name = "Ghost", .command = "/nonexistent/akhara-engine" };
  Engine engine(config);
  try {
    engine.start();
    FAIL() << "started a missing engine";
  } catch(const EngineError& e) {
    EXPECT_EQ(e.kind(), EngineError::Kind::start_failed);
#ifdef _WIN32
    EXPECT_NE(std::string(e.what()).find("cannot find"), std::string::npos) << e.what();
#else
    EXPECT_NE(std::string(e.what()).find("No such file"), std::string::npos) << e.what();
#endif
  }
}

TEST(core_engine, silent_engine_times_out_at_handshake) {
  Engine engine(fake("Mute", "--no-uciok"));
  EXPECT_THROW(engine.start(300), EngineError);
  EXPECT_FALSE(engine.running());
}

// Regression: the first slice sent "position fen <current position> moves <all moves>",
// applying every move twice. Each position command must be the start FEN plus the moves.
TEST(core_game, position_command_is_start_fen_plus_moves) {
  const auto log = temp_path("position.log");
  auto config = quick_game(2);
  const auto record = play_game(fake("W", "--script e2e4,g1f3 --log " + log), fake("B", "--script e7e5,b8c6"), config);
  ASSERT_EQ(record.uci_moves.size(), 4u);
  std::vector<std::string> positions;
  for(const auto& line : lines_of(log))
    if(line.rfind("position", 0) == 0) positions.push_back(line);
  ASSERT_EQ(positions.size(), 2u);
  const std::string start = "position fen " + std::string(maharajah::Fen::start_position);
  EXPECT_EQ(positions[0], start);
  EXPECT_EQ(positions[1], start + " moves e2e4 e7e5");
}

// --- game results ---------------------------------------------------------------------

TEST(core_game, fools_mate_is_a_black_win_by_checkmate) {
  const auto record = play_game(fake("W", "--script f2f3,g2g4"), fake("B", "--script e7e5,d8h4"), quick_game());
  EXPECT_EQ(record.outcome, Outcome::black_wins);
  EXPECT_EQ(record.termination, Termination::checkmate);
  EXPECT_EQ(record.san_moves, (std::vector<std::string>{ "f3", "e5", "g4", "Qh4#" }));
}

TEST(core_game, stalemate_is_a_draw) {
  // after Kc6-c7 the black king on a8 is not in check and a7, b7, b8 are all covered
  auto config = quick_game();
  config.start_fen = "k7/8/1QK5/8/8/8/8/8 w - - 0 1";
  const auto record = play_game(fake("W", "--script c6c7"), fake("B"), config);
  EXPECT_EQ(record.termination, Termination::stalemate);
  EXPECT_EQ(record.outcome, Outcome::draw);
}

TEST(core_game, threefold_repetition_is_a_draw) {
  const auto record = play_game(fake("W", "--script g1f3,f3g1,g1f3,f3g1"), fake("B", "--script g8f6,f6g8,g8f6,f6g8"), quick_game());
  EXPECT_EQ(record.termination, Termination::repetition);
  EXPECT_EQ(record.outcome, Outcome::draw);
  EXPECT_EQ(record.uci_moves.size(), 8u);
}

TEST(core_game, illegal_move_loses) {
  const auto record = play_game(fake("W", "--script e2e4"), fake("B", "--illegal-at 1"), quick_game());
  EXPECT_EQ(record.outcome, Outcome::white_wins);
  EXPECT_EQ(record.termination, Termination::illegal_move);
  EXPECT_EQ(record.detail, "a1a1");
}

TEST(core_game, crash_loses) {
  const auto record = play_game(fake("W", "--crash-at 2"), fake("B"), quick_game());
  EXPECT_EQ(record.outcome, Outcome::black_wins);
  EXPECT_EQ(record.termination, Termination::engine_failure);
  EXPECT_EQ(record.uci_moves.size(), 2u);
}

TEST(core_game, engine_that_cannot_start_loses) {
  const auto record = play_game(fake("W"), EngineConfig{ .name = "Ghost", .command = "/nonexistent/engine" }, quick_game());
  EXPECT_EQ(record.outcome, Outcome::white_wins);
  EXPECT_EQ(record.termination, Termination::engine_failure);
}

TEST(core_game, hanging_engine_loses_on_time) {
  auto config = quick_game();
  config.tc = { 300, 0 };
  const auto started = std::chrono::steady_clock::now();
  const auto record = play_game(fake("W", "--hang-at 1"), fake("B"), config);
  EXPECT_EQ(record.outcome, Outcome::black_wins);
  EXPECT_EQ(record.termination, Termination::time_forfeit);
  EXPECT_LT(std::chrono::steady_clock::now() - started, std::chrono::seconds(3));
}

TEST(core_game, slow_engine_loses_on_time_and_margin_saves_it) {
  auto config = quick_game(1);
  config.tc = { 100, 0 };
  EXPECT_EQ(play_game(fake("W", "--sleep 250"), fake("B"), config).termination, Termination::time_forfeit);
  config.time_margin_ms = 2000;
  EXPECT_EQ(play_game(fake("W", "--sleep 250"), fake("B"), config).termination, Termination::max_moves);
}

TEST(core_game, max_moves_counts_full_moves) {
  const auto record = play_game(fake("W"), fake("B"), quick_game(3));
  EXPECT_EQ(record.termination, Termination::max_moves);
  EXPECT_EQ(record.uci_moves.size(), 6u);
}

TEST(core_game, resign_adjudication_after_consecutive_losing_scores) {
  auto config = quick_game(50);
  config.adjudication.resign_move_count = 3;
  config.adjudication.resign_score = 500;
  const auto record = play_game(fake("W", "--score 10"), fake("B", "--score -600"), config);
  EXPECT_EQ(record.outcome, Outcome::white_wins);
  EXPECT_EQ(record.termination, Termination::adjudicated_resign);
  EXPECT_EQ(record.uci_moves.size(), 6u);
}

TEST(core_game, being_mated_counts_as_a_losing_score) {
  auto config = quick_game(50);
  config.adjudication.resign_move_count = 1;
  config.adjudication.resign_score = 1000;
  const auto record = play_game(fake("W", "--mate -5"), fake("B"), config);
  EXPECT_EQ(record.outcome, Outcome::black_wins);
  EXPECT_EQ(record.termination, Termination::adjudicated_resign);
}

TEST(core_game, draw_adjudication_waits_for_move_number_and_both_sides) {
  auto config = quick_game(50);
  config.adjudication.draw_move_number = 5;
  config.adjudication.draw_move_count = 2;
  config.adjudication.draw_score = 10;
  const auto record = play_game(fake("W", "--score 5"), fake("B", "--score -3"), config);
  EXPECT_EQ(record.termination, Termination::adjudicated_draw);
  // moves 5 and 6 of both sides count: 12 plies
  EXPECT_EQ(record.uci_moves.size(), 12u);

  // one side out of the window keeps the game going
  const auto open = play_game(fake("W", "--score 5"), fake("B", "--score 80"), config);
  EXPECT_EQ(open.termination, Termination::max_moves);
}

TEST(core_game, fifty_move_rule_only_in_orthodox_positions) {
  auto config = quick_game();
  config.start_fen = "4k3/8/8/8/8/8/R7/4K3 w - - 99 80";
  const auto record = play_game(fake("W", "--script a2a3"), fake("B"), config);
  EXPECT_EQ(record.termination, Termination::fifty_moves);

  // the same with a white archbishop: no fifty-move rule, so the move limit ends it
  config.start_fen = "4k3/8/8/8/8/8/A7/4K3 w - - 99 80";
  config.adjudication.max_moves = 1;
  EXPECT_EQ(play_game(fake("W"), fake("B"), config).termination, Termination::max_moves);
}

TEST(core_game, observer_sees_every_move_with_score_and_clocks) {
  struct Recorder : GameObserver {
    int started{ }, finished{ };
    std::vector<MoveEvent> moves;
    void game_started(const GameRecord&) override { ++started; }
    void move_played(const GameRecord&, const MoveEvent& move) override { moves.push_back(move); }
    void game_finished(const GameRecord&) override { ++finished; }
  } recorder;
  play_game(fake("W", "--score 25"), fake("B"), quick_game(2), &recorder);
  EXPECT_EQ(recorder.started, 1);
  EXPECT_EQ(recorder.finished, 1);
  ASSERT_EQ(recorder.moves.size(), 4u);
  EXPECT_EQ(recorder.moves[0].ply, 1);
  ASSERT_TRUE(recorder.moves[0].score.has_value());
  EXPECT_EQ(recorder.moves[0].score->cp, 25);
  EXPECT_FALSE(recorder.moves[1].score.has_value());
  EXPECT_GT(recorder.moves[0].white_clock_ms, 0);
  EXPECT_LE(recorder.moves[0].white_clock_ms, 5050);
}

TEST(core_game, move_events_carry_the_position_after_the_move) {
  struct Recorder : GameObserver {
    std::vector<std::string> fens;
    void move_played(const GameRecord&, const MoveEvent& move) override { fens.push_back(move.fen); }
  } recorder;
  play_game(fake("W", "--script e2e4,g1f3"), fake("B", "--script e7e5"), quick_game(2), &recorder);
  ASSERT_GE(recorder.fens.size(), 3u);
  EXPECT_EQ(recorder.fens[0].rfind("rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq e3 0 1", 0), 0u) << recorder.fens[0];
  EXPECT_EQ(recorder.fens[1].rfind("rnbqkbnr/pppp1ppp/8/4p3/4P3/8/PPPP1PPP/RNBQKBNR w KQkq e6 0 2", 0), 0u) << recorder.fens[1];
  EXPECT_EQ(recorder.fens[2].rfind("rnbqkbnr/pppp1ppp/8/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R b KQkq - 1 2", 0), 0u) << recorder.fens[2];
}

TEST(core_game, cancel_stops_a_game_before_the_next_move) {
  std::atomic<bool> cancel{ false };
  struct Recorder : GameObserver {
    std::atomic<bool>* cancel{ };
    int moves{ }, finished{ }, cancelled{ };
    void move_played(const GameRecord&, const MoveEvent&) override {
      if(++moves == 3) *cancel = true;
    }
    void game_finished(const GameRecord&) override { ++finished; }
    void game_cancelled(const GameRecord& record) override { cancelled += record.uci_moves.size() == 3; }
  } recorder;
  recorder.cancel = &cancel;
  auto config = quick_game();
  config.cancel = &cancel;
  EXPECT_THROW(play_game(fake("W"), fake("B"), config, &recorder), GameCancelled);
  EXPECT_EQ(recorder.moves, 3);
  EXPECT_EQ(recorder.finished, 0);
  EXPECT_EQ(recorder.cancelled, 1);
}

// A cancel while an engine thinks: it is told to move, and the game it was made to break
// off counts nowhere. Returns the milliseconds from the cancel to the end.
long long cancel_while_thinking(const EngineConfig& white, const EngineConfig& black) {
  using clock = std::chrono::steady_clock;
  std::atomic<bool> cancel{ false };
  struct Recorder : GameObserver {
    int moves{ }, finished{ }, cancelled{ };
    void move_played(const GameRecord&, const MoveEvent&) override { ++moves; }
    void game_finished(const GameRecord&) override { ++finished; }
    void game_cancelled(const GameRecord&) override { ++cancelled; }
  } recorder;
  auto config = quick_game();
  config.cancel = &cancel;
  clock::time_point at;
  std::thread user([&] {
    std::this_thread::sleep_for(std::chrono::milliseconds(700));
    at = clock::now();
    cancel = true;
  });
  EXPECT_THROW(play_game(white, black, config, &recorder), GameCancelled);
  const auto end = clock::now();
  user.join();
  EXPECT_EQ(recorder.moves, 0);
  EXPECT_EQ(recorder.finished, 0);
  EXPECT_EQ(recorder.cancelled, 1);
  return std::chrono::duration_cast<std::chrono::milliseconds>(end - at).count();
}

TEST(core_game, cancel_tells_the_thinking_engine_to_move) {
  const auto log = temp_path("cancel_uci.log");
  EXPECT_LT(cancel_while_thinking(fake("W", "--think-at 1 --log " + log), fake("B")), 2000);
  const auto lines = lines_of(log);
  EXPECT_EQ(std::count(lines.begin(), lines.end(), "stop"), 1);
}

TEST(core_xboard, cancel_tells_the_thinking_engine_to_move) {
  const auto log = temp_path("cancel_xboard.log");
  auto white = fake("W", "--think-at 1 --log " + log);
  white.protocol = Protocol::xboard;
  EXPECT_LT(cancel_while_thinking(white, fake("B")), 2000);
  const auto lines = lines_of(log);
  EXPECT_EQ(std::count(lines.begin(), lines.end(), "?"), 1);
}

TEST(core_game, cancel_does_not_wait_for_an_engine_that_ignores_stop) {
  EXPECT_LT(cancel_while_thinking(fake("W", "--hang-at 1"), fake("B")), 3000);
}

TEST(core_game, cancel_does_not_wait_for_a_handshake) {
  EXPECT_LT(cancel_while_thinking(fake("W", "--no-uciok"), fake("B")), 2000);
}

TEST(core_tournament, cancel_while_the_engines_start_is_no_error) {
  std::atomic<bool> cancel{ false };
  TournamentConfig config;
  config.cancel = &cancel;
  std::thread user([&] {
    std::this_thread::sleep_for(std::chrono::milliseconds(300));
    cancel = true;
  });
  std::vector<Standing> standings;
  EXPECT_NO_THROW(standings = run_tournament({ fake("A"), fake("B", "--no-uciok") }, config));
  user.join();
  ASSERT_EQ(standings.size(), 2u);
  EXPECT_EQ(standings[0].games(), 0);
}

#ifndef _WIN32
// Waits up to 3 s for the process to be gone.
bool gone(const pid_t pid) {
  for(int i = 0; i < 300; ++i) {
    if(kill(pid, 0) != 0) return true;
    std::this_thread::sleep_for(std::chrono::milliseconds(10));
  }
  return false;
}

// An engine run by a shell script of these lines.
EngineConfig scripted(const std::string& name, const std::string& lines) {
  const auto script = temp_path(name + ".sh");
  std::ofstream(script) << "#!/bin/sh\n" << lines;
  EngineConfig config;
  config.name = name;
  config.command = "/bin/sh \"" + script + "\"";
  return config;
}

pid_t pid_in(const std::string& path) {
  pid_t pid = 0;
  std::ifstream(path) >> pid;
  return pid;
}

TEST(core_engine, an_engine_behind_a_wrapper_script_is_killed_with_it) {
  const auto pid_file = temp_path("wrapped.pid");
  // the script waits for its engine, which never answers go (not in the background: dash
  // gives a background process /dev/null as stdin)
  Engine engine(scripted("Wrapped", "/bin/sh -c 'echo $$ > \"" + pid_file + "\"; exec \"" + AKHARA_FAKE_ENGINE + "\" --hang-at 1'\nexit $?\n"));
  engine.start();
  const pid_t pid = pid_in(pid_file);
  ASSERT_GT(pid, 0);
  EXPECT_THROW(engine.go(std::string(maharajah::Fen::start_position), {}, 100, 100, 0, 0, 100), EngineError);
  const bool killed = gone(pid);
  EXPECT_TRUE(killed);
  if(!killed) kill(pid, SIGKILL);
}

TEST(core_engine, what_an_engine_leaves_running_at_quit_is_killed) {
  const auto pid_file = temp_path("left.pid");
  Engine engine(scripted("Left", "sleep 60 &\necho $! > \"" + pid_file + "\"\nexec \"" + AKHARA_FAKE_ENGINE + "\"\n"));
  engine.start();
  const pid_t pid = pid_in(pid_file);
  ASSERT_GT(pid, 0);
  engine.stop();
  const bool killed = gone(pid);
  EXPECT_TRUE(killed);
  if(!killed) kill(pid, SIGKILL);
}
#endif

TEST(core_game, pause_holds_a_game_between_moves_off_the_clock) {
  PauseGate gate;
  struct Recorder : GameObserver {
    PauseGate* gate{ };
    std::atomic<bool> paused{ false };
    int moves{ }, paused_after{ -1 }, resumed{ }, lowest_clock{ 1 << 30 };
    void move_played(const GameRecord&, const MoveEvent& move) override {
      lowest_clock = std::min({ lowest_clock, move.white_clock_ms, move.black_clock_ms });
      if(++moves == 2) gate->hold();
    }
    void game_paused(const GameRecord& record) override {
      paused_after = static_cast<int>(record.uci_moves.size());
      paused = true;
    }
    void game_resumed(const GameRecord&) override { ++resumed; }
  } recorder;
  recorder.gate = &gate;
  std::thread releaser([&] {
    while(!recorder.paused) std::this_thread::sleep_for(std::chrono::milliseconds(5));
    std::this_thread::sleep_for(std::chrono::milliseconds(400));
    gate.release();
  });
  auto config = quick_game(3);
  config.pause = &gate;
  const auto record = play_game(fake("W"), fake("B"), config, &recorder);
  releaser.join();
  EXPECT_EQ(recorder.paused_after, 2);
  EXPECT_EQ(recorder.resumed, 1);
  EXPECT_EQ(record.termination, Termination::max_moves);
  EXPECT_EQ(record.uci_moves.size(), 6u);
  // 5000 ms base: the 400 ms on hold would show here
  EXPECT_GT(recorder.lowest_clock, 4800);
}

TEST(core_game, cancel_ends_a_paused_game) {
  PauseGate gate;
  gate.hold();
  std::atomic<bool> cancel{ false };
  struct Recorder : GameObserver {
    std::atomic<bool> paused{ false };
    int moves{ }, resumed{ }, cancelled{ };
    void move_played(const GameRecord&, const MoveEvent&) override { ++moves; }
    void game_paused(const GameRecord&) override { paused = true; }
    void game_resumed(const GameRecord&) override { ++resumed; }
    void game_cancelled(const GameRecord&) override { ++cancelled; }
  } recorder;
  std::thread stopper([&] {
    while(!recorder.paused) std::this_thread::sleep_for(std::chrono::milliseconds(5));
    cancel = true;
    gate.wake();
  });
  auto config = quick_game();
  config.cancel = &cancel;
  config.pause = &gate;
  EXPECT_THROW(play_game(fake("W"), fake("B"), config, &recorder), GameCancelled);
  stopper.join();
  EXPECT_EQ(recorder.moves, 0);
  EXPECT_EQ(recorder.resumed, 0);
  EXPECT_EQ(recorder.cancelled, 1);
}

TEST(core_game, each_side_plays_its_own_time_control) {
  const auto log = temp_path("own_tc.log");
  auto white = fake("W", "--log " + log);
  white.tc = TimeControl{ 2000, 0 };
  auto config = quick_game(1);  // 5000 + 50 for black
  const auto record = play_game(white, fake("B"), config);
  EXPECT_EQ(record.white_tc, (TimeControl{ 2000, 0 }));
  EXPECT_EQ(record.black_tc, (TimeControl{ 5000, 50 }));
  std::string first_go;
  for(const auto& line : lines_of(log))
    if(line.rfind("go ", 0) == 0) {
      first_go = line;
      break;
    }
  EXPECT_EQ(first_go, "go wtime 2000 btime 5000 winc 0 binc 50");
  const auto pgn = to_pgn(record);
  EXPECT_NE(pgn.find("[WhiteTimeControl \"2\"]"), std::string::npos);
  EXPECT_NE(pgn.find("[BlackTimeControl \"5+0.05\"]"), std::string::npos);
  EXPECT_EQ(pgn.find("[TimeControl "), std::string::npos);
}

// Regression: a kept engine that crashed must not be reused; the next game starts a new
// process instead of losing again at ucinewgame.
TEST(core_game, kept_engine_is_replaced_after_a_crash) {
  const auto marker = temp_path("crash_once.marker");
  Engine white(fake("W", "--crash-once " + marker)), black(fake("B"));
  const auto first = play_game(white, black, quick_game(2));
  EXPECT_EQ(first.termination, Termination::engine_failure);
  EXPECT_FALSE(white.running());
  EXPECT_TRUE(black.running());
  const auto second = play_game(white, black, quick_game(2));
  EXPECT_EQ(second.termination, Termination::max_moves);
}

TEST(core_game, kept_engine_is_replaced_after_losing_on_time) {
  Engine white(fake("W", "--hang-at 1")), black(fake("B"));
  auto config = quick_game(1);
  config.tc = { 300, 0 };
  EXPECT_EQ(play_game(white, black, config).termination, Termination::time_forfeit);
  EXPECT_FALSE(white.running());
}

// --- xboard ---------------------------------------------------------------------------

namespace {

EngineConfig fake_xboard(const std::string& name, const std::string& args = "") {
  auto config = fake(name, args);
  config.protocol = Protocol::xboard;
  return config;
}

// the lines of `log` that start with one of `prefixes`, in order
std::vector<std::string> sent_lines(const std::string& log, const std::vector<std::string>& prefixes) {
  std::vector<std::string> out;
  for(const auto& line : lines_of(log))
    for(const auto& prefix : prefixes)
      if(line.rfind(prefix, 0) == 0) {
        out.push_back(line);
        break;
      }
  return out;
}

}  // namespace

TEST(core_xboard, parse_feature_line_reads_quoted_and_plain_values) {
  const auto features = parse_feature_line("feature myname=\"Fairy Max 5\" setboard=1 option=\"Hash -spin 16 1 64\" done=0");
  ASSERT_EQ(features.size(), 4u);
  EXPECT_EQ(features[0], (std::pair<std::string, std::string>{ "myname", "Fairy Max 5" }));
  EXPECT_EQ(features[1], (std::pair<std::string, std::string>{ "setboard", "1" }));
  EXPECT_EQ(features[2], (std::pair<std::string, std::string>{ "option", "Hash -spin 16 1 64" }));
  EXPECT_EQ(features[3], (std::pair<std::string, std::string>{ "done", "0" }));
  EXPECT_TRUE(parse_feature_line("move e2e4").empty());
}

TEST(core_xboard, parse_xboard_option_reads_every_type) {
  const auto spin = parse_xboard_option("Hash Size -spin 16 1 1024");
  ASSERT_TRUE(spin);
  EXPECT_EQ(spin->name, "Hash Size");
  EXPECT_EQ(spin->type, "spin");
  EXPECT_EQ(spin->default_value, "16");
  EXPECT_EQ(spin->min, 1);
  EXPECT_EQ(spin->max, 1024);
  EXPECT_EQ(parse_xboard_option("Skill -slider 5 0 20")->type, "spin");
  EXPECT_EQ(parse_xboard_option("Use NNUE -check 1")->default_value, "true");
  EXPECT_EQ(parse_xboard_option("Ponder -check 0")->default_value, "false");
  const auto combo = parse_xboard_option("Style -combo Solid /// *Normal /// Risky");
  ASSERT_TRUE(combo);
  EXPECT_EQ(combo->vars, (std::vector<std::string>{ "Solid", "Normal", "Risky" }));
  EXPECT_EQ(combo->default_value, "Normal");
  const auto file = parse_xboard_option("VariantPath -file ");
  ASSERT_TRUE(file);
  EXPECT_EQ(file->type, "string");
  EXPECT_EQ(file->default_value, "");
  EXPECT_EQ(parse_xboard_option("EvalFile -path my net.nnue")->default_value, "my net.nnue");
  EXPECT_EQ(parse_xboard_option("Clear Hash -button")->type, "button");
  EXPECT_EQ(parse_xboard_option("Save -save")->type, "button");
  // a dash inside the name is not the type
  EXPECT_EQ(parse_xboard_option("Multi-PV -spin 1 1 500")->name, "Multi-PV");
  EXPECT_FALSE(parse_xboard_option("NoType"));
}

TEST(core_xboard, parse_thinking_score_reads_cp_and_mate) {
  EXPECT_EQ(parse_thinking_score("9 -42 120 5000 e2e4 e7e5")->cp, -42);
  EXPECT_FALSE(parse_thinking_score("9 -42 120 5000 e2e4")->mate);
  EXPECT_EQ(parse_thinking_score("12& 31 7 900 Nf3")->cp, 31);
  EXPECT_EQ(parse_thinking_score("12& 31 7 900 Nf3")->depth, 12);
  const auto win = parse_thinking_score("20 100003 50 9000 Qh5");
  ASSERT_TRUE(win);
  EXPECT_TRUE(win->mate);
  EXPECT_EQ(win->cp, Score::mate_score - 3);
  EXPECT_EQ(parse_thinking_score("20 -100002 50 9000 Kh1")->cp, -Score::mate_score + 2);
  EXPECT_FALSE(parse_thinking_score("move e2e4"));
  EXPECT_FALSE(parse_thinking_score("pong 1"));
  EXPECT_FALSE(parse_thinking_score("feature done=1"));
}

TEST(core_xboard, engine_moves_are_written_as_the_referee_reads_them) {
  const std::string start(maharajah::Fen::start_position);
  EXPECT_EQ(xboard_move_to_uci(start, { }, "e2e4"), "e2e4");
  EXPECT_EQ(xboard_move_to_uci(start, { }, "Nf3"), "g1f3");
  EXPECT_EQ(xboard_move_to_uci(start, { "e2e4" }, "e5"), "e7e5");
  const std::string castle = "r3k2r/8/8/8/8/8/8/R3K2R w KQkq - 0 1";
  EXPECT_EQ(xboard_move_to_uci(castle, { }, "O-O"), "e1g1");
  EXPECT_EQ(xboard_move_to_uci(castle, { }, "0-0-0"), "e1c1");
  EXPECT_EQ(xboard_move_to_uci(castle, { "e1g1" }, "O-O-O"), "e8c8");
  const std::string promote = "8/4P3/8/8/8/8/k7/6K1 w - - 0 1";
  EXPECT_EQ(xboard_move_to_uci(promote, { }, "e7e8Q"), "e7e8q");
  EXPECT_EQ(xboard_move_to_uci(promote, { }, "e7e8=N"), "e7e8n");
  EXPECT_EQ(xboard_move_to_uci(promote, { }, "e8=Q+"), "e7e8q");
  // not a move of the position: kept as written, so the referee reports it
  EXPECT_EQ(xboard_move_to_uci(start, { }, "Qh5"), "Qh5");
  EXPECT_EQ(xboard_move_to_uci(start, { }, "a1a1"), "a1a1");
}

TEST(core_xboard, handshake_reads_features_and_sends_options) {
  const auto log = temp_path("xboard_handshake.log");
  auto config = fake_xboard("Alpha", "--log " + log);
  config.options = { { "Hash", "64" }, { "Use NNUE", "false" } };
  Engine engine(config);
  engine.start();
  EXPECT_EQ(engine.id_name(), "Alpha");
  ASSERT_EQ(engine.options().size(), 4u);
  EXPECT_EQ(engine.options()[0].name, "Hash");
  EXPECT_EQ(engine.options()[1].type, "check");
  EXPECT_EQ(engine.options()[2].default_value, "Normal");
  EXPECT_EQ(engine.options()[3].default_value, "my net.nnue");
  engine.stop();
  EXPECT_EQ(sent_lines(log, { "xboard", "protover", "option", "ping" }),
            (std::vector<std::string>{ "xboard", "protover 2", "option Hash=64", "option Use NNUE=0", "ping 1" }));
  EXPECT_FALSE(sent_lines(log, { "accepted setboard" }).empty());
}

TEST(core_xboard, game_against_uci_keeps_the_engine_in_force_mode) {
  const auto log = temp_path("xboard_game.log");
  auto config = quick_game(3);
  const auto record = play_game(fake_xboard("W", "--script e2e4,g1f3,f1c4 --log " + log), fake("B", "--script e7e5,b8c6,g8f6"), config);
  EXPECT_EQ(record.termination, Termination::max_moves);
  EXPECT_EQ(record.uci_moves, (std::vector<std::string>{ "e2e4", "e7e5", "g1f3", "b8c6", "f1c4", "g8f6" }));
  const auto game = sent_lines(log, { "new", "force", "level", "setboard", "usermove", "go", "time", "otim" });
  ASSERT_GE(game.size(), 10u);
  EXPECT_EQ(game[0], "new");
  EXPECT_EQ(game[1], "force");
  EXPECT_EQ(game[2], "level 0 0:05 0.05");
  EXPECT_EQ(game[3], "force");
  EXPECT_EQ(game[4], "time 500");
  EXPECT_EQ(game[5], "otim 500");
  EXPECT_EQ(game[6], "go");
  // the engine's own move is never sent back; the opponent's goes in force mode
  EXPECT_EQ(game[7], "force");
  EXPECT_EQ(game[8], "usermove e7e5");
  EXPECT_TRUE(sent_lines(log, { "setboard" }).empty());
  EXPECT_TRUE(sent_lines(log, { "usermove e2e4", "usermove g1f3" }).empty());
}

TEST(core_xboard, black_engine_gets_its_own_clock_as_time) {
  const auto log = temp_path("xboard_black.log");
  auto white = fake("W");
  white.tc = TimeControl{ 2000, 0 };
  play_game(white, fake_xboard("B", "--log " + log), quick_game(1));
  EXPECT_EQ(sent_lines(log, { "level" }), (std::vector<std::string>{ "level 0 0:05 0.05" }));
  // white's 2 s less the time its first move took
  const int otim = std::stoi(sent_lines(log, { "otim" }).front().substr(5));
  EXPECT_LE(otim, 200);
  EXPECT_GT(otim, 150);
  EXPECT_EQ(sent_lines(log, { "time" }).front(), "time 500");
}

TEST(core_xboard, two_xboard_engines_play_from_a_set_position) {
  const auto log = temp_path("xboard_setboard.log");
  auto config = quick_game(2);
  config.start_fen = "4k3/8/8/8/8/8/4P3/4K3 b - - 0 1";
  const auto record = play_game(fake_xboard("W", "--log " + log), fake_xboard("B"), config);
  EXPECT_EQ(record.termination, Termination::max_moves) << record.detail;
  EXPECT_EQ(record.uci_moves.size(), 4u);
  EXPECT_EQ(sent_lines(log, { "setboard" }), (std::vector<std::string>{ "setboard " + config.start_fen }));
}

TEST(core_xboard, san_engine_gets_and_sends_san) {
  const auto log = temp_path("xboard_san.log");
  const auto record = play_game(fake_xboard("W", "--san --script e2e4,g1f3,f1c4 --log " + log), fake("B", "--script e7e5,b8c6,g8f6"), quick_game(3));
  EXPECT_EQ(record.termination, Termination::max_moves) << record.detail;
  EXPECT_EQ(record.uci_moves, (std::vector<std::string>{ "e2e4", "e7e5", "g1f3", "b8c6", "f1c4", "g8f6" }));
  EXPECT_EQ(sent_lines(log, { "usermove" }), (std::vector<std::string>{ "usermove e5", "usermove Nc6" }));
}

TEST(core_xboard, castling_written_as_o_o_is_the_king_move) {
  auto config = quick_game(1);
  config.start_fen = "r3k2r/pppppppp/8/8/8/8/PPPPPPPP/R3K2R w KQkq - 0 1";
  const auto record = play_game(fake_xboard("W", "--script e1g1 --reply O-O"), fake("B"), config);
  ASSERT_FALSE(record.uci_moves.empty()) << record.detail;
  EXPECT_EQ(record.uci_moves[0], "e1g1");
  EXPECT_EQ(record.san_moves[0], "O-O");
}

TEST(core_xboard, resign_loses) {
  const auto record = play_game(fake("W"), fake_xboard("B", "--resign-at 2"), quick_game());
  EXPECT_EQ(record.outcome, Outcome::white_wins);
  EXPECT_EQ(record.termination, Termination::resignation);
  EXPECT_EQ(record.uci_moves.size(), 3u);
  EXPECT_EQ(record.detail, "B resigns");
}

// Regression: Fairy-Stockfish over xboard claims "1/2-1/2 {Draw}" by its own rules in a
// variant K v K the referee plays on, and then waits; that read as a time forfeit.
TEST(core_xboard, result_claim_instead_of_a_move_loses_at_once) {
  auto config = quick_game();
  config.tc = { 60000, 0 };
  const auto before = std::chrono::steady_clock::now();
  const auto record = play_game(fake_xboard("W", "--claim-at 2"), fake("B"), config);
  EXPECT_LT(std::chrono::steady_clock::now() - before, std::chrono::seconds(5));
  EXPECT_EQ(record.outcome, Outcome::black_wins);
  EXPECT_EQ(record.termination, Termination::false_claim);
  EXPECT_EQ(record.detail, "W: 1/2-1/2 {Draw}");
}

// Sjaak II in shatranj claims its own bare king lost a ply before Fairy-Stockfish's rules
// end the game (the bared side may still bare back): every move of it loses, so the claim
// holds; the wrong result claimed is false.
TEST(core_xboard, result_claim_that_every_move_reaches_is_the_result) {
  auto config = quick_game();
  config.variant = "shatranj";
  config.start_fen = "8/6k1/8/4N3/4K3/8/8/8 b - - 0 83";
  auto record = play_game(fake("W"), fake_xboard("B", "--claim-at 1 --claim \"1-0 {Bare king}\""), config);
  EXPECT_EQ(record.outcome, Outcome::white_wins);
  EXPECT_EQ(record.termination, Termination::variant_rule) << record.detail;
  EXPECT_EQ(record.detail, "B: 1-0 {Bare king}");
  record = play_game(fake("W"), fake_xboard("B", "--claim-at 1 --claim \"0-1 {Bare king}\""), config);
  EXPECT_EQ(record.outcome, Outcome::white_wins);
  EXPECT_EQ(record.termination, Termination::false_claim);
}

TEST(core_xboard, illegal_move_loses) {
  const auto record = play_game(fake_xboard("W", "--illegal-at 2"), fake("B"), quick_game());
  EXPECT_EQ(record.termination, Termination::illegal_move);
  EXPECT_EQ(record.detail, "a1a1");
}

TEST(core_xboard, thinking_output_feeds_adjudication) {
  auto config = quick_game();
  config.adjudication.resign_move_count = 2;
  config.adjudication.resign_score = 500;
  const auto record = play_game(fake("W", "--score 10"), fake_xboard("B", "--score -600"), config);
  EXPECT_EQ(record.termination, Termination::adjudicated_resign);
  EXPECT_EQ(record.outcome, Outcome::white_wins);
}

TEST(core_xboard, bare_moves_without_usermove_feature) {
  const auto log = temp_path("xboard_bare.log");
  const auto record = play_game(fake_xboard("W", "--no-usermove --log " + log), fake("B", "--script e7e5"), quick_game(1));
  EXPECT_EQ(record.termination, Termination::max_moves) << record.detail;
  EXPECT_TRUE(sent_lines(log, { "usermove" }).empty());
}

// Regression: a UCI engine set to xboard was taken for a protocol version 1 engine; the
// tournament started, the engine never moved, and the live board stood still.
TEST(core_xboard, engine_that_does_not_speak_xboard_fails_to_start) {
  Engine engine(fake_xboard("Uci", "--uci-only"));
  try {
    engine.start();
    ADD_FAILURE() << "started";
  } catch(const EngineError& e) {
    EXPECT_EQ(e.kind(), EngineError::Kind::start_failed);
    EXPECT_NE(std::string(e.what()).find("does not speak xboard"), std::string::npos) << e.what();
  }
  EXPECT_FALSE(engine.running());
}

// Regression: MicroChess (protocol version 1, no force mode) was refused at the start; in
// force mode it would answer the opponent's move and then move for the opponent at go.
TEST(core_xboard, version_1_engine_answers_the_opponents_moves) {
  const auto log = temp_path("xboard_v1.log");
  auto config = fake_xboard("Micro", "--v1 --no-force --log " + log);
  config.options = { { "Hash", "64" } };
  Engine micro(config), other(fake("Other"));
  auto record = play_game(micro, other, quick_game(3));
  EXPECT_EQ(record.termination, Termination::max_moves) << record.detail;
  ASSERT_EQ(record.uci_moves.size(), 6u);
  const auto lines = lines_of(log);
  EXPECT_EQ(std::vector<std::string>(lines.begin(), lines.begin() + std::min<size_t>(lines.size(), 10)),
            (std::vector<std::string>{ "xboard", "protover 2", "uci", "new", "post", "easy", "level 0 0:05 0.05", "time 500",
                                       "otim 500", "go" }));
  ASSERT_GE(lines.size(), 13u);
  EXPECT_EQ(lines[10].rfind("time ", 0), 0u);
  EXPECT_EQ(lines[11].rfind("otim ", 0), 0u);
  EXPECT_EQ(lines[12], record.uci_moves[1]);
  EXPECT_EQ(sent_lines(log, { "go" }).size(), 1u);

  // no ping to tell where the last game's output ends: a new process plays the next game, now
  // as Black (never told to go), and is not asked again what it speaks
  record = play_game(other, micro, quick_game(2));
  EXPECT_EQ(record.termination, Termination::max_moves) << record.detail;
  EXPECT_EQ(record.uci_moves.size(), 4u);
  EXPECT_EQ(sent_lines(log, { "go" }).size(), 1u);
  EXPECT_EQ(sent_lines(log, { "xboard" }).size(), 2u);
  EXPECT_EQ(sent_lines(log, { "uci" }).size(), 1u);
  EXPECT_TRUE(sent_lines(log, { "force", "ping", "option", "setboard" }).empty());
}

TEST(core_xboard, version_1_promotion_without_a_letter_is_a_queen) {
  const std::string script = " --no-promotion-letter --script h2h4,h4g5,g5h6,h6h7,h7g8q";
  const auto black = fake("B", "--script g7g5,h7h6,a7a6,a6a5");
  auto record = play_game(fake_xboard("W", "--v1" + script), black, quick_game(5));
  EXPECT_EQ(record.termination, Termination::max_moves) << record.detail;
  ASSERT_GE(record.uci_moves.size(), 9u);
  EXPECT_EQ(record.uci_moves[8], "h7g8q");
  // version 2 spells the piece out
  record = play_game(fake_xboard("W", script), black, quick_game(5));
  EXPECT_EQ(record.termination, Termination::illegal_move);
  EXPECT_EQ(record.detail, "h7g8");
}

TEST(core_xboard, version_1_engine_cannot_start_from_a_position) {
  auto config = quick_game(2);
  config.start_fen = "4k3/8/8/8/8/8/4P3/4K3 w - - 0 1";
  const auto record = play_game(fake_xboard("W", "--v1"), fake("B"), config);
  EXPECT_EQ(record.termination, Termination::engine_failure);
  EXPECT_NE(record.detail.find("cannot start from a position"), std::string::npos) << record.detail;
}

TEST(core_xboard, uci_engine_that_does_not_speak_uci_fails_to_start) {
  Engine engine(fake("Silent", "--no-uciok"));
  try {
    engine.start(500);
    ADD_FAILURE() << "started";
  } catch(const EngineError& e) {
    EXPECT_EQ(e.kind(), EngineError::Kind::start_failed);
  }
}

TEST(core_xboard, tournament_with_a_non_xboard_engine_stops_before_the_first_game) {
  TournamentConfig config;
  config.game = quick_game(2);
  struct Counter : TournamentObserver {
    int started{ };
    void tournament_started(const std::vector<Pairing>&) override { ++started; }
  } counter;
  EXPECT_THROW(run_tournament({ fake_xboard("A"), fake_xboard("Uci", "--uci-only") }, config, &counter), std::runtime_error);
  EXPECT_EQ(counter.started, 0);
}

TEST(core_xboard, tournament_engines_must_share_one_protocol) {
  TournamentConfig config;
  config.game = quick_game(2);
  try {
    run_tournament({ fake("A"), fake_xboard("B") }, config);
    ADD_FAILURE() << "mixed protocols accepted";
  } catch(const std::invalid_argument& e) {
    EXPECT_STREQ(e.what(), "every engine must speak the same protocol: A is UCI, B is xboard");
  }
  EXPECT_THROW(check_same_protocol({ fake_xboard("A"), fake_xboard("B"), fake("C") }), std::invalid_argument);
  EXPECT_NO_THROW(check_same_protocol({ fake("A"), fake("B") }));
  EXPECT_NO_THROW(check_same_protocol({ fake_xboard("A"), fake_xboard("B") }));
  // all xboard: the tournament plays
  EXPECT_EQ(run_tournament({ fake_xboard("A"), fake_xboard("B") }, config).size(), 2u);
}

TEST(core_xboard, kept_engine_plays_the_next_game_after_new) {
  Engine white(fake_xboard("W")), black(fake_xboard("B"));
  EXPECT_EQ(play_game(white, black, quick_game(2)).termination, Termination::max_moves);
  const auto second = play_game(white, black, quick_game(2));
  EXPECT_EQ(second.termination, Termination::max_moves) << second.detail;
  EXPECT_EQ(second.uci_moves.size(), 4u);
}

// --- SAN and PGN ----------------------------------------------------------------------

TEST(core_xboard, result_announced_after_mate_is_not_a_claim_in_the_next_game) {
  auto black_config = fake("B", "--v1 --script e7e5,d8h4 --announce \"0-1 {Black mates}\"");
  black_config.protocol = Protocol::xboard;
  Engine white(fake("W", "--script f2f3,g2g4")), black(black_config);
  for(int game = 1; game <= 3; ++game) {
    const auto record = play_game(white, black, quick_game());
    EXPECT_EQ(record.termination, Termination::checkmate) << "game " << game << ": " << record.detail;
    EXPECT_EQ(record.outcome, Outcome::black_wins);
    EXPECT_EQ(record.san_moves.size(), 4u);
  }
}

TEST(core_pgn, san_disambiguation_castling_promotion_en_passant) {
  // knights on b1 and f3 both reach d2: file disambiguation
  EXPECT_EQ(san_of("4k3/8/8/8/8/5N2/8/1N2K3 w - - 0 1", "b1d2"), "Nbd2");
  // rooks on a1 and a5 both reach a3: rank disambiguation
  EXPECT_EQ(san_of("4k3/8/8/R7/8/8/8/R3K3 w - - 0 1", "a1a3"), "R1a3");
  EXPECT_EQ(san_of("r3k2r/8/8/8/8/8/8/R3K2R w KQkq - 0 1", "e1g1"), "O-O");
  EXPECT_EQ(san_of("r3k2r/8/8/8/8/8/8/R3K2R b KQkq - 0 1", "e8c8"), "O-O-O");
  EXPECT_EQ(san_of("4k3/1P6/8/8/8/8/8/4K3 w - - 0 1", "b7b8q"), "b8=Q+");
  EXPECT_EQ(san_of("4k3/8/8/3pP3/8/8/8/4K3 w - d6 0 1", "e5d6"), "exd6");
  EXPECT_EQ(san_of("4k3/8/8/8/8/8/8/R3K3 w - - 0 1", "a1a8"), "Ra8+");
}

TEST(core_pgn, san_of_a_pinned_rival_needs_no_disambiguation) {
  // knights on b5 and e2 both reach d4, but the rook on e8 pins the e2 knight
  EXPECT_EQ(san_of("4r1k1/8/8/1N6/8/8/4N3/4K3 w - - 0 1", "b5d4"), "Nd4");
  EXPECT_EQ(san_of("6k1/8/8/1N6/8/8/4N3/4K3 w - - 0 1", "b5d4"), "Nbd4");
}

TEST(core_pgn, san_uses_fen_letters_for_fairy_pieces) {
  EXPECT_EQ(san_of("4k3/8/8/8/8/8/8/A3K3 w - - 0 1", "a1b3"), "Ab3");
  // wazir W steps one square orthogonally
  EXPECT_EQ(san_of("4k3/8/8/8/8/8/8/W3K3 w - - 0 1", "a1a2"), "Wa2");
}

TEST(core_pgn, pgn_has_tags_numbered_san_and_termination) {
  GameRecord record;
  record.white = "A \"quoted\"";
  record.black = "B";
  record.start_fen = maharajah::Fen::start_position;
  record.white_tc = record.black_tc = { 10000, 100 };
  record.event = "Test";
  record.round = "3";
  record.date = "2026.12.01";
  record.san_moves = { "f3", "e5", "g4", "Qh4#" };
  record.outcome = Outcome::black_wins;
  record.termination = Termination::checkmate;
  const auto pgn = to_pgn(record);
  EXPECT_NE(pgn.find("[White \"A \\\"quoted\\\"\"]"), std::string::npos) << pgn;
  EXPECT_NE(pgn.find("[TimeControl \"10+0.1\"]"), std::string::npos) << pgn;
  EXPECT_NE(pgn.find("[Termination \"normal\"]"), std::string::npos) << pgn;
  EXPECT_EQ(pgn.find("[FEN"), std::string::npos) << pgn;
  EXPECT_EQ(pgn.find("[Variant"), std::string::npos) << pgn;
  EXPECT_NE(pgn.find("1. f3 e5 2. g4 Qh4# {checkmate} 0-1"), std::string::npos) << pgn;
}

TEST(core_pgn, pgn_from_a_fairy_position_with_black_to_move) {
  GameRecord record;
  record.white = "A";
  record.black = "B";
  record.start_fen = "4k3/8/8/8/8/8/8/A3K3 b - - 0 12";
  record.san_moves = { "Kd7", "Ab3" };
  record.outcome = Outcome::draw;
  record.termination = Termination::max_moves;
  const auto pgn = to_pgn(record);
  EXPECT_NE(pgn.find("[Variant \"akhara17\"]"), std::string::npos) << pgn;
  EXPECT_NE(pgn.find("[SetUp \"1\"]"), std::string::npos) << pgn;
  EXPECT_NE(pgn.find("[Termination \"adjudication\"]"), std::string::npos) << pgn;
  EXPECT_NE(pgn.find("12... Kd7 13. Ab3 {move limit} 1/2-1/2"), std::string::npos) << pgn;
}

TEST(core_pgn, moves_carry_the_engines_score_depth_and_time) {
  GameRecord record;
  record.start_fen = maharajah::Fen::start_position;
  record.san_moves = { "e4", "e5", "Qh5", "Nc6" };
  record.notes = { { Score{ 34, false, 18 }, 4450 },
                   { Score{ -20, false, 0 }, 1200 },
                   { Score{ Score::mate_score - 3, true, 9 }, 50 },
                   { std::nullopt, 7 } };
  record.outcome = Outcome::draw;
  record.termination = Termination::max_moves;
  const auto pgn = to_pgn(record);
  std::string movetext;
  std::istringstream in(pgn.substr(pgn.find("\n\n") + 2));
  for(std::string line; std::getline(in, line);) movetext += (movetext.empty() || line.empty() ? "" : " ") + line;
  EXPECT_NE(movetext.find("1. e4 {+0.34/18 4.45s} e5 {-0.20 1.20s} 2. Qh5 {+M3/9 0.05s} Nc6 {0.01s}"),
            std::string::npos)
    << pgn;
}

TEST(core_pgn, movetext_lines_stay_within_80_columns) {
  GameRecord record;
  record.start_fen = maharajah::Fen::start_position;
  for(int i = 0; i < 100; ++i) record.san_moves.push_back(i % 2 ? "Nf6" : "Nf3");
  const auto pgn = to_pgn(record);
  std::istringstream in(pgn);
  for(std::string line; std::getline(in, line);) EXPECT_LE(line.size(), 80u) << line;
}

TEST(core_pgn, time_control_parse_and_format) {
  EXPECT_EQ(parse_tc("10+0.1").base_ms, 10000);
  EXPECT_EQ(parse_tc("10+0.1").increment_ms, 100);
  EXPECT_EQ(parse_tc("60").increment_ms, 0);
  EXPECT_EQ(format_tc(parse_tc("0.5+0.05")), "0.5+0.05");
  EXPECT_EQ(format_tc(parse_tc("60")), "60");
  EXPECT_THROW(parse_tc("abc"), std::invalid_argument);
  EXPECT_THROW(parse_tc("10+x"), std::invalid_argument);
  EXPECT_THROW(parse_tc("0+1"), std::invalid_argument);
  EXPECT_THROW(parse_tc("-5"), std::invalid_argument);
}

// --- tournaments ----------------------------------------------------------------------

TEST(core_tournament, round_robin_schedule_swaps_colours_per_opening) {
  const std::vector<std::string> openings{ "fenA", "fenB" };
  const auto schedule = make_schedule(Format::round_robin, 3, 2, openings);
  ASSERT_EQ(schedule.size(), 12u);  // 3 pairs x 2 colours x 2 rounds
  EXPECT_EQ(schedule[0].white, 0);
  EXPECT_EQ(schedule[0].black, 1);
  EXPECT_EQ(schedule[1].white, 1);
  EXPECT_EQ(schedule[1].black, 0);
  EXPECT_EQ(schedule[0].fen, "fenA");
  EXPECT_EQ(schedule[1].fen, "fenA");
  EXPECT_EQ(schedule[2].fen, "fenB");
  EXPECT_EQ(schedule[4].fen, "fenA");  // openings cycle
  EXPECT_EQ(schedule[6].round, 2);
  for(size_t i = 0; i < schedule.size(); ++i) EXPECT_EQ(schedule[i].game, static_cast<int>(i) + 1);
}

TEST(core_tournament, gauntlet_schedule_pits_the_first_engine_against_the_rest) {
  const auto schedule = make_schedule(Format::gauntlet, 4, 1, {});
  ASSERT_EQ(schedule.size(), 6u);
  for(const auto& pairing : schedule) {
    EXPECT_TRUE(pairing.white == 0 || pairing.black == 0);
    EXPECT_EQ(pairing.fen, maharajah::Fen::start_position);
  }
  EXPECT_THROW(make_schedule(Format::gauntlet, 1, 1, {}), std::invalid_argument);
  EXPECT_THROW(make_schedule(Format::round_robin, 2, 0, {}), std::invalid_argument);
}

TEST(core_tournament, read_openings_accepts_fen_epd_comments_and_akhara_fields) {
  std::istringstream in(
    "# armies\n"
    "\n"
    "rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq e3 0 1\n"
    "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - bm e4; id \"start\";\r\n"
    "4k3/8/8/8/8/8/8/W3K3 w - - 0 1 V\n");
  const auto fens = read_openings(in);
  ASSERT_EQ(fens.size(), 3u);
  EXPECT_EQ(fens[1], "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1");
  EXPECT_EQ(fens[2], "4k3/8/8/8/8/8/8/W3K3 w - - 0 1 V");

  std::istringstream bad("8/8/8 w - -\n");
  try {
    read_openings(bad, "bad.epd");
    FAIL();
  } catch(const std::invalid_argument& e) {
    EXPECT_NE(std::string(e.what()).find("bad.epd:1"), std::string::npos) << e.what();
  }
}

TEST(core_tournament, builtin_openings_are_distinct_positions_of_their_game) {
  for(const auto& [name, variant, count] : { std::tuple{ "chess", "", 144u }, std::tuple{ "chess", "chess", 144u },
                                             std::tuple{ "base17", "", 100u }, std::tuple{ "chess960", "fischerandom", 960u } }) {
    std::stringstream in;
    std::set<std::string> distinct;
    const auto rules = make_rules(variant);
    for(const auto& fen : builtin_openings(name)) {
      in << fen << '\n';
      std::istringstream fields(fen);
      std::string placement, side, castling;
      fields >> placement >> side >> castling;
      distinct.insert(placement + side + castling);
      ASSERT_FALSE(rules->set_fen(fen)) << fen;
      EXPECT_FALSE(rules->game_end()) << fen;
      EXPECT_FALSE(rules->legal_moves().empty()) << fen;
    }
    EXPECT_EQ(distinct.size(), count) << name;
    EXPECT_EQ(read_openings(in, name, variant).size(), count) << name;
  }
  const auto positions = builtin_openings("chess960");
  EXPECT_EQ(std::ranges::count(positions, "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w HAha - 0 1"), 1);
  EXPECT_THROW((void)builtin_openings("shogi"), std::invalid_argument);
}

TEST(core_tournament, standings_rank_by_score_percentage) {
  // a gauntlet: the first engine plays in every game and has the most points, not the best score
  const std::vector<Standing> standings{ { "Hero", 4, 0, 8 }, { "Best", 3, 0, 1 }, { "Idle" }, { "Same", 2, 0, 4 }, { "Worst", 1, 0, 3 } };
  std::vector<std::string> names;
  for(const auto& s : ranked(standings)) names.push_back(s.name);
  EXPECT_EQ(names, (std::vector<std::string>{ "Best", "Hero", "Same", "Worst", "Idle" }));
}

TEST(core_game, nodes_per_move_have_no_clock) {
  const auto log = temp_path("nodes.log"), clock_log = temp_path("nodes_clock.log");
  auto config = quick_game(2);
  config.tc = parse_tc("nodes=5000");
  // 300 ms a move is nobody's loss on time
  auto clocked = fake("B", "--log " + clock_log);
  clocked.tc = parse_tc("20+0.5");
  const auto record = play_game(fake("W", "--sleep 300 --log " + log), clocked, config);
  EXPECT_EQ(record.termination, Termination::max_moves);
  const auto lines = lines_of(log);
  EXPECT_EQ(std::count(lines.begin(), lines.end(), "go nodes 5000"), 2);
  const auto other = lines_of(clock_log);
  EXPECT_TRUE(std::ranges::any_of(other, [](const std::string& l) { return l == "go wtime 20000 btime 20000 winc 500 binc 500"; }));
  const auto pgn = to_pgn(record);
  EXPECT_NE(pgn.find("[WhiteTimeControl \"-\"]"), std::string::npos);
  EXPECT_NE(pgn.find("[WhiteNodesPerMove \"5000\"]"), std::string::npos);
  EXPECT_NE(pgn.find("[BlackTimeControl \"20+0.5\"]"), std::string::npos);
}

TEST(core_game, an_engine_that_ignores_the_node_limit_fails_at_once) {
  auto config = quick_game(2);
  config.tc = parse_tc("nodes=5000");
  const auto start = std::chrono::steady_clock::now();
  const auto record = play_game(fake("W", "--hang-at 1 --info-nodes 2000000"), fake("B"), config);
  EXPECT_LT(std::chrono::steady_clock::now() - start, std::chrono::seconds(5));
  EXPECT_EQ(record.termination, Termination::engine_failure);
  EXPECT_NE(record.detail.find("does not stop at 5000 nodes"), std::string::npos) << record.detail;
  // a little over the limit is how engines count
  EXPECT_EQ(play_game(fake("W", "--info-nodes 9000"), fake("B"), config).termination, Termination::max_moves);
}

TEST(core_game, node_limits_are_read_and_need_uci) {
  EXPECT_EQ(parse_tc("nodes=100000").nodes, 100000);
  EXPECT_EQ(format_tc(parse_tc("nodes=100000")), "nodes=100000");
  for(const char* bad : { "nodes=", "nodes=0", "nodes=-1", "nodes=1.5", "nodes=1000000000000", "nodes" })
    EXPECT_THROW((void)parse_tc(bad), std::invalid_argument) << bad;
  EXPECT_EQ(nodes_timeout_ms(1000), 70'000);
  EXPECT_EQ(nodes_timeout_ms(999'999'999'999), 3'600'000);
  EXPECT_THROW(check_node_limits({ fake_xboard("X") }, parse_tc("nodes=1")), std::invalid_argument);
  EXPECT_NO_THROW(check_node_limits({ fake("U") }, parse_tc("nodes=1")));
  EXPECT_NO_THROW(check_node_limits({ fake_xboard("X") }, parse_tc("1+0")));
}

#ifndef _WIN32
// A disk that takes no more: the file size limit of the process, lifted by the user's answer
// or never.
struct FullDisk : TournamentObserver {
  PauseGate pause;
  bool lift{ };
  size_t at_warning{ };
  std::string path;
  std::vector<EngineWarning> warnings;
  static void limit(const rlim_t bytes) {
    rlimit now{ };
    getrlimit(RLIMIT_FSIZE, &now);
    now.rlim_cur = bytes;
    setrlimit(RLIMIT_FSIZE, &now);
  }
  void engine_warned(const EngineWarning& warning) override {
    warnings.push_back(warning);
    at_warning = std::filesystem::file_size(path);
    if(lift) limit(RLIM_INFINITY);
    pause.release();
  }
};

TEST(core_tournament, a_full_disk_is_told_and_no_game_is_lost_or_cut) {
  signal(SIGXFSZ, SIG_IGN);  // the write fails instead
  for(const bool lift : { true, false }) {
    FullDisk disk;
    disk.lift = lift;
    disk.path = temp_path("full_disk.pgn");
    TournamentConfig config;
    config.game = quick_game(2);
    config.rounds = 3;
    config.pgn_path = disk.path;
    config.hold_on_trouble = true;
    config.pause = &disk.pause;
    // room for the first game and a part of the second (a game is about 240 bytes)
    FullDisk::limit(400);
    run_tournament({ fake("A"), fake("B") }, config, &disk);
    FullDisk::limit(RLIM_INFINITY);
    ASSERT_EQ(disk.warnings.size(), lift ? 1u : 2u);
    EXPECT_EQ(disk.warnings[0].kind, EngineWarning::Kind::pgn_unwritten);
    EXPECT_EQ(disk.warnings[0].value, disk.path);
    EXPECT_TRUE(disk.warnings[0].held);
    std::ifstream in(disk.path);
    const std::string text((std::istreambuf_iterator<char>(in)), {});
    size_t games = 0, ends = 0;
    for(size_t at = 0; (at = text.find("[Event ", at)) != std::string::npos; ++at) ++games;
    for(size_t at = 0; (at = text.find("1/2-1/2\n\n", at)) != std::string::npos; ++at) ++ends;
    EXPECT_EQ(games, lift ? 6u : 1u);
    EXPECT_EQ(ends, games) << "whole games only";
    EXPECT_GT(disk.at_warning, 0u);
    if(!lift) EXPECT_EQ(disk.warnings[1].kind, EngineWarning::Kind::pgn_incomplete);
  }
}
#endif

TEST(core_tournament, elo_estimate_matches_the_logistic_formula) {
  const auto even = estimate_elo({ "x", 5, 0, 5 });
  ASSERT_TRUE(even.elo.has_value());
  EXPECT_NEAR(*even.elo, 0.0, 1e-9);
  EXPECT_NEAR(even.los, 0.5, 1e-9);

  const auto good = estimate_elo({ "x", 30, 40, 10 });  // 50 / 80 = 62.5%
  ASSERT_TRUE(good.elo.has_value());
  EXPECT_NEAR(*good.elo, -400 * std::log10(1 / 0.625 - 1), 1e-9);
  ASSERT_TRUE(good.margin.has_value());
  EXPECT_GT(*good.margin, 30);
  EXPECT_LT(*good.margin, 80);
  EXPECT_GT(good.los, 0.99);

  EXPECT_FALSE(estimate_elo({ "x", 3, 0, 0 }).elo.has_value());
  EXPECT_FALSE(estimate_elo({ "x", 0, 0, 0 }).elo.has_value());
}

TEST(core_tournament, round_robin_plays_every_game_and_writes_pgn) {
  const auto pgn_path = temp_path("rr.pgn");
  TournamentConfig config;
  config.game = quick_game(4);
  config.pgn_path = pgn_path;
  config.openings = { "rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq e3 0 1" };
  struct Counter : TournamentObserver {
    int games{ }, standings{ };
    void game_finished(const GameRecord&) override { ++games; }
    void standings_updated(const std::vector<Standing>&, const GameRecord&) override { ++standings; }
  } counter;
  const auto standings = run_tournament({ fake("A"), fake("B", "--mode random --seed 7"), fake("C", "--crash-at 1") }, config, &counter);
  EXPECT_EQ(counter.games, 6);
  EXPECT_EQ(counter.standings, 6);
  ASSERT_EQ(standings.size(), 3u);
  // C crashes at its first move in each of its four games
  EXPECT_EQ(standings[2].losses, 4);
  EXPECT_EQ(standings[0].games() + standings[1].games() + standings[2].games(), 12);

  std::ifstream in(pgn_path);
  std::stringstream text;
  text << in.rdbuf();
  int events = 0;
  for(size_t at = 0; (at = text.str().find("[Event ", at)) != std::string::npos; ++at) ++events;
  EXPECT_EQ(events, 6);
  EXPECT_NE(text.str().find("[FEN \"rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq e3 0 1\"]"), std::string::npos);
}

// Regression: UCI_Chess960 left on in ordinary chess: the engine read e8g8 as no castling,
// moved for the other side and lost every game by an illegal move.
TEST(core_tournament, uci_chess960_follows_the_game_not_the_engines_settings) {
  const auto on_log = temp_path("960_on.log"), offered_log = temp_path("960_offered.log");
  auto on = fake("On", "--chess960 --log " + on_log);
  on.options = { { "uci_chess960", "true" }, { "Hash", "32" } };
  TournamentConfig config;
  config.game = quick_game(1);
  run_tournament({ on, fake("Offered", "--chess960 --log " + offered_log) }, config);
  EXPECT_EQ(sent_lines(on_log, { "setoption" }),
            (std::vector<std::string>{ "setoption name Hash value 32", "setoption name UCI_Chess960 value false" }));
  EXPECT_EQ(sent_lines(offered_log, { "setoption" }), (std::vector<std::string>{ "setoption name UCI_Chess960 value false" }));

  // on where the game castles so, also when the user left it off; nothing to an engine without it
  for(const auto& [variant, value] : { std::pair{ "fischerandom", "true" }, std::pair{ "capablanca", "false" } }) {
    const auto log = temp_path("960_variant.log"), plain_log = temp_path("960_plain.log");
    auto off = fake("Off", "--chess960 --log " + log);
    off.options = { { "UCI_Chess960", "false" } };
    Engine engine(off), plain(fake("Plain", "--log " + plain_log));
    for(Engine* e : { &engine, &plain }) {
      e->set_rules(variant);
      e->start();
      e->stop();
    }
    EXPECT_EQ(sent_lines(log, { "setoption" }), (std::vector<std::string>{ std::string("setoption name UCI_Chess960 value ") + value }));
    EXPECT_TRUE(sent_lines(plain_log, { "setoption" }).empty());
  }
}

TEST(core_tournament, an_engine_that_cannot_start_aborts_before_the_first_game) {
  TournamentConfig config;
  config.game = quick_game(2);
  EXPECT_THROW(run_tournament({ fake("A"), EngineConfig{ .name = "Ghost", .command = "/nonexistent/engine" } }, config), std::runtime_error);
}

TEST(core_tournament, shuffle_openings_is_a_seeded_permutation) {
  std::vector<std::string> openings;
  for(int i = 0; i < 20; ++i) openings.push_back("fen" + std::to_string(i));
  const auto a = shuffle_openings(openings, 42), b = shuffle_openings(openings, 42), c = shuffle_openings(openings, 43);
  EXPECT_EQ(a, b);
  EXPECT_NE(a, c);
  EXPECT_NE(a, openings);
  auto sorted = a;
  std::sort(sorted.begin(), sorted.end());
  auto expected = openings;
  std::sort(expected.begin(), expected.end());
  EXPECT_EQ(sorted, expected);
}

TEST(core_tournament, sprt_llr_bounds_and_decisions) {
  const Sprt sprt{ 0, 5, 0.05, 0.05 };
  const auto empty = sprt_status(sprt, Standing{ });
  EXPECT_NEAR(empty.lower, std::log(0.05 / 0.95), 1e-12);
  EXPECT_NEAR(empty.upper, std::log(0.95 / 0.05), 1e-12);
  EXPECT_EQ(empty.llr, 0);
  // reference values from an independent Python bisection of the same MLE equations
  const auto mid = sprt_status(sprt, { "x", 60, 20, 20 });
  EXPECT_NEAR(mid.llr, 0.70725, 1e-4);
  EXPECT_EQ(mid.decision, SprtDecision::none);
  EXPECT_NEAR(sprt_status(sprt, { "x", 400, 200, 200 }).llr, 3.73013, 1e-4);
  EXPECT_EQ(sprt_status(sprt, { "x", 400, 200, 200 }).decision, SprtDecision::accept_h1);
  EXPECT_NEAR(sprt_status(sprt, { "x", 200, 200, 400 }).llr, -3.94490, 1e-4);
  EXPECT_EQ(sprt_status(sprt, { "x", 200, 200, 400 }).decision, SprtDecision::accept_h0);
  // Regression: the normal approximation saw zero variance after only wins and accepted
  // H1 after two games. Ten straight wins are worth 10 ln(s1 / s0), nowhere near a decision.
  const auto wins = sprt_status(sprt, { "x", 10, 0, 0 });
  EXPECT_NEAR(wins.llr, 10 * std::log((1 / (1 + std::pow(10.0, -5.0 / 400))) / 0.5), 1e-3);
  EXPECT_EQ(wins.decision, SprtDecision::none);
  EXPECT_THROW(sprt_status({ 5, 0, 0.05, 0.05 }, Standing{ }), std::invalid_argument);
  EXPECT_THROW(sprt_status({ 0, 5, 0.6, 0.05 }, Standing{ }), std::invalid_argument);
}

TEST(core_tournament, sprt_stops_the_match_once_decided) {
  TournamentConfig config;
  config.game = quick_game(2);
  config.rounds = 50;
  // B always crashes: every game a win, ln(s1 / s0) = 0.418 each, so H1 after 8 games
  config.sprt = Sprt{ 0, 200, 0.05, 0.05 };
  struct Recorder : TournamentObserver {
    int games{ };
    std::vector<SprtStatus> sprt;
    void game_finished(const GameRecord&) override { ++games; }
    void sprt_updated(const SprtStatus& status) override { sprt.push_back(status); }
  } recorder;
  const auto standings = run_tournament({ fake("A"), fake("B", "--crash-at 1") }, config, &recorder);
  ASSERT_FALSE(recorder.sprt.empty());
  EXPECT_EQ(recorder.sprt.back().decision, SprtDecision::accept_h1);
  EXPECT_EQ(recorder.games, 8);
  EXPECT_EQ(recorder.sprt.size(), 8u);
  EXPECT_EQ(standings[0].wins, recorder.games);
  EXPECT_THROW(run_tournament({ fake("A"), fake("B"), fake("C") }, config), std::invalid_argument);
}

TEST(core_tournament, random_openings_follow_the_seed) {
  TournamentConfig config;
  config.game = quick_game(1);
  config.openings = { "8/8/8/4k3/8/8/4P3/4K3 w - - 0 1", "8/8/8/4k3/8/8/3P4/4K3 w - - 0 1",
                      "8/8/8/4k3/8/8/2P5/4K3 w - - 0 1", "8/8/8/4k3/8/8/1P6/4K3 w - - 0 1" };
  config.random_openings = true;
  config.seed = 7;
  config.rounds = 4;
  struct Recorder : TournamentObserver {
    std::vector<std::string> fens;
    void tournament_started(const std::vector<Pairing>& schedule) override {
      for(const auto& pairing : schedule) fens.push_back(pairing.fen);
    }
  } recorder;
  run_tournament({ fake("A"), fake("B") }, config, &recorder);
  const auto order = shuffle_openings(config.openings, 7);
  ASSERT_EQ(recorder.fens.size(), 8u);
  for(size_t i = 0; i < 8; ++i) EXPECT_EQ(recorder.fens[i], order[i / 2]);
}

TEST(core_tournament, engines_are_kept_between_games_unless_restart) {
  const auto kept_log = temp_path("kept.log"), restarted_log = temp_path("restarted.log");
  TournamentConfig config;
  config.game = quick_game(1);
  config.rounds = 2;
  auto restarted = fake("R", "--log " + restarted_log);
  restarted.restart = true;
  run_tournament({ fake("K", "--log " + kept_log), restarted }, config);
  const auto count = [](const std::string& path, const std::string& command) {
    int n = 0;
    for(const auto& line : lines_of(path)) n += line == command;
    return n;
  };
  // the start check plus four games
  EXPECT_EQ(count(kept_log, "uci"), 1);
  EXPECT_EQ(count(kept_log, "ucinewgame"), 4);
  EXPECT_EQ(count(restarted_log, "uci"), 5);
  EXPECT_EQ(count(restarted_log, "ucinewgame"), 4);
}

TEST(core_tournament, concurrent_games_all_count_once) {
  const auto pgn_path = temp_path("concurrent.pgn");
  TournamentConfig config;
  config.game = quick_game(3);
  config.rounds = 2;
  config.concurrency = 4;
  config.pgn_path = pgn_path;
  struct Recorder : TournamentObserver {
    int running{ }, most{ }, updates{ }, crashes_seen{ };
    std::vector<int> numbers;
    void game_started(const GameRecord&) override { most = std::max(most, ++running); }
    void game_finished(const GameRecord& record) override {
      --running;
      numbers.push_back(record.game_number);
      crashes_seen += record.termination == Termination::engine_failure;
    }
    void standings_updated(const std::vector<Standing>&, const GameRecord&) override { ++updates; }
  } recorder;
  const auto standings = run_tournament(
    { fake("A", "--sleep 15"), fake("B", "--sleep 15 --mode random"), fake("C", "--sleep 15"), fake("D", "--crash-at 2") },
    config, &recorder);
  EXPECT_EQ(recorder.updates, 24);
  EXPECT_GT(recorder.most, 1);
  std::sort(recorder.numbers.begin(), recorder.numbers.end());
  for(int i = 0; i < 24; ++i) EXPECT_EQ(recorder.numbers[i], i + 1);
  int games = 0;
  for(const auto& s : standings) games += s.games();
  EXPECT_EQ(games, 48);
  EXPECT_EQ(standings[3].losses, 12);  // D crashes in every game
  // Regression: pipe ends inherited by an engine spawned on another thread kept a crashed
  // engine's output open, so its crash read as a hang and a loss on time.
  EXPECT_EQ(recorder.crashes_seen, 12);
  std::ifstream in(pgn_path);
  std::stringstream text;
  text << in.rdbuf();
  int events = 0;
  for(size_t at = 0; (at = text.str().find("[Event ", at)) != std::string::npos; ++at) ++events;
  EXPECT_EQ(events, 24);
}

TEST(core_tournament, cancel_ends_the_tournament_without_counting_the_running_games) {
  std::atomic<bool> cancel{ false };
  TournamentConfig config;
  config.game = quick_game(4);
  config.rounds = 5;
  config.concurrency = 2;
  config.cancel = &cancel;
  struct Recorder : TournamentObserver {
    std::atomic<bool>* cancel{ };
    int finished{ }, cancelled{ }, pairings{ };
    void pairing_started(const Pairing&) override { ++pairings; }
    void game_finished(const GameRecord&) override {
      if(++finished == 3) *cancel = true;
    }
    void game_cancelled(const GameRecord&) override { ++cancelled; }
  } recorder;
  recorder.cancel = &cancel;
  const auto standings =
    run_tournament({ fake("A", "--sleep 5"), fake("B", "--sleep 5 --mode random") }, config, &recorder);
  EXPECT_EQ(standings[0].games(), recorder.finished);
  EXPECT_GE(recorder.finished, 3);
  EXPECT_LE(recorder.finished, 4);  // the other worker's game may end on its own first
  EXPECT_EQ(recorder.finished + recorder.cancelled, recorder.pairings);
  EXPECT_LT(recorder.pairings, 10);
}

TEST(core_tournament, pause_starts_no_game_until_resumed) {
  PauseGate gate;
  gate.hold();
  TournamentConfig config;
  config.game = quick_game(1);
  config.pause = &gate;
  struct Recorder : TournamentObserver {
    std::atomic<int> pairings{ };
    void pairing_started(const Pairing&) override { ++pairings; }
  } recorder;
  std::atomic<int> pairings_on_hold{ -1 };
  std::thread releaser([&] {
    std::this_thread::sleep_for(std::chrono::milliseconds(300));
    pairings_on_hold = recorder.pairings.load();
    gate.release();
  });
  const auto standings = run_tournament({ fake("A"), fake("B") }, config, &recorder);
  releaser.join();
  EXPECT_EQ(pairings_on_hold, 0);
  EXPECT_EQ(recorder.pairings, 2);
  EXPECT_EQ(standings[0].games(), 2);
}

TEST(core_tournament, check_game_reads_what_the_engine_says_it_plays) {
  using Kind = EngineWarning::Kind;
  const auto check = [](EngineConfig config, const std::string& variant) {
    Engine engine(config);
    engine.set_rules(variant);
    engine.start();
    return check_game(engine, variant);
  };
  const auto with = [](const std::string& args, std::vector<std::pair<std::string, std::string>> options) {
    auto config = fake("E", args);
    config.options = std::move(options);
    return config;
  };
  const std::string list = "--variants chess,xiangqi";

  // no list at all says nothing: Pikafish plays only xiangqi, Maharajah maharajahd
  EXPECT_FALSE(check(fake("E"), "xiangqi"));
  EXPECT_FALSE(check(fake("E", list), ""));
  EXPECT_FALSE(check(with(list, { { "UCI_Variant", "xiangqi" } }), "xiangqi"));

  auto warning = check(with(list, { { "UCI_Variant", "makruk" } }), "makruk");
  ASSERT_TRUE(warning);
  EXPECT_EQ(warning->kind, Kind::no_variant);
  EXPECT_EQ(warning->game, "makruk");
  // the file's games are not in the list read at the start
  EXPECT_FALSE(check(with(list, { { "VariantPath", "/v.ini" }, { "UCI_Variant", "makruk" } }), "makruk"));

  // told nothing, or left on another game
  warning = check(fake("E", list), "xiangqi");
  ASSERT_TRUE(warning);
  EXPECT_EQ(warning->kind, Kind::other_variant);
  EXPECT_EQ(warning->value, "chess");
  warning = check(with(list, { { "uci_variant", "xiangqi" } }), "");
  ASSERT_TRUE(warning);
  EXPECT_EQ(warning->kind, Kind::other_variant);
  EXPECT_EQ(warning->value, "xiangqi");
  EXPECT_EQ(warning->game, "chess");

  warning = check(fake("E"), "fischerandom");
  ASSERT_TRUE(warning);
  EXPECT_EQ(warning->kind, Kind::no_chess960);
  EXPECT_FALSE(check(fake("E", "--chess960"), "fischerandom"));

  // xboard: feature variants, "normal" = orthodox chess, a board size before the name
  const auto xboard = [](const std::string& args, const std::string& told) {
    auto config = fake("X", args);
    config.protocol = Protocol::xboard;
    config.variant = told;
    return config;
  };
  const std::string features = "--variants normal,10x8+0_capablanca";
  EXPECT_FALSE(check(xboard("", "makruk"), "makruk"));
  EXPECT_FALSE(check(xboard(features, ""), ""));
  EXPECT_FALSE(check(xboard(features, "capablanca"), "capablanca"));
  warning = check(xboard(features, "makruk"), "makruk");
  ASSERT_TRUE(warning);
  EXPECT_EQ(warning->kind, Kind::no_variant);
  warning = check(xboard(features, ""), "capablanca");
  ASSERT_TRUE(warning);
  EXPECT_EQ(warning->kind, Kind::other_variant);
}

namespace {

// Records the warnings and answers a held one after a moment: goes on, or stops.
struct WarningRecorder : TournamentObserver {
  PauseGate gate;
  std::atomic<bool> cancel{ false };
  bool stop{ };
  std::vector<EngineWarning> warnings;
  std::vector<int> games_before;  // finished before each warning
  int finished{ }, started{ }, started_on_hold{ -1 };
  std::vector<std::thread> answers;
  void pairing_started(const Pairing&) override { ++started; }
  void game_finished(const GameRecord&) override { ++finished; }
  void engine_warned(const EngineWarning& warning) override {
    warnings.push_back(warning);
    games_before.push_back(finished);
    EXPECT_EQ(gate.held(), warning.held);
    if(!warning.held) return;
    answers.emplace_back([this] {
      std::this_thread::sleep_for(std::chrono::milliseconds(200));
      started_on_hold = started;
      if(stop) {
        cancel = true;
        gate.wake();
      } else gate.release();
    });
  }
  std::vector<Standing> run(const std::vector<EngineConfig>& engines, TournamentConfig config) {
    config.pause = &gate;
    config.cancel = &cancel;
    config.hold_on_trouble = true;
    auto standings = run_tournament(engines, config, this);
    for(auto& answer : answers) answer.join();
    return standings;
  }
};

}  // namespace

TEST(core_tournament, repeated_own_failures_hold_the_tournament_once) {
  TournamentConfig config;
  config.game = quick_game(2);
  config.rounds = 3;
  WarningRecorder recorder;
  const auto standings = recorder.run({ fake("A"), fake("B", "--illegal-at 1") }, config);
  ASSERT_EQ(recorder.warnings.size(), 1u);
  EXPECT_EQ(recorder.warnings[0].kind, EngineWarning::Kind::repeated_failures);
  EXPECT_EQ(recorder.warnings[0].engine, "B");
  EXPECT_TRUE(recorder.warnings[0].held);
  EXPECT_EQ(recorder.games_before[0], 2);
  EXPECT_EQ(recorder.started_on_hold, 2);
  EXPECT_EQ(standings[1].losses, 6);  // went on to the end, not asked again

  WarningRecorder stopper;
  stopper.stop = true;
  EXPECT_EQ(stopper.run({ fake("A"), fake("B", "--crash-at 1") }, config)[1].losses, 2);
}

TEST(core_tournament, losing_by_play_or_with_no_game_left_does_not_hold) {
  TournamentConfig config;
  config.game = quick_game();
  config.game.adjudication.resign_move_count = 1;
  config.game.adjudication.resign_score = 500;
  config.rounds = 2;
  WarningRecorder lost;
  lost.run({ fake("A"), fake("B", "--score -900") }, config);
  EXPECT_TRUE(lost.warnings.empty());

  config.rounds = 1;
  WarningRecorder last;
  last.run({ fake("A"), fake("B", "--illegal-at 1") }, config);
  ASSERT_EQ(last.warnings.size(), 1u);
  EXPECT_FALSE(last.warnings[0].held);
}

TEST(core_tournament, an_engine_that_does_not_play_the_game_holds_before_the_first) {
  TournamentConfig config;
  config.game = quick_game(1);
  config.game.variant = "fischerandom";
  WarningRecorder recorder;
  recorder.run({ fake("A", "--chess960"), fake("B") }, config);
  ASSERT_EQ(recorder.warnings.size(), 1u);
  EXPECT_EQ(recorder.warnings[0].engine, "B");
  EXPECT_EQ(recorder.started_on_hold, 0);
  EXPECT_EQ(recorder.finished, 2);
}

// --- JSON protocol --------------------------------------------------------------------

TEST(core_json, strings_are_escaped) {
  EXPECT_EQ(json_string("a\"b\\c\nd\te\x01é"), "\"a\\\"b\\\\c\\nd\\te\\u0001é\"");
}

TEST(core_json, engine_line_lists_options) {
  Engine engine(fake("Alpha"));
  engine.start();
  const auto json = engine_json(engine);
  EXPECT_EQ(json.rfind("{\"event\":\"engine\",\"name\":\"Alpha\",\"author\":\"Akhara tests\",\"options\":[", 0), 0u) << json;
  EXPECT_NE(json.find("{\"name\":\"Hash\",\"type\":\"spin\",\"default\":\"16\",\"min\":1,\"max\":1024}"), std::string::npos) << json;
  EXPECT_NE(json.find("{\"name\":\"Style\",\"type\":\"combo\",\"default\":\"Normal\",\"vars\":[\"Solid\",\"Normal\"]}"), std::string::npos) << json;
}

TEST(core_json, warning_line) {
  std::ostringstream out;
  JsonObserver(out).engine_warned({ .kind = EngineWarning::Kind::other_variant, .engine = "A", .game = "chess", .value = "makruk", .held = true });
  EXPECT_EQ(out.str(), "{\"event\":\"warning\",\"kind\":\"other_variant\",\"engine\":\"A\",\"game\":\"chess\",\"value\":\"makruk\",\"held\":true}\n");
}

TEST(core_json, tournament_events_one_per_line) {
  std::ostringstream out;
  JsonObserver observer(out);
  TournamentConfig config;
  config.game = quick_game(1);
  const auto standings = run_tournament({ fake("A", "--score 30"), fake("B", "--mate -2") }, config, &observer);
  observer.tournament_finished(standings, false);
  std::vector<std::string> lines;
  std::istringstream in(out.str());
  for(std::string line; std::getline(in, line);) lines.push_back(line);
  // started, then per game: started, 2 moves, finished, standings
  ASSERT_EQ(lines.size(), 1u + 2 * 5 + 1) << out.str();
  EXPECT_EQ(lines[0].rfind("{\"event\":\"tournament_started\",\"schedule\":[{\"game\":1,\"round\":1,\"white\":0,\"black\":1,", 0), 0u);
  EXPECT_EQ(lines[1].rfind("{\"event\":\"game_started\",\"game\":1,\"round\":\"1\",\"white\":\"A\",\"black\":\"B\",", 0), 0u);
  EXPECT_NE(lines[2].find("\"ply\":1,\"uci\":\"a2a3\",\"san\":\"a3\",\"fen\":\"rnbqkbnr/pppppppp/8/8/8/P7/1PPPPPPP/RNBQKBNR b KQkq - 0 1"), std::string::npos) << lines[2];
  EXPECT_NE(lines[2].find("\"score\":{\"cp\":30,\"depth\":1}"), std::string::npos) << lines[2];
  EXPECT_NE(lines[3].find("\"score\":{\"mate\":-2,\"depth\":1}"), std::string::npos) << lines[3];
  EXPECT_EQ(lines[4].rfind("{\"event\":\"game_finished\",\"game\":1,\"result\":\"1/2-1/2\",\"termination\":\"max_moves\",\"reason\":\"move limit\",\"detail\":\"\",\"pgn\":\"[Event ", 0), 0u) << lines[4];
  EXPECT_EQ(lines[5], "{\"event\":\"standings\",\"after_game\":1,\"standings\":[{\"name\":\"A\",\"wins\":0,\"draws\":1,\"losses\":0,"
                      "\"points\":0.50,\"elo\":0.00,\"margin\":0.00,\"los\":0.50},{\"name\":\"B\",\"wins\":0,\"draws\":1,"
                      "\"losses\":0,\"points\":0.50,\"elo\":0.00,\"margin\":0.00,\"los\":0.50}]}");
  EXPECT_EQ(lines.back().rfind("{\"event\":\"tournament_finished\",\"cancelled\":false,\"standings\":[", 0), 0u);
}

// --- command line ---------------------------------------------------------------------

TEST(core_cli, parses_engines_tc_adjudication_and_each) {
  const auto cli = parse_cli({ "--engine", "name=A", "cmd=./a --x", "option.Hash=32", "--engine", "name=B", "cmd=./b",
                               "dir=/tmp", "--each", "option.Hash=16", "option.Threads=1", "--tc", "40+0.4", "--rounds",
                               "3", "--tournament", "gauntlet", "--draw", "movenumber=40", "movecount=8", "score=10",
                               "--resign", "movecount=3", "score=600", "--maxmoves", "200", "--pgnout", "out.pgn" });
  ASSERT_EQ(cli.engines.size(), 2u);
  EXPECT_EQ(cli.engines[0].command, "./a --x");
  // --each first, then the engine's own value wins
  EXPECT_EQ(cli.engines[0].options, (std::vector<std::pair<std::string, std::string>>{ { "Hash", "32" }, { "Threads", "1" } }));
  EXPECT_EQ(cli.engines[1].options, (std::vector<std::pair<std::string, std::string>>{ { "Hash", "16" }, { "Threads", "1" } }));
  EXPECT_EQ(cli.engines[1].directory, "/tmp");
  EXPECT_EQ(cli.tournament.game.tc.base_ms, 40000);
  EXPECT_EQ(cli.tournament.game.tc.increment_ms, 400);
  EXPECT_EQ(cli.tournament.rounds, 3);
  EXPECT_EQ(cli.tournament.format, Format::gauntlet);
  EXPECT_EQ(cli.tournament.game.adjudication.draw_move_number, 40);
  EXPECT_EQ(cli.tournament.game.adjudication.draw_move_count, 8);
  EXPECT_EQ(cli.tournament.game.adjudication.resign_score, 600);
  EXPECT_EQ(cli.tournament.game.adjudication.max_moves, 200);
  EXPECT_EQ(cli.tournament.pgn_path, "out.pgn");
}

TEST(core_cli, parses_protocol_and_variant) {
  const auto cli = parse_cli({ "--engine", "name=A", "cmd=./a", "proto=xboard", "variant=akhara17", "--engine", "name=B",
                               "cmd=./b", "--each", "proto=xboard" });
  ASSERT_EQ(cli.engines.size(), 2u);
  EXPECT_EQ(cli.engines[0].protocol, Protocol::xboard);
  EXPECT_EQ(cli.engines[0].variant, "akhara17");
  EXPECT_EQ(cli.engines[1].protocol, Protocol::xboard);
  // one protocol for every engine, --each's or the engines' own
  EXPECT_THROW(parse_cli({ "--engine", "name=A", "cmd=./a", "proto=xboard", "--engine", "name=B", "cmd=./b" }),
               std::invalid_argument);
  EXPECT_THROW(parse_cli({ "--engine", "name=A", "cmd=./a", "--engine", "name=B", "cmd=./b", "--each", "proto=xboard",
                           "--engine", "name=C", "cmd=./c", "proto=uci" }),
               std::invalid_argument);
  EXPECT_THROW(parse_cli({ "--engine", "name=A", "cmd=./a", "proto=cecp", "--engine", "name=B", "cmd=./b" }),
               std::invalid_argument);
  EXPECT_EQ(parse_cli({ "--probe", "cmd=./a", "proto=xboard" }).probe->protocol, Protocol::xboard);
}

TEST(core_cli, rejects_bad_input_with_a_message) {
  EXPECT_THROW(parse_cli({ "--engine", "name=A", "cmd=./a" }), std::invalid_argument);  // one engine
  EXPECT_THROW(parse_cli({ "--engine", "name=A", "cmd=./a", "--engine", "name=A", "cmd=./b" }), std::invalid_argument);
  EXPECT_THROW(parse_cli({ "--engine", "name=A", "cmd=./a", "--engine", "name=B", "cmd=./b", "--rounds", "0" }), std::invalid_argument);
  EXPECT_THROW(parse_cli({ "--engine", "name=A", "cmd=./a", "--engine", "name=B", "cmd=./b", "--bogus" }), std::invalid_argument);
  EXPECT_THROW(parse_cli({ "--engine", "name=A", "bad=1", "cmd=./a" }), std::invalid_argument);
  EXPECT_TRUE(parse_cli({ "--help" }).help);
}

TEST(core_cli, per_engine_tc_restart_openings_order_concurrency_sprt) {
  const auto cli = parse_cli({ "--engine", "name=A", "cmd=./a", "tc=5+0.05", "restart=off", "--engine", "name=B",
                               "cmd=./b", "--each", "restart=on", "tc=60", "--openings", "armies.epd", "order=random",
                               "--seed", "123", "--concurrency", "3", "--sprt", "elo0=0", "elo1=10", "alpha=0.1" });
  ASSERT_EQ(cli.engines.size(), 2u);
  EXPECT_EQ(cli.engines[0].tc, (TimeControl{ 5000, 50 }));
  EXPECT_FALSE(cli.engines[0].restart);  // its own restart=off wins over --each
  EXPECT_EQ(cli.engines[1].tc, (TimeControl{ 60000, 0 }));
  EXPECT_TRUE(cli.engines[1].restart);
  EXPECT_EQ(cli.openings_path, "armies.epd");
  EXPECT_TRUE(cli.tournament.random_openings);
  EXPECT_EQ(cli.tournament.seed, 123u);
  EXPECT_EQ(cli.tournament.concurrency, 3);
  ASSERT_TRUE(cli.tournament.sprt.has_value());
  EXPECT_EQ(cli.tournament.sprt->elo1, 10);
  EXPECT_EQ(cli.tournament.sprt->alpha, 0.1);
  EXPECT_EQ(cli.tournament.sprt->beta, 0.05);
}

TEST(core_cli, random_seed_survives_a_json_number) {
  for(int i = 0; i < 100; ++i) {
    const auto cli = parse_cli({ "--engine", "name=A", "cmd=a", "--engine", "name=B", "cmd=b", "--openings", "x.epd", "order=random" });
    EXPECT_LT(cli.tournament.seed, 1ull << 53);
  }
  // a given seed is taken as it is
  EXPECT_EQ(parse_cli({ "--engine", "name=A", "cmd=a", "--engine", "name=B", "cmd=b", "--seed", "18446744073709551615" }).tournament.seed,
            18446744073709551615ull);
}

TEST(core_cli, rejects_bad_new_options) {
  const std::vector<std::string> two{ "--engine", "name=A", "cmd=./a", "--engine", "name=B", "cmd=./b" };
  const auto with = [&](std::vector<std::string> extra) {
    auto args = two;
    args.insert(args.end(), extra.begin(), extra.end());
    return args;
  };
  EXPECT_THROW(parse_cli(with({ "--sprt", "elo0=5", "elo1=0" })), std::invalid_argument);
  EXPECT_THROW(parse_cli(with({ "--sprt", "elo1=5" })), std::invalid_argument);
  EXPECT_THROW(parse_cli(with({ "--engine", "name=C", "cmd=./c", "--sprt", "elo0=0", "elo1=5" })), std::invalid_argument);
  EXPECT_THROW(parse_cli(with({ "--openings", "f.epd", "order=shuffled" })), std::invalid_argument);
  EXPECT_THROW(parse_cli(with({ "--seed", "-1" })), std::invalid_argument);
  EXPECT_THROW(parse_cli(with({ "--concurrency", "0" })), std::invalid_argument);
  EXPECT_THROW(parse_cli(with({ "--each", "restart=maybe" })), std::invalid_argument);
  EXPECT_THROW(parse_cli(with({ "--each", "tc=fast" })), std::invalid_argument);
  EXPECT_THROW(parse_cli(with({ "--each", "name=X" })), std::invalid_argument);
}

TEST(core_cli, hold_on_trouble_needs_json) {
  const std::vector<std::string> args{ "--engine", "name=A", "cmd=a", "--engine", "name=B", "cmd=b", "--hold-on-trouble" };
  EXPECT_THROW(parse_cli(args), std::invalid_argument);
  auto json = args;
  json.push_back("--json");
  EXPECT_TRUE(parse_cli(json).tournament.hold_on_trouble);
}

TEST(core_cli, json_and_probe) {
  EXPECT_TRUE(parse_cli({ "--engine", "name=A", "cmd=./a", "--engine", "name=B", "cmd=./b", "--json" }).json);
  const auto probe = parse_cli({ "--probe", "cmd=./fsf --x", "dir=/tmp", "option.VariantPath=a.ini", "--json" });
  ASSERT_TRUE(probe.probe.has_value());
  EXPECT_EQ(probe.probe->command, "./fsf --x");
  EXPECT_EQ(probe.probe->directory, "/tmp");
  EXPECT_EQ(probe.probe->options.size(), 1u);
  EXPECT_TRUE(probe.json);
  EXPECT_TRUE(probe.engines.empty());
  EXPECT_THROW(parse_cli({ "--probe", "dir=/tmp" }), std::invalid_argument);
  EXPECT_THROW(parse_cli({ "--probe", "cmd=./a", "--engine", "name=A", "cmd=./a" }), std::invalid_argument);
}

TEST(EngineNotation, ShiftMoveRanks) {
  EXPECT_EQ(akhara::shift_move_ranks("h3e3", -1), "h2e2");
  EXPECT_EQ(akhara::shift_move_ranks("h2e2", 1), "h3e3");
  EXPECT_EQ(akhara::shift_move_ranks("a10a9", -1), "a9a8");
  EXPECT_EQ(akhara::shift_move_ranks("a0a1", 1), "a1a2");
  EXPECT_EQ(akhara::shift_move_ranks("e7e8q", -1), "e6e7q");
  EXPECT_EQ(akhara::shift_move_ranks("P@e4", -1), "P@e3");
  EXPECT_EQ(akhara::shift_move_ranks("0000", -1), "0000");
  EXPECT_EQ(akhara::shift_move_ranks("e2e4", 0), "e2e4");
}
