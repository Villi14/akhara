// A scriptable UCI engine for Akhara's tests; it plays through the referee's move
// generator, so it never needs a search.
//
//   --script e2e4,g1f3,...  play these moves in turn, then fall back to --mode
//   --mode first|random     first legal move in generation order / seeded random (first)
//   --seed N                seed for random
//   --score CP              report "info depth 1 score cp CP" before every bestmove
//   --mate N                report "score mate N" instead
//   --illegal-at N          answer the Nth go of a game with an illegal move
//   --crash-at N            exit at the Nth go
//   --crash-once FILE       exit at the first go unless FILE exists (creating it first), so
//                           only the first process of a test crashes
//   --hang-at N             never answer the Nth go
//   --sleep MS              think MS milliseconds per move
//   --no-uciok              never answer "uci"
//   --log FILE              append every received command to FILE
//   --name NAME             "id name" (default FakeEngine)

#include "Board.h"
#include "MoveList.h"

#include <chrono>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <random>
#include <sstream>
#include <string>
#include <thread>
#include <vector>

using namespace maharajah;

int main(int argc, char** argv) {
  std::vector<std::string> script;
  std::string mode = "first", log_path, name = "FakeEngine", crash_once;
  unsigned seed = 1;
  int illegal_at = 0, crash_at = 0, hang_at = 0, sleep_ms = 0;
  bool report_score = false, report_mate = false, no_uciok = false;
  int score = 0;

  for(int i = 1; i < argc; ++i) {
    const std::string arg = argv[i];
    const auto next = [&] { return i + 1 < argc ? std::string(argv[++i]) : std::string(); };
    if(arg == "--script") {
      std::istringstream list(next());
      for(std::string move; std::getline(list, move, ',');) script.push_back(move);
    } else if(arg == "--mode") mode = next();
    else if(arg == "--seed") seed = static_cast<unsigned>(std::stoul(next()));
    else if(arg == "--score") { report_score = true; score = std::stoi(next()); }
    else if(arg == "--mate") { report_mate = true; score = std::stoi(next()); }
    else if(arg == "--illegal-at") illegal_at = std::stoi(next());
    else if(arg == "--crash-at") crash_at = std::stoi(next());
    else if(arg == "--crash-once") crash_once = next();
    else if(arg == "--hang-at") hang_at = std::stoi(next());
    else if(arg == "--sleep") sleep_ms = std::stoi(next());
    else if(arg == "--no-uciok") no_uciok = true;
    else if(arg == "--log") log_path = next();
    else if(arg == "--name") name = next();
    else { std::cerr << "fake engine: unknown argument " << arg << '\n'; return 2; }
  }

  std::ofstream log;
  if(!log_path.empty()) log.open(log_path, std::ios::app);
  std::mt19937 random(seed);
  Board board;
  size_t script_index = 0;
  int go_count = 0;

  std::string line;
  while(std::getline(std::cin, line)) {
    if(log) log << line << std::endl;
    std::istringstream in(line);
    std::string command;
    in >> command;
    if(command == "uci") {
      if(no_uciok) continue;
      std::cout << "id name " << name << "\nid author Akhara tests\noption name Hash type spin default 16 min 1 max 1024\n"
                << "option name Use NNUE type check default true\noption name Style type combo default Normal var Solid var Normal\n"
                << "option name EvalFile type string default my net.nnue\nuciok"
                << std::endl;
    } else if(command == "isready") std::cout << "readyok" << std::endl;
    else if(command == "ucinewgame") { script_index = 0; go_count = 0; }
    else if(command == "position") {
      std::string kind, word, fen;
      in >> kind;
      if(kind == "startpos") fen = "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1";
      while(in >> word && word != "moves") fen += (fen.empty() ? "" : " ") + word;
      if(!board.parse_fen(fen)) { std::cerr << "fake engine: bad fen " << fen << '\n'; return 3; }
      while(in >> word) {
        const int move = board.parse_move(word);
        if(!move || !board.make_move(move, TypeMove::all_moves)) { std::cerr << "fake engine: bad move " << word << '\n'; return 3; }
      }
    } else if(command == "go") {
      ++go_count;
      if(go_count == crash_at) return 1;
      if(!crash_once.empty() && !std::ifstream(crash_once)) {
        std::ofstream(crash_once) << "crashed\n";
        return 1;
      }
      if(go_count == hang_at) {
        while(true) std::this_thread::sleep_for(std::chrono::seconds(1));
      }
      if(sleep_ms) std::this_thread::sleep_for(std::chrono::milliseconds(sleep_ms));
      std::string answer;
      if(go_count == illegal_at) answer = "a1a1";
      else if(script_index < script.size()) answer = script[script_index++];
      else {
        MoveList list;
        board.generate_moves(list);
        std::vector<int> legal;
        for(const int move : list)
          if(board.make_move(move, TypeMove::all_moves)) { board.pop_state(); legal.push_back(move); }
        if(legal.empty()) answer = "0000";
        else if(mode == "random") answer = Board::move_to_string(legal[random() % legal.size()]);
        else answer = Board::move_to_string(legal.front());
      }
      if(report_score) std::cout << "info depth 1 score cp " << score << " nodes 1 pv " << answer << std::endl;
      if(report_mate) std::cout << "info depth 1 score mate " << score << " pv " << answer << std::endl;
      std::cout << "bestmove " << answer << std::endl;
    } else if(command == "quit") return 0;
  }
  return 0;
}
