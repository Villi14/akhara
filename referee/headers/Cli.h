#pragma once

#include "Tournament.h"

#include <optional>
#include <string>
#include <vector>

namespace akhara {

struct CliOptions {
  std::vector<EngineConfig> engines;
  TournamentConfig tournament;
  std::string openings_path;
  // --variant-file: a variants.ini the caller loads (load_variant_file) before the game
  // starts; --variant itself is tournament.game.variant
  std::string variant_file;
  // --seed given (otherwise a random one, which the CLI prints when it matters)
  bool seed_given{ };
  // print every move
  bool moves{ };
  // events as JSON lines on stdout (the UI's protocol); stdin "stop" or end of file cancels
  bool json{ };
  // --probe: start this engine, print its id and options, quit (no tournament)
  std::optional<EngineConfig> probe;
  // --variants: list the Fairy-Stockfish variants (with --variant-file's), quit
  bool list_variants{ };
  bool help{ };
};

// Parses akhara's arguments (argv without the program name); throws std::invalid_argument
// with a message for the user. The openings file is read by the caller.
CliOptions parse_cli(const std::vector<std::string>& args);

extern const char* const cli_usage;

}  // namespace akhara
