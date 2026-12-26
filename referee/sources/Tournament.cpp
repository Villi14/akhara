#include "Tournament.h"

#include "Rules.h"
#include "Constants.h"

#include <algorithm>
#include <filesystem>
#include <cctype>
#include <cmath>
#include <exception>
#include <fstream>
#include <iomanip>
#include <istream>
#include <memory>
#include <mutex>
#include <random>
#include <sstream>
#include <stdexcept>
#include <thread>

namespace akhara {

using namespace maharajah;

std::vector<std::string> read_openings(std::istream& in, const std::string& source_name, const std::string& variant) {
  std::vector<std::string> fens;
  const auto rules = make_rules(variant);
  std::string line;
  for(int number = 1; std::getline(in, line); ++number) {
    if(!line.empty() && line.back() == '\r') line.pop_back();
    const auto first = line.find_first_not_of(" \t");
    if(first == std::string::npos || line[first] == '#') continue;

    std::istringstream words(line);
    std::vector<std::string> fields;
    for(std::string word; words >> word;) fields.push_back(word);

    std::string fen = line.substr(first);
    while(!fen.empty() && (fen.back() == ' ' || fen.back() == '\t')) fen.pop_back();
    if(rules->set_fen(fen)) {
      // EPD: placement, side, castling, en passant, then opcodes
      if(fields.size() < 4) throw std::invalid_argument(source_name + ":" + std::to_string(number) + ": not a FEN or EPD line");
      fen = fields[0] + ' ' + fields[1] + ' ' + fields[2] + ' ' + fields[3] + " 0 1";
      if(const auto error = rules->set_fen(fen))
        throw std::invalid_argument(source_name + ":" + std::to_string(number) + ": " + *error);
    }
    fens.push_back(fen);
  }
  return fens;
}

std::vector<Pairing> make_schedule(const Format format, const int engine_count, const int rounds,
                                   const std::vector<std::string>& openings) {
  if(engine_count < 2) throw std::invalid_argument("a tournament needs at least two engines");
  if(rounds < 1) throw std::invalid_argument("a tournament needs at least one round");

  std::vector<std::pair<int, int>> encounters;
  if(format == Format::gauntlet) {
    for(int other = 1; other < engine_count; ++other) encounters.emplace_back(0, other);
  } else {
    for(int i = 0; i < engine_count; ++i)
      for(int j = i + 1; j < engine_count; ++j) encounters.emplace_back(i, j);
  }

  std::vector<Pairing> schedule;
  size_t opening = 0;
  for(int round = 1; round <= rounds; ++round) {
    for(const auto& [first, second] : encounters) {
      const std::string fen = openings.empty() ? std::string(Fen::start_position) : openings[opening++ % openings.size()];
      for(const bool swap : { false, true }) {
        Pairing pairing;
        pairing.game = static_cast<int>(schedule.size()) + 1;
        pairing.round = round;
        pairing.white = swap ? second : first;
        pairing.black = swap ? first : second;
        pairing.fen = fen;
        schedule.push_back(pairing);
      }
    }
  }
  return schedule;
}

EloEstimate estimate_elo(const Standing& standing) {
  EloEstimate estimate;
  const double n = standing.games();
  if(n == 0) return estimate;
  const auto elo_of = [](const double score) { return -400.0 * std::log10(1.0 / score - 1.0); };

  const double mu = standing.points() / n;
  const double variance = (standing.wins * std::pow(1.0 - mu, 2) + standing.draws * std::pow(0.5 - mu, 2) +
                           standing.losses * std::pow(0.0 - mu, 2)) / n;
  const double deviation = std::sqrt(variance / n);
  const double low = mu - 1.959964 * deviation, high = mu + 1.959964 * deviation;

  if(mu > 0 && mu < 1) estimate.elo = elo_of(mu);
  if(low > 0 && high < 1) estimate.margin = (elo_of(high) - elo_of(low)) / 2;
  if(standing.wins + standing.losses > 0)
    estimate.los = 0.5 * (1 + std::erf((standing.wins - standing.losses) / std::sqrt(2.0 * (standing.wins + standing.losses))));
  return estimate;
}

std::vector<std::string> shuffle_openings(std::vector<std::string> openings, const std::uint64_t seed) {
  std::mt19937_64 random(seed);
  for(size_t i = openings.size(); i > 1; --i) std::swap(openings[i - 1], openings[random() % i]);
  return openings;
}

SprtStatus sprt_status(const Sprt& sprt, const Standing& first) {
  if(!(sprt.elo0 < sprt.elo1)) throw std::invalid_argument("SPRT needs elo0 < elo1");
  for(const double p : { sprt.alpha, sprt.beta })
    if(!(p > 0 && p < 0.5)) throw std::invalid_argument("SPRT alpha and beta must lie between 0 and 0.5");

  SprtStatus status;
  status.lower = std::log(sprt.beta / (1 - sprt.alpha));
  status.upper = std::log((1 - sprt.beta) / sprt.alpha);
  if(first.games() == 0) return status;

  // Generalized SPRT: the log-likelihood ratio of the observed W/D/L frequencies under the
  // most likely distributions whose expected score is s0 and s1 (Van den Bergh; fishtest
  // computes it so). The normal approximation is not enough: after a few wins and nothing
  // else its variance is near zero and it decides at once. A tiny count in every cell
  // keeps each distribution's support full.
  const double outcome[3]{ 0, 0.5, 1 };
  double frequency[3]{ std::max<double>(first.losses, 1e-3), std::max<double>(first.draws, 1e-3),
                       std::max<double>(first.wins, 1e-3) };
  const double total = frequency[0] + frequency[1] + frequency[2];
  for(double& f : frequency) f /= total;
  // log of the most likely distribution with expected score s, at each outcome
  const auto log_mle = [&](const double s, double (&result)[3]) {
    // p_i = f_i / (1 + lambda (a_i - s)) with sum f_i (a_i - s) / (1 + lambda (a_i - s)) = 0;
    // the sum falls as lambda grows, which keeps 1 + lambda (a_i - s) > 0 in (-1/(1-s), 1/s)
    double low = -1 / (1 - s), high = 1 / s;
    for(int i = 0; i < 200; ++i) {
      const double lambda = (low + high) / 2;
      double sum = 0;
      for(int k = 0; k < 3; ++k) sum += frequency[k] * (outcome[k] - s) / (1 + lambda * (outcome[k] - s));
      (sum > 0 ? low : high) = lambda;
    }
    const double lambda = (low + high) / 2;
    for(int k = 0; k < 3; ++k) result[k] = std::log(frequency[k]) - std::log1p(lambda * (outcome[k] - s));
  };
  const auto expected = [](const double elo) { return 1 / (1 + std::pow(10.0, -elo / 400)); };
  double h0[3], h1[3];
  log_mle(expected(sprt.elo0), h0);
  log_mle(expected(sprt.elo1), h1);
  for(int k = 0; k < 3; ++k) status.llr += frequency[k] * (h1[k] - h0[k]);
  status.llr *= first.games();
  if(status.llr >= status.upper) status.decision = SprtDecision::accept_h1;
  else if(status.llr <= status.lower) status.decision = SprtDecision::accept_h0;
  return status;
}

std::vector<Standing> ranked(std::vector<Standing> standings) {
  std::ranges::stable_sort(standings, [](const Standing& a, const Standing& b) {
    if(a.games() == 0 || b.games() == 0) return a.games() > 0 && b.games() == 0;
    // a.points / a.games > b.points / b.games, without rounding
    const double left = a.points() * b.games(), right = b.points() * a.games();
    return left != right ? left > right : a.points() > b.points();
  });
  return standings;
}

std::string format_standings(std::vector<Standing> standings) {
  standings = ranked(std::move(standings));
  size_t width = 4;
  for(const auto& s : standings) width = std::max(width, s.name.size());

  std::ostringstream out;
  out << std::left << std::setw(5) << "Rank" << std::setw(static_cast<int>(width) + 2) << "Name" << std::right
      << std::setw(8) << "Elo" << std::setw(8) << "+/-" << std::setw(7) << "Games" << std::setw(8) << "Points"
      << std::setw(7) << "Score" << std::setw(6) << "W" << std::setw(6) << "D" << std::setw(6) << "L"
      << std::setw(7) << "Draw" << std::setw(6) << "LOS" << '\n';
  int rank = 0;
  for(const auto& s : standings) {
    const EloEstimate e = estimate_elo(s);
    const auto number = [](const std::optional<double>& value, const char* missing) {
      if(!value) return std::string(missing);
      std::ostringstream text;
      text << std::fixed << std::setprecision(0) << *value;
      return text.str() == "-0" ? std::string("0") : text.str();
    };
    const double score = s.games() ? 100.0 * s.points() / s.games() : 0;
    const double draws = s.games() ? 100.0 * s.draws / s.games() : 0;
    out << std::left << std::setw(5) << ++rank << std::setw(static_cast<int>(width) + 2) << s.name << std::right
        << std::setw(8) << number(e.elo, s.games() ? (s.points() > 0 ? "+inf" : "-inf") : "-")
        << std::setw(8) << number(e.margin, "-") << std::setw(7) << s.games() << std::setw(8) << std::fixed
        << std::setprecision(1) << s.points() << std::setw(6) << std::setprecision(1) << score << '%'
        << std::setw(6) << s.wins << std::setw(6) << s.draws << std::setw(6) << s.losses << std::setw(6)
        << std::setprecision(0) << draws << '%' << std::setw(5) << std::setprecision(0) << 100 * e.los << '%' << '\n';
  }
  return out.str();
}

namespace {

// The --pgnout file. What cannot be written (a full disk) is kept for the next try, and the
// file is cut back to its last whole game.
class PgnFile {
 public:
  explicit PgnFile(std::string path) : path_(std::move(path)), out_(path_, std::ios::app) {
    if(!out_) throw std::runtime_error("cannot write " + path_);
  }
  // Writes `text` after all that waits; false when it has to wait too.
  bool append(const std::string& text) {
    waiting_ += text;
    if(waiting_.empty()) return true;
    std::error_code no_size, ignored;
    const auto size = std::filesystem::file_size(path_, no_size);
    if(!out_.is_open()) out_.open(path_, std::ios::app);
    out_ << waiting_;
    out_.flush();
    if(out_) {
      waiting_.clear();
      return true;
    }
    out_.close();
    out_.clear();
    if(!no_size) std::filesystem::resize_file(path_, size, ignored);
    return false;
  }

 private:
  std::string path_, waiting_;
  std::ofstream out_;
};

// Forwards a game's events to the tournament observer, one call at a time.
class SerializedObserver : public GameObserver {
 public:
  SerializedObserver(GameObserver* target, std::mutex& mutex) : target_(target), mutex_(mutex) {}
  void game_started(const GameRecord& record) override {
    std::lock_guard lock(mutex_);
    target_->game_started(record);
  }
  void move_played(const GameRecord& record, const MoveEvent& move) override {
    std::lock_guard lock(mutex_);
    target_->move_played(record, move);
  }
  void game_finished(const GameRecord& record) override {
    std::lock_guard lock(mutex_);
    target_->game_finished(record);
  }
  void game_cancelled(const GameRecord& record) override {
    std::lock_guard lock(mutex_);
    target_->game_cancelled(record);
  }
  void game_paused(const GameRecord& record) override {
    std::lock_guard lock(mutex_);
    target_->game_paused(record);
  }
  void game_resumed(const GameRecord& record) override {
    std::lock_guard lock(mutex_);
    target_->game_resumed(record);
  }

 private:
  GameObserver* target_;
  std::mutex& mutex_;
};

using EnginePool = std::vector<std::unique_ptr<Engine>>;

}  // namespace

void check_same_protocol(const std::vector<EngineConfig>& engines) {
  for(const auto& engine : engines)
    if(engine.protocol != engines.front().protocol)
      throw std::invalid_argument("every engine must speak the same protocol: " + engines.front().name + " is " +
                                  protocol_name(engines.front().protocol) + ", " + engine.name + " is " +
                                  protocol_name(engine.protocol));
}

void check_node_limits(const std::vector<EngineConfig>& engines, const TimeControl& tc) {
  for(const auto& engine : engines)
    if(engine.protocol == Protocol::xboard && engine.tc.value_or(tc).nodes > 0)
      throw std::invalid_argument(engine.name + ": a limit of nodes needs a UCI engine, xboard has none");
}

std::optional<EngineWarning> check_game(const Engine& engine, const std::string& variant) {
  const auto& config = engine.config();
  EngineWarning warning{ .engine = config.name, .game = variant.empty() ? "chess" : variant };
  const auto named = [](const std::string& name) {
    return [&name](const auto& option) {
      return std::ranges::equal(option, name, [](const unsigned char a, const unsigned char b) { return std::tolower(a) == std::tolower(b); });
    };
  };
  const auto setting = [&](const std::string& name) -> std::optional<std::string> {
    const auto it = std::ranges::find_if(config.options, named(name), &std::pair<std::string, std::string>::first);
    return it == config.options.end() ? std::nullopt : std::optional(it->second);
  };
  const bool own_variants = !setting("VariantPath").value_or("").empty();

  if(config.protocol == Protocol::xboard) {
    if(engine.variants().empty() || own_variants) return std::nullopt;
    // xboard's name for orthodox chess is "normal", the game of an engine told no other
    const auto canonical = [](const std::string& name) { return name.empty() || name == "normal" ? std::string("chess") : name; };
    const std::string told = canonical(config.variant);
    if(std::ranges::find(engine.variants(), told, canonical) == engine.variants().end()) {
      warning.kind = EngineWarning::Kind::no_variant;
      warning.game = told;
      return warning;
    }
    if(told == warning.game) return std::nullopt;
    warning.kind = EngineWarning::Kind::other_variant;
    warning.value = told;
    return warning;
  }

  const auto& options = engine.options();
  const auto variants = std::ranges::find_if(options, named("UCI_Variant"), &EngineOption::name);
  if(variants != options.end() && !variants->vars.empty() && !own_variants) {
    const std::string value = setting("UCI_Variant").value_or(variants->default_value);
    if(std::ranges::find(variants->vars, warning.game) == variants->vars.end()) {
      warning.kind = EngineWarning::Kind::no_variant;
      return warning;
    }
    if(value != warning.game) {
      warning.kind = EngineWarning::Kind::other_variant;
      warning.value = value;
      return warning;
    }
  }
  if(make_rules(variant)->chess960() && std::ranges::none_of(options, is_chess960_option, &EngineOption::name)) {
    warning.kind = EngineWarning::Kind::no_chess960;
    return warning;
  }
  return std::nullopt;
}

bool own_failure(const Termination termination) {
  return termination == Termination::illegal_move || termination == Termination::engine_failure ||
         termination == Termination::false_claim;
}

std::vector<Standing> run_tournament(const std::vector<EngineConfig>& engines, const TournamentConfig& config,
                                     TournamentObserver* observer) {
  if(config.concurrency < 1) throw std::invalid_argument("concurrency must be at least 1");
  check_same_protocol(engines);
  check_node_limits(engines, config.game.tc);
  if(config.sprt) {
    if(engines.size() != 2) throw std::invalid_argument("SPRT needs exactly two engines");
    sprt_status(*config.sprt, Standing{ });  // validates the bounds
  }
  // no openings: the variant's start position (Akhara's: the orthodox one, make_schedule's default)
  auto openings = config.random_openings ? shuffle_openings(config.openings, config.seed) : config.openings;
  {
    const auto rules = make_rules(config.game.variant);
    if(openings.empty() && !config.game.variant.empty()) openings.push_back(rules->start_fen());
    for(const auto& fen : openings)
      if(const auto error = rules->set_fen(fen)) throw std::invalid_argument(*error + ": " + fen);
  }
  const auto schedule = make_schedule(config.format, static_cast<int>(engines.size()), config.rounds, openings);

  // an engine that cannot start at all would lose every game: stop before the first one.
  // The first worker keeps these processes unless the engine restarts every game.
  EnginePool first_pool;
  std::vector<EngineWarning> warnings;
  for(const auto& engine_config : engines) {
    auto engine = std::make_unique<Engine>(engine_config);
    engine->set_rules(config.game.variant);
    engine->set_cancel(config.cancel);
    try {
      engine->start();
    } catch(const EngineError& e) {
      throw std::runtime_error(e.what());
    } catch(const EngineCancelled&) {
      break;  // no game starts below
    }
    if(auto warning = check_game(*engine, config.game.variant)) warnings.push_back(std::move(*warning));
    if(engine_config.restart) engine.reset();
    first_pool.push_back(std::move(engine));
  }

  std::optional<PgnFile> pgn;
  if(!config.pgn_path.empty()) pgn.emplace(config.pgn_path);
  bool pgn_failing = false;

  std::vector<Standing> standings;
  for(const auto& engine : engines) standings.push_back({ engine.name });
  if(observer) observer->tournament_started(schedule);

  // held before the observer hears of it: its answer (release) must not come first
  const auto warn = [&](EngineWarning warning, const bool games_left) {
    warning.held = config.hold_on_trouble && config.pause && games_left;
    if(warning.held) config.pause->hold();
    if(observer) observer->engine_warned(warning);
  };
  for(const auto& warning : warnings) warn(warning, true);

  std::mutex mutex;  // everything below, and every observer call
  size_t next = 0;
  bool stop = false;
  // each engine's games lost in a row by its own failure; -1 once the user was told
  std::vector<int> failures(engines.size());
  std::exception_ptr error;
  SerializedObserver game_observer(observer, mutex);

  const auto work = [&](EnginePool pool) {
    pool.resize(engines.size());
    try {
      while(true) {
        Pairing pairing;
        if(config.pause) config.pause->wait(config.cancel);
        {
          std::lock_guard lock(mutex);
          if(stop || next >= schedule.size() || (config.cancel && config.cancel->load())) return;
          pairing = schedule[next++];
          if(observer) observer->pairing_started(pairing);
        }
        for(const int index : { pairing.white, pairing.black })
          if(!pool[index]) pool[index] = std::make_unique<Engine>(engines[index]);

        GameConfig game = config.game;
        game.start_fen = pairing.fen;
        game.round = std::to_string(pairing.round);
        game.game_number = pairing.game;
        game.cancel = config.cancel;
        game.pause = config.pause;
        GameRecord record;
        try {
          record = play_game(*pool[pairing.white], *pool[pairing.black], game, observer ? &game_observer : nullptr);
        } catch(const GameCancelled&) {
          return;
        }
        for(const int index : { pairing.white, pairing.black })
          if(engines[index].restart) pool[index].reset();

        std::lock_guard lock(mutex);
        Standing& white = standings[pairing.white];
        Standing& black = standings[pairing.black];
        switch(record.outcome) {
          case Outcome::white_wins: ++white.wins; ++black.losses; break;
          case Outcome::black_wins: ++black.wins; ++white.losses; break;
          case Outcome::draw: ++white.draws; ++black.draws; break;
        }
        bool pgn_failed = false;
        if(pgn) {
          const bool written = pgn->append(to_pgn(record));
          pgn_failed = !written && !pgn_failing;
          pgn_failing = !written;
        }
        if(observer) observer->standings_updated(standings, record);
        if(config.sprt && !stop) {
          const SprtStatus status = sprt_status(*config.sprt, standings[0]);
          if(status.decision != SprtDecision::none) stop = true;
          if(observer) observer->sprt_updated(status);
        }
        const bool games_left = !stop && next < schedule.size() && !(config.cancel && config.cancel->load());
        if(pgn_failed) warn({ .kind = EngineWarning::Kind::pgn_unwritten, .value = config.pgn_path }, games_left);
        for(const auto& [index, lost] : { std::pair{ pairing.white, record.outcome == Outcome::black_wins },
                                          std::pair{ pairing.black, record.outcome == Outcome::white_wins } }) {
          if(failures[index] < 0) continue;
          failures[index] = lost && own_failure(record.termination) ? failures[index] + 1 : 0;
          if(failures[index] < max_own_failures) continue;
          failures[index] = -1;
          warn({ .kind = EngineWarning::Kind::repeated_failures, .engine = engines[index].name }, games_left);
        }
      }
    } catch(...) {
      std::lock_guard lock(mutex);
      if(!error) error = std::current_exception();
      stop = true;
    }
  };

  const int threads = std::min<int>(config.concurrency, static_cast<int>(schedule.size()));
  std::vector<std::thread> workers;
  for(int i = 1; i < threads; ++i) workers.emplace_back(work, EnginePool{ });
  work(std::move(first_pool));
  for(auto& worker : workers) worker.join();
  // the last chance for games a full disk kept out
  if(pgn && !pgn->append("")) warn({ .kind = EngineWarning::Kind::pgn_incomplete, .value = config.pgn_path }, false);
  if(error) std::rethrow_exception(error);
  return standings;
}

}  // namespace akhara
