#include "Book.h"
#include "Cli.h"
#include "Rules.h"
#include "Json.h"
#include "Tournament.h"

#include <atomic>
#include <thread>
#include <fstream>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <optional>
#include <sstream>
#include <string>
#include <string_view>
#include <vector>

namespace {

// Prints the tournament as it runs: one line per game, live standings, moves on request.
// With several games at once, move lines start with their game's number.
class ConsoleObserver : public akhara::TournamentObserver {
 public:
  ConsoleObserver(const bool moves, const bool tag_moves) : moves_(moves), tag_moves_(tag_moves) {}

  void tournament_started(const std::vector<akhara::Pairing>& schedule) override { total_ = schedule.size(); }

  void game_started(const akhara::GameRecord& record) override {
    std::cout << "Game " << record.game_number << '/' << total_ << ": " << record.white << " - " << record.black << '\n';
  }

  void move_played(const akhara::GameRecord& record, const akhara::MoveEvent& move) override {
    if(!moves_) return;
    std::cout << "  ";
    if(tag_moves_) std::cout << '[' << record.game_number << "] ";
    std::cout << std::setw(4) << move.ply << ' ' << std::left << std::setw(9) << move.san << std::right;
    if(move.score) {
      if(move.score->mate) std::cout << (move.score->cp > 0 ? "  #+" : "  #-") << std::setw(3)
                                     << akhara::Score::mate_score - std::abs(move.score->cp);
      else std::cout << std::setw(7) << std::showpos << move.score->cp << std::noshowpos;
    } else std::cout << std::setw(7) << '-';
    std::cout << std::setw(7) << move.time_ms << " ms  clocks " << move.white_clock_ms << " / " << move.black_clock_ms
              << '\n';
  }

  void game_finished(const akhara::GameRecord& record) override {
    std::cout << "Game " << record.game_number << '/' << total_ << ": " << record.white << " - " << record.black << "  "
              << akhara::result_text(record.outcome) << " {" << akhara::termination_text(record.termination);
    if(!record.detail.empty()) std::cout << ": " << record.detail;
    std::cout << "}\n";
  }

  void standings_updated(const std::vector<akhara::Standing>& standings, const akhara::GameRecord&) override {
    std::cout << akhara::format_standings(standings) << '\n';
  }

  void sprt_updated(const akhara::SprtStatus& status) override {
    sprt_ = status;
    std::cout << sprt_text(status) << "\n\n";
  }

  void engine_warned(const akhara::EngineWarning& warning) override {
    std::cout << "Warning: " << (warning.engine.empty() ? warning.value : warning.engine);
    switch(warning.kind) {
      case akhara::EngineWarning::Kind::no_variant:
        std::cout << " does not list " << warning.game << " among the games it plays";
        break;
      case akhara::EngineWarning::Kind::other_variant:
        std::cout << " is set to play " << warning.value << ", not " << warning.game;
        break;
      case akhara::EngineWarning::Kind::no_chess960:
        std::cout << " has no UCI_Chess960, and " << warning.game << " castles as Chess960";
        break;
      case akhara::EngineWarning::Kind::repeated_failures:
        std::cout << " lost " << akhara::max_own_failures << " games running by its own failure, not by play";
        break;
      case akhara::EngineWarning::Kind::pgn_unwritten:
        std::cout << " cannot be written (is the disk full?); the games are kept and written as soon as it can";
        break;
      case akhara::EngineWarning::Kind::pgn_incomplete:
        std::cout << " is incomplete: the last games could not be written";
        break;
    }
    std::cout << "\n\n";
  }

  [[nodiscard]] const std::optional<akhara::SprtStatus>& sprt() const { return sprt_; }

  static std::string sprt_text(const akhara::SprtStatus& status) {
    std::ostringstream out;
    out << std::fixed << std::setprecision(2) << "SPRT: llr " << status.llr << " (" << std::setprecision(0)
        << 100 * status.llr / (status.llr < 0 ? -status.lower : status.upper) << "%), lbound " << std::setprecision(2)
        << status.lower << ", ubound " << status.upper;
    if(status.decision == akhara::SprtDecision::accept_h0) out << " - H0 was accepted";
    if(status.decision == akhara::SprtDecision::accept_h1) out << " - H1 was accepted";
    return out.str();
  }

 private:
  bool moves_, tag_moves_;
  size_t total_{ };
  std::optional<akhara::SprtStatus> sprt_;
};

}  // namespace

namespace {

// --probe: the engine's id and options, as JSON or text
int probe(const akhara::CliOptions& cli) {
  akhara::Engine engine(*cli.probe);
  engine.start();
  if(cli.json) {
    akhara::JsonObserver(std::cout).line(akhara::engine_json(engine));
  } else {
    std::cout << "id name " << engine.id_name() << "\nid author " << engine.id_author() << '\n';
    for(const auto& option : engine.options()) {
      std::cout << "option " << option.name << " (" << option.type << ")";
      if(!option.default_value.empty()) std::cout << " default " << option.default_value;
      if(option.min) std::cout << " min " << *option.min;
      if(option.max) std::cout << " max " << *option.max;
      for(const auto& var : option.vars) std::cout << " var " << var;
      std::cout << '\n';
    }
  }
  engine.stop();
  return 0;
}

}  // namespace

int main(int argc, char** argv) {
  akhara::CliOptions cli;
  const bool json = [&] {
    for(int i = 1; i < argc; ++i)
      if(std::string(argv[i]) == "--json") return true;
    return false;
  }();
  akhara::JsonObserver json_out(std::cout);
  const auto report = [&](const std::string& message) {
    if(json) json_out.error(message);
    std::cerr << "akhara: " << message << '\n';
  };

  try {
    cli = akhara::parse_cli(std::vector<std::string>(argv + 1, argv + argc));
    if(cli.help) {
      std::cout << akhara::cli_usage;
      return 0;
    }
    std::vector<std::string> file_variants;
    if(!cli.variant_file.empty()) file_variants = akhara::load_variant_file(cli.variant_file);
    if(cli.list_variants) {
      const auto all = akhara::fsf_variants();
      if(json) json_out.line(akhara::variants_json(all, file_variants));
      else
        for(const auto& name : all) std::cout << name << '\n';
      return 0;
    }
    // an unknown variant stops here, before any engine starts
    if(!cli.tournament.game.variant.empty()) (void)akhara::make_rules(cli.tournament.game.variant);
    if(!cli.openings_path.empty()) {
      constexpr std::string_view builtin = "builtin:";
      if(cli.openings_path.starts_with(builtin)) {
        std::stringstream in;
        for(const auto& fen : akhara::builtin_openings(cli.openings_path.substr(builtin.size()))) in << fen << '\n';
        cli.tournament.openings = akhara::read_openings(in, cli.openings_path, cli.tournament.game.variant);
      } else {
        std::ifstream in(cli.openings_path);
        if(!in) throw std::invalid_argument("cannot read " + cli.openings_path);
        cli.tournament.openings = akhara::read_openings(in, cli.openings_path, cli.tournament.game.variant);
      }
      if(cli.tournament.openings.empty()) throw std::invalid_argument(cli.openings_path + ": no positions");
    }
  } catch(const std::exception& e) {
    report(e.what());
    return 2;
  }

  akhara::kill_engines_on_signals();
  try {
    if(cli.probe) return probe(cli);
    if(cli.json) {
      // the UI stops a tournament with "stop", or by closing stdin (also when it dies),
      // and holds it with "pause" until "resume". The reader blocks in getline for good,
      // so it is detached; exit ends it.
      static std::atomic<bool> cancel{ false };
      static akhara::PauseGate pause;
      cli.tournament.cancel = &cancel;
      cli.tournament.pause = &pause;
      std::thread([] {
        std::string line;
        while(std::getline(std::cin, line)) {
          if(!line.empty() && line.back() == '\r') line.pop_back();
          if(line == "stop") break;
          if(line == "pause") pause.hold();
          else if(line == "resume") pause.release();
        }
        cancel = true;
        pause.wake();
      }).detach();
      json_out.line(akhara::game_json(akhara::make_rules(cli.tournament.game.variant)->describe()));
      if(cli.tournament.random_openings) json_out.line("{\"event\":\"seed\",\"seed\":" + std::to_string(cli.tournament.seed) + "}");
      const auto standings = akhara::run_tournament(cli.engines, cli.tournament, &json_out);
      json_out.tournament_finished(standings, cancel.load());
      // a normal exit would wait for the reader, which holds stdin in getline until the
      // UI closes it: leave at once (the output is flushed, the engines are stopped)
      std::cout.flush();
      std::_Exit(0);
    }
    if(cli.tournament.random_openings) std::cout << "Openings shuffled with --seed " << cli.tournament.seed << "\n";
    ConsoleObserver observer(cli.moves, cli.tournament.concurrency > 1);
    const auto standings = akhara::run_tournament(cli.engines, cli.tournament, &observer);
    std::cout << "Final standings\n" << akhara::format_standings(standings);
    if(observer.sprt()) std::cout << ConsoleObserver::sprt_text(*observer.sprt()) << '\n';
    return 0;
  } catch(const std::exception& e) {
    report(e.what());
    // with --json the stdin reader may hold stdin in getline: a normal exit would wait for
    // it until the UI closes stdin, and the UI waits for akhara to exit (an engine that
    // cannot start hung the live screen at "Running")
    if(cli.json) {
      std::cout.flush();
      std::cerr.flush();
      std::_Exit(1);
    }
    return 1;
  }
}
