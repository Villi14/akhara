#include "Cli.h"

#include <algorithm>
#include <cmath>
#include <map>
#include <random>
#include <stdexcept>

namespace akhara {

const char* const cli_usage = R"(usage: akhara --engine name=NAME cmd=COMMAND [dir=DIR] [option.NAME=VALUE ...]
              --engine ... [--engine ...] [options]

Runs UCI and xboard engines against each other; Akhara referees every move: by the
17-piece base rules, or with --variant by Fairy-Stockfish's rules of that variant.

Engines (at least two):
  --engine FIELDS     name=  display name (unique)
                      cmd=   executable and arguments, quoted as one shell word
                             ("cmd=./fsf --flag"); run without a shell, in dir=
                      dir=   working directory (a relative cmd is resolved there)
                      proto=uci|xboard  the engine's protocol (default uci);
                             xboard = CECP version 2 or 1, moves e2e4/e7e8q;
                             every engine of a tournament the same
                      option.NAME=VALUE  engine option, sent in the order given
                             (xboard: "option NAME=VALUE")
                      variant=NAME  xboard: "variant NAME" every game
                             (UCI engines: option.UCI_Variant=NAME)
                      ranks=0|1  number of the first rank in the engine's
                             moves (default 1; 0: Pikafish, UCCI engines)
                      tc=S[+I]|nodes=N  own time control or nodes per move
                             (default: --tc)
                      restart=on|off  new process for every game (default off:
                             the process is kept, and replaced after a failure)
                      debug  echo this engine's protocol traffic to stderr
  --each FIELDS       dir=, proto=, variant=, ranks=, option.*, tc=, restart= or debug
                      for every engine; an engine's own fields win

Game:
  --variant NAME      the game, judged by Fairy-Stockfish's rules: a built-in variant
                      (capablanca, shogi, xiangqi, ...) or one of --variant-file;
                      start position its own. The engines are not told: give them
                      option.UCI_Variant=NAME (UCI) or variant=NAME (xboard).
                      UCI_Chess960 is set by akhara: on in fischerandom and other
                      games that castle so, off in the rest
  --variant-file FILE variants.ini whose variants --variant may name

Tournament:
  --tournament round-robin|gauntlet   gauntlet = first engine against each other one
                                      (default round-robin)
  --rounds N          rounds; each encounter plays one opening twice, colours
                      swapped (default 1)
  --openings FILE [order=sequential|random]
                      start positions, one FEN or EPD per line, taken in file
                      order or shuffled once (with --seed); FILE may be one of
                      Akhara's own: builtin:chess, builtin:base17 (armies of
                      the 17 pieces), builtin:chess960 (--variant fischerandom)
  --seed N            seed for order=random (default: random, printed)
  --fen FEN           a single start position (default: the orthodox start, or the
                      variant's)
  --tc S[+I]          base seconds + increment seconds per engine (default 10+0.1)
  --tc nodes=N        no clock: N nodes for every move ("go nodes N", UCI engines
                      only), so results do not depend on how busy the machine is
  --timemargin MS     time an engine may overstep its clock (default 0)
  --concurrency N     games played at the same time (default 1)
  --sprt elo0=E0 elo1=E1 [alpha=A] [beta=B]
                      two engines only: stop when the test decides whether the
                      first is E0 or E1 Elo stronger (alpha, beta default 0.05);
                      --rounds is then the upper bound

Adjudication (all off by default):
  --draw movenumber=N movecount=M score=CP   draw when both report |score| <= CP
                                             for M moves each, from move N on
  --resign movecount=M score=CP              a side reporting <= -CP for M of its
                                             moves loses
  --maxmoves N                               draw after N full moves

Output:
  --json              events as JSON lines on stdout (the UI's protocol, see
                      docs/PROTOCOL.md); a "stop" line on stdin, or stdin
                      closing, cancels the tournament; "pause" holds the
                      games before their next move until "resume"
  --hold-on-trouble   with --json: pause at every "warning" event (an engine that
                      does not play this game, or lost two games running by an
                      illegal move, a crash or a false claim) until "resume"
  --pgnout FILE       append every game as PGN (SAN movetext)
  --event NAME        PGN Event tag (default Akhara)
  --moves             print every move with score and clocks
  -h, --help          this text

  akhara --probe cmd=COMMAND [dir=DIR] [proto=uci|xboard] [option.NAME=VALUE ...] [--json]
                      start one engine, print its id and options, quit
  akhara --variants [--variant-file FILE] [--json]
                      list the variants --variant takes (the file's ones too), quit
)";

namespace {

std::map<std::string, std::string> parse_fields(const std::string& option, const std::vector<std::string>& words) {
  std::map<std::string, std::string> fields;
  for(const auto& word : words) {
    const auto eq = word.find('=');
    if(eq == std::string::npos || eq == 0) throw std::invalid_argument(option + ": expected KEY=VALUE, got '" + word + "'");
    fields[word.substr(0, eq)] = word.substr(eq + 1);
  }
  return fields;
}

int parse_int(const std::string& option, const std::string& text, const int minimum) {
  size_t used = 0;
  int value{ };
  try {
    value = std::stoi(text, &used);
  } catch(const std::exception&) {
    used = 0;
  }
  if(used == 0 || used != text.size() || value < minimum)
    throw std::invalid_argument(option + ": expected an integer >= " + std::to_string(minimum) + ", got '" + text + "'");
  return value;
}

double parse_double(const std::string& option, const std::string& text) {
  size_t used = 0;
  double value{ };
  try {
    value = std::stod(text, &used);
  } catch(const std::exception&) {
    used = 0;
  }
  if(used == 0 || used != text.size() || !std::isfinite(value))
    throw std::invalid_argument(option + ": expected a number, got '" + text + "'");
  return value;
}

// engine fields that --engine and --each share; false if `word` is none of them
bool apply_engine_field(EngineConfig& engine, const std::string& word, const std::string& option) {
  if(word == "debug") {
    engine.debug = true;
    return true;
  }
  const auto eq = word.find('=');
  if(eq == std::string::npos) throw std::invalid_argument(option + ": expected KEY=VALUE, got '" + word + "'");
  const std::string key = word.substr(0, eq), value = word.substr(eq + 1);
  if(key == "dir") engine.directory = value;
  else if(key == "proto") {
    if(value != "uci" && value != "xboard") throw std::invalid_argument(option + ": proto= takes uci or xboard, got '" + value + "'");
    engine.protocol = value == "xboard" ? Protocol::xboard : Protocol::uci;
  }
  else if(key == "variant") engine.variant = value;
  else if(key == "ranks") {
    if(value != "0" && value != "1") throw std::invalid_argument(option + ": ranks= takes 0 or 1, got '" + value + "'");
    engine.first_rank = value == "0" ? 0 : 1;
  }
  else if(key == "tc") engine.tc = parse_tc(value);
  else if(key == "restart") {
    if(value != "on" && value != "off") throw std::invalid_argument(option + ": restart= takes on or off, got '" + value + "'");
    engine.restart = value == "on";
  }
  else if(key.rfind("option.", 0) == 0 && key.size() > 7) {
    const std::string name = key.substr(7);
    auto existing = std::find_if(engine.options.begin(), engine.options.end(), [&](const auto& o) { return o.first == name; });
    if(existing != engine.options.end()) existing->second = value;
    else engine.options.emplace_back(name, value);
  } else return false;
  return true;
}

}  // namespace

CliOptions parse_cli(const std::vector<std::string>& args) {
  CliOptions cli;
  cli.tournament.game.tc = parse_tc("10+0.1");
  std::vector<std::string> each;
  std::vector<std::vector<std::string>> engine_fields;
  bool have_fen = false;
  // a field of --engine: the shared ones, name= and cmd=
  const auto apply_own_field = [](EngineConfig& engine, const std::string& word) {
    if(apply_engine_field(engine, word, "--engine")) return;
    const auto eq = word.find('=');
    const std::string key = word.substr(0, eq), val = word.substr(eq + 1);
    if(key == "name") engine.name = val;
    else if(key == "cmd") engine.command = val;
    else throw std::invalid_argument("--engine: unknown field '" + key + "'");
  };

  for(size_t i = 0; i < args.size(); ++i) {
    const std::string& option = args[i];
    // the words up to the next --option
    const auto words = [&] {
      std::vector<std::string> list;
      while(i + 1 < args.size() && args[i + 1].rfind("--", 0) != 0) list.push_back(args[++i]);
      if(list.empty()) throw std::invalid_argument(option + ": missing value");
      return list;
    };
    const auto value = [&] {
      if(i + 1 >= args.size()) throw std::invalid_argument(option + ": missing value");
      return args[++i];
    };

    if(option == "-h" || option == "--help") cli.help = true;
    else if(option == "--engine") {
      // checked now, applied after --each
      auto fields = words();
      EngineConfig engine;
      for(const auto& word : fields) apply_own_field(engine, word);
      if(engine.name.empty() || engine.command.empty()) throw std::invalid_argument("--engine needs name= and cmd=");
      for(const auto& other : engine_fields) {
        EngineConfig seen;
        for(const auto& word : other) apply_own_field(seen, word);
        if(seen.name == engine.name) throw std::invalid_argument("--engine: name '" + engine.name + "' used twice");
      }
      engine_fields.push_back(std::move(fields));
    } else if(option == "--each") {
      for(const auto& word : words()) each.push_back(word);
    } else if(option == "--tournament") {
      const auto format = value();
      if(format == "round-robin") cli.tournament.format = Format::round_robin;
      else if(format == "gauntlet") cli.tournament.format = Format::gauntlet;
      else throw std::invalid_argument("--tournament: expected round-robin or gauntlet, got '" + format + "'");
    } else if(option == "--rounds") cli.tournament.rounds = parse_int(option, value(), 1);
    else if(option == "--openings") {
      const auto list = words();
      cli.openings_path = list[0];
      const auto fields = parse_fields(option, std::vector<std::string>(list.begin() + 1, list.end()));
      for(const auto& [key, val] : fields) {
        if(key != "order") throw std::invalid_argument("--openings: unknown field '" + key + "'");
        if(val != "sequential" && val != "random")
          throw std::invalid_argument("--openings: order= takes sequential or random, got '" + val + "'");
        cli.tournament.random_openings = val == "random";
      }
    } else if(option == "--seed") {
      const auto text = value();
      size_t used = 0;
      try {
        if(!text.empty() && text[0] != '-') cli.tournament.seed = std::stoull(text, &used);
      } catch(const std::exception&) {
        used = 0;
      }
      if(used == 0 || used != text.size()) throw std::invalid_argument("--seed: expected an unsigned integer, got '" + text + "'");
      cli.seed_given = true;
    } else if(option == "--concurrency") cli.tournament.concurrency = parse_int(option, value(), 1);
    else if(option == "--sprt") {
      Sprt sprt;
      const auto fields = parse_fields(option, words());
      for(const auto& [key, val] : fields) {
        if(key == "elo0") sprt.elo0 = parse_double("--sprt elo0", val);
        else if(key == "elo1") sprt.elo1 = parse_double("--sprt elo1", val);
        else if(key == "alpha") sprt.alpha = parse_double("--sprt alpha", val);
        else if(key == "beta") sprt.beta = parse_double("--sprt beta", val);
        else throw std::invalid_argument("--sprt: unknown field '" + key + "'");
      }
      if(!fields.contains("elo0") || !fields.contains("elo1")) throw std::invalid_argument("--sprt needs elo0= and elo1=");
      try {
        sprt_status(sprt, Standing{ });
      } catch(const std::invalid_argument& e) {
        throw std::invalid_argument(std::string("--sprt: ") + e.what());
      }
      cli.tournament.sprt = sprt;
    }
    else if(option == "--variant") cli.tournament.game.variant = value();
    else if(option == "--variant-file") cli.variant_file = value();
    else if(option == "--fen") {
      cli.tournament.game.start_fen = value();
      have_fen = true;
    } else if(option == "--tc") cli.tournament.game.tc = parse_tc(value());
    else if(option == "--timemargin") cli.tournament.game.time_margin_ms = parse_int(option, value(), 0);
    else if(option == "--draw") {
      auto fields = parse_fields(option, words());
      auto& adj = cli.tournament.game.adjudication;
      for(const auto& [key, val] : fields) {
        if(key == "movenumber") adj.draw_move_number = parse_int("--draw movenumber", val, 0);
        else if(key == "movecount") adj.draw_move_count = parse_int("--draw movecount", val, 1);
        else if(key == "score") adj.draw_score = parse_int("--draw score", val, 0);
        else throw std::invalid_argument("--draw: unknown field '" + key + "'");
      }
      if(!fields.contains("movecount")) throw std::invalid_argument("--draw needs movecount=");
    } else if(option == "--resign") {
      auto fields = parse_fields(option, words());
      auto& adj = cli.tournament.game.adjudication;
      for(const auto& [key, val] : fields) {
        if(key == "movecount") adj.resign_move_count = parse_int("--resign movecount", val, 1);
        else if(key == "score") adj.resign_score = parse_int("--resign score", val, 0);
        else throw std::invalid_argument("--resign: unknown field '" + key + "'");
      }
      if(!fields.contains("movecount") || !fields.contains("score"))
        throw std::invalid_argument("--resign needs movecount= and score=");
    } else if(option == "--maxmoves") cli.tournament.game.adjudication.max_moves = parse_int(option, value(), 1);
    else if(option == "--pgnout") cli.tournament.pgn_path = value();
    else if(option == "--event") cli.tournament.game.event = value();
    else if(option == "--moves") cli.moves = true;
    else if(option == "--json") cli.json = true;
    else if(option == "--hold-on-trouble") cli.tournament.hold_on_trouble = true;
    else if(option == "--variants") cli.list_variants = true;
    else if(option == "--probe") {
      EngineConfig engine;
      engine.name = "engine";
      for(const auto& word : words()) apply_own_field(engine, word);
      if(engine.command.empty()) throw std::invalid_argument("--probe needs cmd=");
      cli.probe = std::move(engine);
    }
    else throw std::invalid_argument("unknown option '" + option + "' (see --help)");
  }

  if(cli.help || cli.list_variants) return cli;
  if(cli.probe) {
    if(!engine_fields.empty()) throw std::invalid_argument("--probe and --engine exclude each other");
    return cli;
  }
  // --each first, so an engine's own fields win (an own option.X keeps --each's position)
  for(const auto& fields : engine_fields) {
    EngineConfig engine;
    for(const auto& word : each)
      if(!apply_engine_field(engine, word, "--each"))
        throw std::invalid_argument("--each: only dir=, proto=, variant=, ranks=, option.*, tc=, restart= and debug");
    for(const auto& word : fields) apply_own_field(engine, word);
    cli.engines.push_back(std::move(engine));
  }
  if(cli.engines.size() < 2) throw std::invalid_argument("at least two --engine are needed (see --help)");
  check_same_protocol(cli.engines);
  check_node_limits(cli.engines, cli.tournament.game.tc);
  if(cli.tournament.sprt && cli.engines.size() != 2) throw std::invalid_argument("--sprt needs exactly two engines");
  if(cli.tournament.random_openings && !cli.seed_given) {
    // 53 bits: a JSON number that every reader keeps exactly, so the seed shown repeats the order
    cli.tournament.seed = (std::random_device{ }() * 0x100000000ull + std::random_device{ }()) >> 11;
  }
  if(cli.tournament.hold_on_trouble && !cli.json) throw std::invalid_argument("--hold-on-trouble needs --json");
  if(have_fen && !cli.openings_path.empty()) throw std::invalid_argument("--fen and --openings exclude each other");
  if(have_fen) cli.tournament.openings = { cli.tournament.game.start_fen };
  if(!cli.variant_file.empty() && cli.tournament.game.variant.empty())
    throw std::invalid_argument("--variant-file needs --variant");
  return cli;
}

}  // namespace akhara
