<p align="center">
  <img src="ui/assets/icon/icon.png" alt="Akhara" width="128" height="128">
</p>

# Akhara

Engine-vs-engine arena for the 17-piece base: every piece made of the three ways to move
orthogonally (none, one step W, slide R), three diagonally (none, F, B) and the knight's
jump N or not (3 × 3 × 2 − 1 = 17). Akhara runs matches and tournaments between engines;
it does not play itself. Status: the referee, the tournament core with its CLI, and the
desktop app with the CLI built in work on macOS, Windows and Linux (where each was checked:
[docs/FULL_TEST.md](docs/FULL_TEST.md#full-runs)). Plan and decisions: [docs/PLAN.md](docs/PLAN.md).

<p align="center">
  <img src="docs/images/live.png" alt="Live games: the board, clocks, evaluation graph and standings" width="49%">
  <img src="docs/images/menu.png" alt="The main menu" width="49%">
  <br>
  <sub>Live games: Maharajah against Fairy-Stockfish, here set to Skill Level 10 of 20. The main menu.</sub>
</p>

Parts (one repo): `referee/` (rules); a match/tournament runner with a command-line
interface in C++ next to the referee; `ui/`, a desktop UI in
Flutter/Dart that runs the `akhara` binary and reads its JSON event stream
([docs/PROTOCOL.md](docs/PROTOCOL.md)). Dart is only the UI.

## Getting the code

The referee builds Fairy-Stockfish from a git submodule
(`referee/third_party/fairy-stockfish`); without it CMake stops with
"Fairy-Stockfish is missing". Clone with it:

```sh
git clone --recurse-submodules https://github.com/Villi14/akhara.git
```

or, in a clone made without it (and after a pull that moves the submodule):

```sh
git submodule update --init
```

Then rebuild the referee (`cd referee && cmake -S . -B build && cmake --build build`): the
UI and its tests use `referee/build/akhara`, and an old one lacks newer options.

## Supported systems

The app (with the `akhara` CLI inside) runs on:

| System | Minimum |
| --- | --- |
| macOS | 12 Monterey, Apple silicon and Intel |
| Windows | 10, 64-bit (x64); the zip carries the Visual C++ runtime, `akhara.exe` has it linked in |
| Linux | x86_64 and arm64, glibc 2.39: Ubuntu 24.04+, Debian 13, Fedora 40+ (AppImage built on Ubuntu 24.04) |

The apps are on the [releases page](https://github.com/Villi14/akhara/releases) (a tag
`v<version>` builds and publishes them: `.github/workflows/release.yml`); CI also keeps
them as artifacts of every run on `main`. The current one is `v1.0.0`.

A problem: write to chess.maharajah@gmail.com what you did, what happened and what you
expected, with the PGN of the game if it happened in one. About → "Write a letter" opens
your mail app on such a letter; "Write with PGN" puts the last tournament's games in it.

Older Linux distributions are not supported (as in the Maharajah app). No web version: a
browser cannot start engine processes.

## Full test: every engine, every integration test

One script takes a machine from a fresh clone to all of the app's integration tests, played
in the app window: it downloads the engines the tests play, builds akhara, runs the
referee's tests, then every test in `ui/integration_test/`, all the lab's suites included.

```sh
git clone --recurse-submodules https://github.com/Villi14/akhara.git
cd akhara
bash tools/full_test.sh
```

- **What it needs:** git, curl, CMake, a C++23 compiler and Flutter with its desktop
  setup; on Linux a desktop session (or `xvfb-run`), on Windows Git Bash started from the
  Visual Studio x64 prompt. The list per system:
  [docs/FULL_TEST.md, "What the machine needs"](docs/FULL_TEST.md#what-the-machine-needs).
- **The engines:** Maharajah, Akhara's Fairy-Stockfish, Stockfish, Pikafish, Fairy-Max and
  Sjaak II, as release binaries for the system (Linux x64 and arm64, macOS Apple silicon
  and Intel, Windows x64), and MicroChess, always built from source. They go into
  `../akhara-deps`, outside the repository; one without a binary for the system is built
  from source. `--build-all` builds them all.
- **The tests:** `live_game`, `start_variants`, `fsf_variants` and `lab_suites` (every
  scenario of `lab/suites`). It runs them all even when one fails, then prints a summary
  and exits with 1 if any failed. About half an hour on a recent desktop, most of it the
  lab's games.
- **The results:** logs in `../akhara-deps/logs/`, the lab's reports in
  `lab/build/reports/app/`.

Some of them again, without building anything:

```sh
bash tools/full_test.sh --skip-build --tests=live_game,start_variants
bash tools/full_test.sh --skip-build --tests=lab_suites --suite=variant_engines --only=chess960
```

`tools/full_test_clean.sh` removes the engines, their builds and the downloads from
`../akhara-deps` (`--all`: also the logs and akhara's own builds). It lists what goes and
asks first. Do not run it before every full test: the script keeps what it fetched and
built, and fetches or builds an engine again by itself when its version, source or patch
changes. Clean up:

- before a run that must show the test works on a clean machine: before a release is
  marked full, or after a change to how `full_test.sh` gets the engines;
- when an engine looks stale or broken (a bad download, a build changed by hand).
  `full_test.sh --rebuild` unpacks and builds every engine again too, but from the
  archives already in `../akhara-deps/downloads`, so a bad download needs the clean-up;
- when the tests are done and the disk space is wanted back.

```sh
bash tools/full_test_clean.sh --dry-run   # what would go
bash tools/full_test_clean.sh && bash tools/full_test.sh   # a full test from scratch
```

All the options, what each step does, and the systems it was checked on:
[docs/FULL_TEST.md](docs/FULL_TEST.md).

## Tournament core and CLI

`referee/` also builds `akhara_core` and the `akhara` CLI: UCI and xboard (CECP 2 and 1,
`proto=xboard`) engines as child processes (one protocol for every engine of a tournament),
every move checked by the referee, clocks (per engine if wanted), adjudication, round
robin and gauntlet, openings (built in or from a file, in order or shuffled by seed), games in parallel,
SPRT, PGN in SAN, live standings with Elo ± error. Engine processes are kept between
games and replaced after a failure. macOS, Linux and Windows (CreateProcess, overlapped
named pipe for the engine's output).

```sh
cd referee
cmake -S . -B build && cmake --build build
./build/akhara \
  --engine name=FSF cmd=/path/to/fairy-stockfish option.VariantPath=$PWD/fsf/akhara17.ini option.UCI_Variant=akhara17sides \
  --engine name=Other "cmd=./other-engine --flag" dir=/path/to/other \
  --rounds 10 --tc 10+0.1 --openings armies.epd order=random --concurrency 4 \
  --resign movecount=3 score=800 --draw movenumber=40 movecount=8 score=10 \
  --pgnout games.pgn
```

Any Fairy-Stockfish variant, judged by Fairy-Stockfish's own rules (linked into `akhara`
from the submodule `referee/third_party/fairy-stockfish`, Akhara's fork
[Villi14/Fairy-Stockfish](https://github.com/Villi14/Fairy-Stockfish), branch `unmoved-pawns`; clone with `--recursive` or run
`git submodule update --init`):

```sh
./build/akhara --variant shogi \
  --engine name=A cmd=/path/to/fairy-stockfish option.UCI_Variant=shogi \
  --engine name=B cmd=/path/to/fairy-stockfish option.UCI_Variant=shogi --rounds 4 --tc 2+0.05
```

`--variant-file my.ini --variant myvariant` takes a variant from a variants.ini. The engines
are not told the variant: give them `option.UCI_Variant=` (and `option.VariantPath=`), or
`variant=` for xboard. `UCI_Chess960` akhara sets itself, on in `fischerandom` and other games
that castle so and off in the rest. The engine needs a large-board build (`largeboards=yes`) for games
wider or taller than 8.

An xboard engine may speak protocol version 2 or 1; akhara finds out at the start (an
engine that sends no features takes about 4 s to start). An engine without the `ping`
feature gets a new process for every game, as with `reuse=0`. A version 1 engine, such as
[MicroChess](https://github.com/maksimKorzh/MicroChess), gets no options and plays only
from the game's start position, so no `--fen` or `--openings`. MicroChess also ignores the
clock (it searches to a fixed depth): give it a long one of its own, `tc=1200+1`.

`--json` prints events as JSON lines (the UI's protocol); `--probe cmd=… --json` lists an
engine's UCI options. `--tc` is seconds + increment, or `nodes=N`: N nodes per move and no clock,
so results do not depend on the machine's load (UCI engines only); `tc=` on an engine overrides it. `--sprt elo0=0 elo1=5`
with two engines stops once the test decides. `--help` lists every option. Opening lines are FENs (with
Akhara's fields 7 and 8 for armies) or EPD. `--openings` also takes akhara's own:
`builtin:chess` (144 lines), `builtin:base17` (100 armies of the 17 pieces) and
`builtin:chess960` (all 960 positions, with `--variant fischerandom`).

Engines that number the ranks from 0 (Pikafish, UCCI xiangqi engines; Sjaak II in xiangqi
over xboard) take `ranks=0`: akhara translates their moves to and from Fairy-Stockfish's
numbering.

## lab/: real engine games

`lab/` plays whole tournaments between real engines through `akhara`, checks every game
(an illegal move, a crash or a lost clock fails the scenario), records the events for the
UI's tests and writes the results (standings and every game) to `lab/build/reports/`:

```sh
bash lab/lab list                       # suites and scenarios
bash lab/lab run maharajah --jobs=2     # play, check, record, report
bash lab/lab report                     # build/reports/index.md from the recordings
bash lab/lab app maharajah              # the same suite in the Akhara app window
```

`lab app` opens the app (Flutter integration test, `ui/integration_test/lab_suites_test.dart`),
starts every scenario from the main menu with the scenario's engines and setup, shows
the games move by move, checks them as `run` does and writes the results to
`lab/build/reports/app/`. `--only=a,b` picks scenarios; those only the command line can
play (a test engine, a stop after some moves) are skipped.

Suites: `maharajah` (Maharajah against itself, Fairy-Stockfish with Maharajah's rules,
also as `maharajahd` over UCI and xboard, Akhara Sparring, Stockfish), `base17` (all 17
pieces: Akhara Sparring against Fairy-Stockfish), `variant_engines` (Fairy-Stockfish,
Fairy-Max, Sjaak II and Pikafish in shatranj, makruk, capablanca, gothic, seirawan,
knightmate, spartan, courier, xiangqi and Chess960 (`fischerandom`, Stockfish and
Maharajah too); an orthodox round robin; MicroChess over xboard protocol 1), and the
older `variants`, `endings`, `faults`, `tournaments`.

**Akhara Sparring** (`referee/sparring`, target `akhara_sparring`) is a small alpha-beta
UCI engine on the referee's move generator, with a hand-written evaluation (no network):
the only engine besides Fairy-Stockfish that plays all 17 pieces. Options `Hash`, `Seed`
(a little evaluation noise, so two copies play different games) and `Depth`.
The app comes with it: a first run has two engines ready and "Try it" in the menu.

The other engines are built from source outside the repository, by default in
`../engines` (`AKHARA_LAB_ENGINES`; each path can be set on its own, see
`lab/lib/workspace.dart`):

| Engine | Source | Build |
| --- | --- | --- |
| Fairy-Stockfish | a copy of `referee/third_party/fairy-stockfish` | `make build ARCH=x86-64-avx2 largeboards=yes all=yes` in `src/` |
| Fairy-Max 5.0b | `git clone http://hgm.nubati.net/git/fairymax.git` | `make fairymax CFLAGS="-O2 -std=gnu89 -w"` |
| Sjaak II 1.4.1 | `deb.debian.org/debian/pool/main/s/sjaakii/sjaakii_1.4.1.orig.tar.gz` | `cmake -DCMAKE_POLICY_VERSION_MINIMUM=3.5` |
| MicroChess | `git clone https://github.com/maksimKorzh/MicroChess.git microchess` | `cc -O3 -w MicroChess.c -o MicroChess` |
| Pikafish | `github.com/official-pikafish/Pikafish` | `make build ARCH=x86-64-avx2` in `src/` (downloads its network) |
| Stockfish | any build | at `engines/stockfish/stockfish` |

## referee/

The rules, in C++23: board, move generation, check, FEN, perft. Copied from
[MaharajahCXX](https://github.com/Villi14/MaharajahCXX) (`main` at `fcde12e`, files keep
its layout and names) without search or evaluation, and extended with nine pieces.

| Betza | Enum (white/black) | FEN | Name |
| --- | --- | --- | --- |
| W | `W` / `w` | `W` / `w` | wazir |
| F | `F` / `f` | `F` / `f` | ferz |
| WN | `WN` / `wn` | `X` / `x` | |
| FN | `FN` / `fn` | `Y` / `y` | |
| WFN | `WFN` / `wfn` | `Z` / `z` | centaur |
| BW | `BW` / `bw` | `H` / `h` | dragon horse |
| RF | `RF` / `rf` | `G` / `g` | dragon king |
| BWN | `BWN` / `bwn` | `U` / `u` | |
| RFN | `RFN` / `rfn` | `T` / `t` | |

With MaharajahCXX's P N B R Q K, A (BN), C (RN), M (QN) that is all 17. **FEN letters
are provisional** until the first public release; `D`/`d` is never used (H.G. Muller's
unmoved variant pawn).

- The nine follow the 18 pieces of Maharajah (indices 18..35), black = white + 9 in
  both groups. Moves carry 6-bit piece fields (`headers/Move.h`).
- Rules for them as for A/C/M: without FEN field 7 a side holding one plays variant
  rules (no castling, compound promotions, double step from field 8), and the fifty-move
  rule is off for the whole game. Insufficient material goes by the pieces on the board now:
  once the non-chess pieces are gone, king and bishop against king is a draw. Pawns never
  promote to the nine.
- Tests (`referee/tests`): MaharajahCXX's perft cases unchanged; perft of positions
  with the nine counted by Fairy-Stockfish 250726 (`referee/fsf/akhara17.ini`); mobility,
  corner, centre, colour binding and diameter of all 17 against the table in the
  Maharajah monorepo's `docs/ideas/piece_geometry_analysis_2026-11-06.md` §4; attack
  detection against each piece's attack set on random boards.

```sh
cd referee
cmake -S . -B build && cmake --build build -j8 && ./build/akhara_referee_tests
cmake -S . -B build-asan -DCMAKE_BUILD_TYPE=Debug -DAKHARA_SANITIZE=ON   # ASan + UBSan
```

## ui/

```sh
cd referee && cmake -S . -B build && cmake --build build   # the UI finds referee/build/akhara
cd ../ui && flutter run -d macos
flutter test
flutter test integration_test -d macos   # Maharajah vs Fairy-Stockfish played live in the app window
```

`flutter run -d windows` / `-d linux` work the same; `flutter build macos|windows|linux`
builds the `akhara` CLI from `../referee` into the app (`Akhara.app/Contents/Resources/akhara`,
`bin\akhara.exe` beside `Akhara.exe`, `bundle/bin/akhara`), where the app finds it. Linux
needs clang 19+ (the referee's `std::expected`); `tool/build_appimage.sh` makes the
AppImage. CI (`.github/workflows/ci.yml`) builds and tests all three and uploads the apps.

Engines (options read from the engine, NNUE on/off), tournament setup, live boards with
clocks, standings, SPRT, PGN. The game is Akhara's 17-piece base or any Fairy-Stockfish
variant (built in, or from a variants.ini): the engines get `UCI_Variant`/`VariantPath`, the
board takes the variant's size (up to 12 × 10) and hands, its pieces drawn by what they
are (name and Betza), others by their letter. Check in the app window:
`integration_test/fsf_variants_test.dart` (xiangqi, shogi, capablanca, Maharajah). Board, themes, font and icon follow the Maharajah app; the
pieces too, in four sets, with Akhara's own nine drawn in the same styles
([ui/assets/pieces/README.md](ui/assets/pieces/README.md)).

The theme, colours, icons, board frame, buttons, piece sets, dialogs and the theme / board /
piece / language pickers are the `maharajah_shared_ui` package
([Villi14/maharajah_shared_ui](https://github.com/Villi14/maharajah_shared_ui), by git tag
in `ui/pubspec.yaml`), which the Maharajah app uses too; screens and models are `ui/`'s own.

## Licence

Copyright (C) 2024-2026 Oleksandr Velykotskyi.

Akhara is free software: you can redistribute it and/or modify it under the terms of the
GNU General Public License, version 3 or (at your option) any later version (`LICENSE`).
It comes with no warranty. GPL-3, so that Fairy-Stockfish (GPL-3) can be built into the
referee as the rules authority for any `variants.ini` game.

The referee derives from MaharajahCXX (MIT, same author; GPL-3 here). Piece images: see
`ui/assets/pieces/README.md` (BSD / OFL; shogi CC BY-SA) and maharajah_shared_ui's README; Montserrat font (SIL OFL), backdrop
textures and board images: from maharajah_shared_ui (its README).
