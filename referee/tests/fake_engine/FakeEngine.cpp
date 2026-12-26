// A scriptable UCI or xboard engine for Akhara's tests; it plays through the referee's
// move generator, so it never needs a search. It speaks xboard once it reads "xboard".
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
//   --think-at N            think at the Nth go of the process until told to move ("stop",
//                           xboard "?")
//   --info-nodes N          report "info nodes N" at every go, before thinking (UCI)
//   --sleep MS              think MS milliseconds per move
//   --no-uciok              never answer "uci"
//   --uci-only              do not speak xboard: answer "xboard" and "protover" with
//                           "Unknown command" (as Stockfish does)
//   --log FILE              append every received command to FILE
//   --chess960              offer UCI_Chess960
//   --variants A,B          offer these games: UCI_Variant (default A) / feature variants
//   --latin1                write a byte that is not UTF-8 in "id author" and to stderr
//   --name NAME             "id name" / myname (default FakeEngine)
//   xboard only:
//   --san                   feature san=1: moves in and out in SAN
//   --no-usermove           feature usermove=0 (moves arrive bare)
//   --v1                    protocol version 1: no features, ping or setboard, bare moves
//   --no-force              ignore "force": answer every move (as MicroChess)
//   --no-promotion-letter   write promotions as e7e8
//   --resign-at N           answer the Nth go with "resign"
//   --claim-at N            answer the Nth go with "1/2-1/2 {Draw}"
//   --claim TEXT            the claim of --claim-at instead (e.g. "1-0 {Bare king}")
//   --announce TEXT         print TEXT after a move that leaves the opponent none (as TSCP)
//   --reply TEXT            write the first move as TEXT instead (e.g. O-O, e7e8Q)

#include "Board.h"
#include "Game.h"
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
  int illegal_at = 0, crash_at = 0, hang_at = 0, think_at = 0, sleep_ms = 0;
  bool report_score = false, report_mate = false, no_uciok = false, uci_only = false, latin1 = false, chess960 = false;
  bool san = false, usermove = true, v1 = false, no_force = false, promotion_letter = true;
  int resign_at = 0, claim_at = 0;
  std::string variants, reply, announce, claim = "1/2-1/2 {Draw}";
  int score = 0;
  std::string info_nodes;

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
    else if(arg == "--think-at") think_at = std::stoi(next());
    else if(arg == "--info-nodes") info_nodes = next();
    else if(arg == "--sleep") sleep_ms = std::stoi(next());
    else if(arg == "--no-uciok") no_uciok = true;
    else if(arg == "--uci-only") uci_only = true;
    else if(arg == "--chess960") chess960 = true;
    else if(arg == "--latin1") latin1 = true;
    else if(arg == "--variants") variants = next();
    else if(arg == "--log") log_path = next();
    else if(arg == "--name") name = next();
    else if(arg == "--san") san = true;
    else if(arg == "--no-usermove") usermove = false;
    else if(arg == "--v1") { v1 = true; usermove = false; }
    else if(arg == "--no-force") no_force = true;
    else if(arg == "--no-promotion-letter") promotion_letter = false;
    else if(arg == "--resign-at") resign_at = std::stoi(next());
    else if(arg == "--claim-at") claim_at = std::stoi(next());
    else if(arg == "--claim") claim = next();
    else if(arg == "--announce") announce = next();
    else if(arg == "--reply") reply = next();
    else { std::cerr << "fake engine: unknown argument " << arg << '\n'; return 2; }
  }

  std::ofstream log;
  if(!log_path.empty()) log.open(log_path, std::ios::app);
  std::mt19937 random(seed);
  Board board;
  size_t script_index = 0;
  int go_count = 0, process_go_count = 0;

  // the next move of a search: script, then --mode; empty after --crash-* (the caller
  // exits) is never returned, the process ends inside
  const auto choose = [&]() -> std::string {
    ++go_count;
    if(go_count == crash_at) std::exit(1);
    if(!crash_once.empty() && !std::ifstream(crash_once)) {
      std::ofstream(crash_once) << "crashed\n";
      std::exit(1);
    }
    if(go_count == hang_at) {
      while(true) std::this_thread::sleep_for(std::chrono::seconds(1));
    }
    if(++process_go_count == think_at) {
      for(std::string told; told != "stop" && told != "?";) {
        if(!std::getline(std::cin, told)) std::exit(0);
        if(log) log << told << std::endl;
      }
    }
    if(sleep_ms) std::this_thread::sleep_for(std::chrono::milliseconds(sleep_ms));
    if(go_count == illegal_at) return "a1a1";
    if(script_index < script.size()) return script[script_index++];
    MoveList list;
    board.generate_moves(list);
    std::vector<int> legal;
    for(const int move : list)
      if(board.make_move(move, TypeMove::all_moves)) { board.pop_state(); legal.push_back(move); }
    if(legal.empty()) return "0000";
    if(mode == "random") return Board::move_to_string(legal[random() % legal.size()]);
    return Board::move_to_string(legal.front());
  };

  // xboard state: force mode, and whether the engine has the move it is asked for
  bool xboard = false, force = false;
  const auto apply = [&](const std::string& text) {
    int move = board.parse_move(text);
    if(!move && san) {
      MoveList list;
      board.generate_moves(list);
      for(const int candidate : list) {
        if(!board.make_move(candidate, TypeMove::all_moves)) continue;
        board.pop_state();
        if(akhara::to_san(board, candidate) == text) move = candidate;
      }
    }
    if(!move || !board.make_move(move, TypeMove::all_moves)) return false;
    return true;
  };
  // xboard: think on the side to move and answer "move" (or resign)
  const auto play = [&] {
    if(go_count + 1 == resign_at) {
      ++go_count;
      std::cout << "resign" << std::endl;
      force = true;
      return;
    }
    if(go_count + 1 == claim_at) {
      ++go_count;
      std::cout << claim << std::endl;
      return;
    }
    const std::string answer = choose();
    if(report_score) std::cout << "1 " << score << " 0 1 " << answer << std::endl;
    if(report_mate) std::cout << "1 " << (score > 0 ? 100000 + score : -100000 + score) << " 0 1 " << answer << std::endl;
    std::string written = answer;
    const int move = board.parse_move(answer);
    if(san && move) written = akhara::to_san(board, move);
    if(!promotion_letter) written = written.substr(0, 4);
    if(!reply.empty()) {
      written = reply;
      reply.clear();
    }
    std::cout << "move " << written << std::endl;
    if(move) board.make_move(move, TypeMove::all_moves);
    if(!announce.empty() && !board.has_legal_move()) std::cout << announce << std::endl;
  };

  std::string line;
  while(std::getline(std::cin, line)) {
    if(log) log << line << std::endl;
    std::istringstream in(line);
    std::string command;
    in >> command;
    if(uci_only && (command == "xboard" || command == "protover")) std::cout << "Unknown command: '" << line << "'" << std::endl;
    else if(command == "xboard") xboard = true;
    else if(xboard) {
      if(command == "protover") {
        if(v1) continue;
        std::cout << "feature myname=\"" << name << "\" setboard=1 usermove=" << usermove << " san=" << san
                  << " ping=1 option=\"Hash -spin 16 1 1024\" option=\"Use NNUE -check 1\""
                  << " option=\"Style -combo Solid /// *Normal\" option=\"EvalFile -file my net.nnue\"" << std::endl;
        if(!variants.empty()) std::cout << "feature variants=\"" << variants << "\"" << std::endl;
        std::cout << "feature done=1" << std::endl;
      } else if(command == "ping" && !v1) {
        std::string n;
        in >> n;
        std::cout << "pong " << n << std::endl;
      } else if(command == "new") {
        board.parse_fen("rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1");
        script_index = 0;
        go_count = 0;
        force = false;
      } else if(command == "force") force = !no_force;
      else if(command == "setboard" && !v1) {
        std::string fen, word;
        while(in >> word) fen += (fen.empty() ? "" : " ") + word;
        if(!board.parse_fen(fen)) { std::cout << "tellusererror Illegal position" << std::endl; }
      } else if(command == "go") {
        force = false;
        play();
      } else if(command == "quit") return 0;
      else if(command == "usermove" || !usermove) {
        // without usermove=1 a move arrives bare; any other command is ignored
        std::string text = command;
        if(command == "usermove") in >> text;
        if(!apply(text)) {
          if(command == "usermove") std::cout << "Illegal move: " << text << std::endl;
          continue;
        }
        // not in force mode: the engine answers at once, as a real one does
        if(!force) play();
      }
    } else if(command == "uci") {
      if(no_uciok) continue;
      if(chess960) std::cout << "option name UCI_Chess960 type check default false" << std::endl;
      if(!variants.empty()) {
        std::istringstream list(variants);
        std::cout << "option name UCI_Variant type combo default " << variants.substr(0, variants.find(','));
        for(std::string game; std::getline(list, game, ',');) std::cout << " var " << game;
        std::cout << std::endl;
      }
      if(latin1) {
        std::cout << "id author J\xf6rg" << std::endl;
        std::cerr << "caf\xe9" << std::endl;
      }
      std::cout << "id name " << name << "\n" << (latin1 ? "" : "id author Akhara tests\n") << "option name Hash type spin default 16 min 1 max 1024\n"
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
      if(!info_nodes.empty()) std::cout << "info depth 30 nodes " << info_nodes << " time 1 pv e2e4" << std::endl;
      const std::string answer = choose();
      if(report_score) std::cout << "info depth 1 score cp " << score << " nodes 1 pv " << answer << std::endl;
      if(report_mate) std::cout << "info depth 1 score mate " << score << " pv " << answer << std::endl;
      std::cout << "bestmove " << answer << std::endl;
    } else if(command == "quit") return 0;
  }
  return 0;
}
