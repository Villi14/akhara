# Full test: engines, akhara, every integration test

`tools/full_test.sh` takes a machine with the build tools and Flutter from nothing to a
full run of the app's integration tests in the app window. It downloads every engine the
tests play (or builds them from source), builds akhara and runs the referee's tests, then
runs every test in `ui/integration_test/`, including all of the lab's suites
(`lab/suites`).

```sh
git clone --recurse-submodules https://github.com/Villi14/akhara.git
cd akhara
bash tools/full_test.sh
```

It runs on Linux, macOS and Windows (in Git Bash, see below). The tests need a desktop
session, because they open the app window and play the games in it. The systems it was
checked on, with the time each step took, are listed under
[Where it was checked](#where-it-was-checked).

The script stops at the first failed step before the tests. It runs all the tests even
when one of them fails, prints a summary with the failed lab scenarios and exits with 1 if
any test failed.

## What the script does

1. **Checks the machine.** It looks for the tools listed below and, on Linux, a desktop
   session. If anything is missing, it names it and stops before doing anything.
2. **Gets the engines.** Everything goes into a work directory outside the repository,
   `../akhara-deps` by default (`--dir=DIR`). The engines are release binaries from
   GitHub, picked for the system and the CPU (with AVX2 or without):

   | Engine | Release | Built by |
   | --- | --- | --- |
   | Fairy-Stockfish, Akhara's fork (`largeboards=yes all=yes`) | [Villi14/Fairy-Stockfish `akhara-2`](https://github.com/Villi14/Fairy-Stockfish/releases/tag/akhara-2) | the fork's `.github/workflows/akhara-release.yml` |
   | Maharajah 1.8.1 | [Villi14/MaharajahCXX `v1.8.1`](https://github.com/Villi14/MaharajahCXX/releases/tag/v1.8.1) | MaharajahCXX's `release.yml` |
   | Stockfish 18 | [official-stockfish/Stockfish `sf_18`](https://github.com/official-stockfish/Stockfish/releases/tag/sf_18) | the Stockfish project |
   | Pikafish 2026-09-06, Fairy-Max 5.0b (`de2556f`), Sjaak II 1.4.1 | [Villi14/akhara `lab-engines-3`](https://github.com/Villi14/akhara/releases/tag/lab-engines-3) | this repository's `.github/workflows/lab-engines.yml`, from their sources |

   Binaries exist for Linux x64, macOS (Apple silicon and Intel) and Windows x64.
   Linux ARM64 has them too, except Stockfish, and Maharajah also has an ARM64 build for
   Windows. An engine without a binary for the system (on Linux ARM64: Stockfish; on
   Apple silicon: Fairy-Stockfish, whose build in `akhara-2` got no runner) is built from
   source, as with `--build-all`. [MicroChess](https://github.com/maksimKorzh/MicroChess)
   (`eb470d4`) is always built from source: it has no licence, so `lab-engines` cannot carry
   it; it is one C file. `akhara-2` and `lab-engines-3` are pre-releases.

   `--build-all` builds every engine from source instead:

   | Engine | Source | Build |
   | --- | --- | --- |
   | Fairy-Stockfish | [Villi14/Fairy-Stockfish](https://github.com/Villi14/Fairy-Stockfish), the commit of `referee/third_party/fairy-stockfish` | `make build ARCH=… largeboards=yes all=yes` |
   | Maharajah | [Villi14/MaharajahCXX](https://github.com/Villi14/MaharajahCXX) `v1.8.1` | CMake, Release, `-DMAHARAJAH_BUILD_TESTS=OFF` |
   | Stockfish | [official-stockfish/Stockfish](https://github.com/official-stockfish/Stockfish) `sf_18` | `make build ARCH=…`, downloads its network |
   | Pikafish | [official-pikafish/Pikafish](https://github.com/official-pikafish/Pikafish) `Pikafish-2026-09-06` | `make build ARCH=…`, with the `pikafish.nnue` of the tag's release archive `Pikafish.2026-09-06.7z` (sha256 checked; `make` alone fetches `master-net`, which fits only Pikafish's master) |
   | Fairy-Max | `http://hgm.nubati.net/git/fairymax.git` (H.G. Muller's git) `de2556f` | `make fairymax CFLAGS="-O2 -std=gnu89 -w"` |
   | Sjaak II | Debian's source tarball `sjaakii_1.4.1.orig.tar.gz` (sha256 checked) | CMake, Release, `-DCMAKE_POLICY_VERSION_MINIMUM=3.5` |

   MicroChess is built the same way with or without `--build-all`: `cc -O3 -w`, or `cl -O2`
   on Windows.

   `ARCH` is the fastest one the CPU supports (`x86-64-avx2`, `x86-64-sse41-popcnt`,
   `apple-silicon`, `armv8`). `ENGINE_ARCH=…` sets it by hand. On Windows the `make`-built
   engines need MinGW (`COMP=mingw`), and so does Sjaak II (gcc with Ninja); the other CMake
   projects use MSVC with Ninja. An engine
   already downloaded or built from the same source is not fetched again (`--rebuild`
   rebuilds). Every version can be changed with an environment variable, such as
   `MAHARAJAH_RELEASE=v1.5.0` or `STOCKFISH_REF=master` (see the top of the script).

3. **Builds akhara.** It runs `git submodule update --init`, then builds `referee/` in
   Release (`akhara`, `akhara_sparring`, `akhara_fake_engine`, the referee's tests) and runs
   `ctest`. Then it runs `dart pub get` in `lab/` and `flutter pub get` in `ui/`.
   `--skip-build` leaves the existing build as it is.
4. **Runs the integration tests.** Each one runs as
   `flutter test integration_test/<name>_test.dart -d linux` (`-d macos`, `-d windows`).
   Every engine's path is passed in its variable from `lab/lib/workspace.dart`
   (`AKHARA_BIN`, `AKHARA_LAB_MAHARAJAH`, `AKHARA_LAB_FSF` and so on). The log lists the
   engines' names and versions before the tests.

   | Test | What it plays |
   | --- | --- |
   | `live_game` | Maharajah against Fairy-Stockfish, a whole tournament, then Stop in the middle of one |
   | `new_features` | Stop at an hour's time control and the history after it; an engine behind a wrapper script gone after Stop; "Try it" on a first run; a quick match from the built-in openings; an engine that keeps failing, and Resume; engines added by their program alone; the other modes and their estimates; nodes per move, the same games twice |
   | `start_variants` | every way of starting a tournament from the main menu |
   | `fsf_variants` | two Fairy-Stockfish in xiangqi, shogi, capablanca and Maharajah's rules |
   | `lab_suites` | every lab suite: `base17`, `endings`, `faults`, `maharajah`, `tournaments`, `variant_engines`, `variants` |
   | `lab_cli` | in the CLI, the lab scenarios the app cannot play: `faults/start_failure`, `faults/cancelled`, `maharajah/self_play` (`lab/lab run … --no-record`) |

   The logs go to `<dir>/logs/`, and the lab's reports to `lab/build/reports/app/`.

### Options

| Option | Meaning |
| --- | --- |
| `--build-all` | build every engine from source instead of downloading it |
| `--drafts` | download with `gh release download` (needs `gh auth login`), which also reaches draft releases: to check new binaries before their release is published. Without it a draft's files are not found and the engine is built from source |
| `--rebuild` | fetch and build the engines again |
| `--skip-build` | do not build akhara again |
| `--dir=DIR` | work directory for engines, downloads and logs (`../akhara-deps`) |
| `--jobs=N` | parallel build jobs (all CPU threads) |
| `--tests=a,b` | only these tests: `live_game`, `new_features`, `start_variants`, `fsf_variants`, `lab_suites`, `lab_cli` |
| `--suite=S`, `--only=a,b` | for `lab_suites`: one suite, and some of its scenarios |

To check the binaries of a release still in draft (only its repository's maintainers see
one) on a new system:

```sh
gh auth login
bash tools/full_test.sh --drafts
```

An engine built from source in an earlier run (when its draft could not be downloaded) is
then downloaded and played instead.

For example, to play the Chess960 scenarios again:

```sh
bash tools/full_test.sh --skip-build --tests=lab_suites \
  --suite=variant_engines --only=chess960,chess960_xboard
```

### Cleaning up

`tools/full_test_clean.sh` removes what the full test left behind. It lists what it will
remove with the sizes, and asks before removing anything.

```sh
bash tools/full_test_clean.sh            # the engines, their builds and the downloads
bash tools/full_test_clean.sh --all      # also the logs and akhara's own builds
```

| Option | Removes |
| --- | --- |
| (none) | `<dir>/engines` (release binaries and engines built from source), `<dir>/downloads`, `<dir>/MaharajahCXX` |
| `--logs` | also `<dir>/logs` |
| `--akhara` | also `referee/build`, `ui/build` with Flutter's cache of it (`ui/.dart_tool/flutter_build`), and `lab/build` (the lab's reports) |
| `--all` | the whole `<dir>`, and the same as `--akhara` |
| `--dir=DIR` | the work directory, as in `full_test.sh` (`../akhara-deps`) |
| `--dry-run` | nothing: it only lists what would go |
| `--yes` | the same, without asking |

It removes a directory only if it has `full_test.sh`'s `engines/`, `downloads/` or
`logs/`, and never the repository itself. The next `full_test.sh` downloads and builds
everything again.

It is not needed before every run: `full_test.sh` fetches or builds an engine again by
itself when its version, source or patch changes. Clean up before a run that must show the
test works on a clean machine (before a release is marked full, or after a change to how
the script gets the engines), when an engine looks stale or broken, or to get the disk
space back.

## What the machine needs

On every system: git, curl, CMake 3.25 or newer, a C++23 compiler for akhara, and Flutter
(stable channel) with Dart and a working desktop setup (`flutter doctor`). Network access
for the releases and the Dart packages. About 3 GB of disk space.

- **Linux.** A C++ compiler (GCC 14+ or Clang 18+), plus clang, ninja, pkg-config and the
  GTK 3 headers for Flutter's desktop build. On Ubuntu:

  ```sh
  sudo apt install git curl build-essential cmake ninja-build clang pkg-config libgtk-3-dev
  ```

  A desktop session (X11 or Wayland), or `xvfb-run bash tools/full_test.sh` without a
  screen. `--build-all` also needs `make` (in build-essential).
- **macOS.** Xcode (for Flutter's macOS build) with its command line tools, CMake
  (`brew install cmake`) and CocoaPods. The bash 3.2 that comes with macOS is enough.
- **Windows.**
  - Visual Studio 2022 with "Desktop development with C++". It provides `cl` for akhara
    and Flutter, and CMake and Ninja.
  - [Git for Windows](https://git-scm.com/download/win), for git, Git Bash and curl.
  - Flutter for Windows.

  Open "x64 Native Tools Command Prompt for VS 2022" and start Git Bash from it, so that
  `cl`, `cmake`, `ninja` and Flutter stay on `PATH`:

  ```bat
  "C:\Program Files\Git\bin\bash.exe" -l
  ```

  Then run `bash tools/full_test.sh` in the repository. `--build-all` also needs MinGW
  gcc and make for the engines; [MSYS2](https://www.msys2.org) provides them
  (`winget install MSYS2.MSYS2`, then `pacman -S --needed make mingw-w64-x86_64-gcc`).
  For it, start `C:\msys64\msys2_shell.cmd -mingw64 -use-full-path -here` from the same
  prompt instead of Git Bash. If the clone complains about long paths, run
  `git config --global core.longpaths true`.

## While it runs

Keep the app window in sight. On macOS a window that another one covers (a full-screen
browser) gets no frames and its test stands still at `+0`; "Failed to foreground app" in the
log is the sign. Click the Akhara icon in the Dock and it goes on.

Keep the mouse off the app window. The tests send their own pointer events, and the real
mouse hovering over the window clashes with them: Flutter reports "unexpectedly has a
HitTestResult associated with it" (`!_hitTests.containsKey(event.pointer)`) and the test
fails although its games were right (the log says `PASS` for the scenario). Run that test
again with `--skip-build --tests=…`.

## Known differences between the engines' rules

`lab_suites` plays independent engines under Fairy-Stockfish's rules. Where an engine
plays a variant by other rules, the suite says so:

- **Makruk.** Fairy-Max and Sjaak II claim a fifty-move draw, but makruk has counting
  rules instead (Fairy-Stockfish: `countingRule = makruk`, `nMoveRule = 0`). Akhara scores
  the claim as a false claim and the claiming engine loses. `false_claim` is therefore an
  expected ending of `variant_engines/makruk`. Sjaak II's limit is built into its makruk
  and cannot be switched off.
- **MicroChess.** It searches to a fixed depth and never looks at the clock: most moves
  take well under a second, but one took 14 s on an Apple M2 Pro. `variant_engines/chess_xboard1`
  therefore gives it `1200+1`. It speaks xboard protocol version 1, without `setboard`, so
  it plays only from the start position, and it gives no scores.
- **Seirawan, Fairy-Max.** Fairy-Max 5.0b (`de2556f`) rejects some legal moves in
  seirawan. After `b1c3e d7d5 g1f3h d5d4 c3e4 f7f5 e4g5 e7e5 c2c4 e5e4 d2d3 f8b4h c1d2
  e4f3 g1f3 b8c6 f3h5 g7g6 h5f4 h7h6 g5f3 b4d6 f4h3 g6g5 h3g1 g5g4 c4c5 d6c5 b2b4 c6b4
  f3e5 d8f6e d1a4 c7c6 e5g4 f6d6 g4e5 b7b5 a4b3 c8e6 b3b2 d6e5 d2b4 c5b4 b2b4 f8b4 b1b4
  e5c5 b4b1 d8d5 g1f3 d5c3 f3h5 e8d7 h5f4 c3c2 e1d1 e6a2 a1a2 c2a2 d1e1 a8e8 f2f3 c5c2
  b1d1 g8f6 h1g1 c2d1 e1d1 f6d5 f4g6 d5c3 d1e1 e8e2` (FEN
  `7r/p2k4/2p3Hp/1p3p2/3p4/2nP1P2/e3r1PP/4KBR1[] w - - 0 38`), White's only legal move
  is `f1e2` (the bishop takes the checking rook), which Fairy-Stockfish allows. Fairy-Max
  answers "Illegal move" to it and claims "0-1 {Black mates}". In all 73 positions before,
  it accepts every move Fairy-Stockfish allows, so its board is the same: the bishop on f1
  has not moved yet (it could still gate a piece in), which seems to be the cause. In a
  game Fairy-Max claims mates that are not, or calls its opponent's legal move illegal (an
  engine failure). `variant_engines/seirawan` therefore plays Fairy-Stockfish against
  Sjaak II only.

## Where it was checked

### The release binaries

The binaries the script downloads are built on GitHub's runners:

| Release | Linux | macOS | Windows |
| --- | --- | --- | --- |
| Fairy-Stockfish `akhara-2` | Ubuntu 24.04, GCC (x64, x64-avx2, arm64) | macOS 15 with Apple clang: Apple silicon (`macos-15`) and Intel (`macos-15-intel`) | Windows Server 2022, MinGW gcc, static (x64, x64-avx2) |
| `lab-engines-3` | Ubuntu 24.04, GCC (x64, x64-avx2, arm64) | macOS 15 with Apple clang: Apple silicon (`macos-15`) and Intel (`macos-15-intel`) | Windows Server 2022, MinGW gcc, static (x64, x64-avx2) |
| Maharajah `v1.8.1` | Ubuntu 24.04 (x64, x64-avx2, arm64) | macOS 15, Apple silicon and Intel, deployment target 13.3 | Windows (x64, x64-avx2, arm64) |
| Stockfish `sf_18` | the Stockfish project's builds | | |

The Linux binaries need glibc 2.39 (Ubuntu 24.04 or newer), like the app itself.

### Full runs

<!-- one row per run: from the script's log (its "Engines" step and Summary) -->

| Date | System | CPU | Compilers and tools | Engines | Result |
| --- | --- | --- | --- | --- | --- |
| 2026-12-11 | Ubuntu 26.04.1 LTS, Linux 7.0.0, x64 (GNOME, Wayland) | Intel Xeon E5-2680 v4, 28 threads | GCC 15.2.0, Clang 22.1.2, CMake 4.2.3, Flutter 3.50.1 | release binaries (`linux-x64-avx2`): Fairy-Stockfish `akhara-2`, Stockfish 18, Pikafish 2026-09-06, Maharajah 1.6.0, Fairy-Max `de2556f`, Sjaak II 1.4.1 | all passed in 20 minutes; three lab scenarios needed their second attempt (below) |
| 2026-12-11 | Ubuntu 26.04.1 LTS, Linux 7.0.0, x64 (GNOME, Wayland) | Intel Xeon E5-2680 v4, 28 threads | GCC 15.2.0, Clang 22.1.2, CMake 4.2.3, Flutter 3.50.1 | the same | after the fixes below (`74910e2`): all passed (the lab suites in 15 minutes), every lab scenario at its first attempt |
| 2026-12-12 | Windows 11 Pro 10.0.26300, x64 (Git Bash, `tools/vsbash.cmd`) | Intel Xeon E5-2680 v4, 28 threads | Visual Studio 2026 (MSVC 14.52), CMake 4.4.4, Flutter 3.50.1 | release binaries (`windows-x64-avx2`), the same versions; Sjaak II's exe given a 64 MB stack by hand (below) | all passed (the lab suites in 16 minutes); one lab scenario needed its second attempt (below) |
| 2026-12-12 | macOS Golden Gate 27.2.1, after `full_test_clean.sh --all` | Apple M2 Pro, 12 cores | Apple clang 21.0.0, CMake 4.4.4, Flutter 3.50.1 | release binaries (`macos-arm64`): Stockfish 18, Pikafish 2026-09-06, Maharajah 1.6.0, Fairy-Max `de2556f`, Sjaak II 1.4.1 (`lab-engines-3`); from source: Fairy-Stockfish `47326c5`, MicroChess `eb470d4` | `722cfae`, the first run with MicroChess: all passed in 20 minutes (the lab suites in 16); one lab scenario needed its second attempt (below) |
| 2026-12-25 | Windows 11 Pro 10.0.26300, x64 (Git Bash, `tools/vsbash.cmd`) | Intel Xeon E5-2680 v4, 28 threads | Visual Studio 2026 (MSVC 14.52), CMake 4.4.4, Flutter 3.50.4 | release binaries (`windows-x64-avx2`): Fairy-Stockfish `akhara-2`, Stockfish 18, Pikafish 2026-09-06, Maharajah 1.8.1, Fairy-Max `de2556f`, Sjaak II 1.4.1 (`lab-engines-3`); from source: MicroChess `eb470d4` | `5403c1a`: all passed (the lab suites in 19 minutes), every lab scenario at its first attempt; the three the app cannot play were not run in the CLI |
| 2026-12-26 | macOS 27.3 | Apple M2 Pro, 12 cores | Apple clang, CMake, Flutter 3.50.4 | the engines of the macOS run above, with Maharajah 1.8.1 | `2f97dfa` with `new_features` and `lab_cli` added, their first run: all passed in 21 minutes (the lab suites in 17); `endings/time_forfeit` needed its fourth attempt of five (a clock of 0.05 s: whether an engine oversteps it is chance) |
| 2026-12-26 | macOS 27.3 | Apple M2 Pro, 12 cores | Apple clang, CMake, Flutter 3.50.4 | the same | after `26272cf`, with nodes per move, the PGN on a full disk, one ranking and packed games: all passed in 21 minutes (the lab suites in 17), every lab scenario at its first attempt |
| 2026-12-26 | Windows 11 Pro 10.0.26300, x64 (Git Bash, `tools/vsbash.cmd`) | Intel Xeon E5-2680 v4, 28 threads | Visual Studio 2026 (MSVC 14.52), CMake 4.4.4, Flutter 3.50.4 | release binaries (`windows-x64-avx2`): Fairy-Stockfish `akhara-2`, Stockfish 18, Pikafish 2026-09-06, Maharajah 1.8.1, Fairy-Max `de2556f`, Sjaak II 1.4.1 (`lab-engines-3`); from source: MicroChess `eb470d4` | `abaa644`, the first Windows run with `new_features` and `lab_cli`: all passed but `new_features` (the lab suites in 19 minutes), every lab scenario at its first attempt; "Add engine" failed removing its temporary folder while the history was still being written, and with the test's cleanup retrying `new_features` passed |
| 2026-12-26 | Ubuntu 26.04.1 LTS, Linux 7.0.0, x64 (GNOME, Wayland) | Intel Xeon E5-2680 v4, 28 threads | GCC 15.2.0, Clang 22.1.2, CMake 4.2.3, Flutter 3.50.4 | release binaries (`linux-x64-avx2`): Fairy-Stockfish `akhara-2`, Stockfish 18, Pikafish 2026-09-06, Maharajah 1.8.1, Fairy-Max `de2556f`, Sjaak II 1.4.1 (`lab-engines-3`); from source: MicroChess `eb470d4` | `54117e1`, the first Linux run with `new_features` and `lab_cli`: all passed but `new_features` (the lab suites in 19 minutes), every lab scenario at its first attempt; the wrapper script test did not find its engine's process, whose name Linux's `ps` cuts to 15 characters, and with that lookup fixed (`aefbd02`) `new_features` passed, run on its own |

On Windows, Sjaak II from `lab-engines-2` has the default 2 MB stack and overflows it
(0xC00000FD) on every board wider than 8 files. For this run its exe was patched with
`editbin /STACK:67108864`, so an untouched release still fails `variant_engines` there.
`tools/full_test.sh` and `lab-engines.yml` now link it with a 64 MB stack; `lab-engines-3`
(2026-12-12) is built so, and with the patch for its SIGBUS (`tools/sjaakii-1.4.1.patch`).
It replaces `lab-engines-2`. `variant_engines/seirawan` passed at its second
attempt: Sjaak II had lost the first on time. The three scenarios the app cannot play
(`faults/start_failure`, `faults/cancelled`, `maharajah/self_play`) passed in the CLI
(`bash lab/lab run`).

On the macOS run of 2026-12-12 `variant_engines/shatranj` passed at its second attempt: a
game of the first ended with the illegal move `@@@@`. It is Sjaak II's: with a bare king
and mate in two against it, it searched to depth 60 with no move in its line and sent
`move @@@@` (seen again in 1 of 144 games played to find it). Akhara scores it as an
illegal move, and Sjaak II loses a game that was lost. The three scenarios the app cannot
play were not part of that run: the suite `faults` passed in the CLI.

On the first Linux run three scenarios passed only at their second attempt, each since
fixed in Akhara:

- `variants/compound_army`: the move `a2a1q` was Fairy-Stockfish's, not Black's. The
  scenarios with a variant side gave Fairy-Stockfish `akhara17`, which ignores FEN fields
  7/8: it could not read Maharajah's promotion to a Maharajah (`b2b1m`), dropped the rest
  of the move list and answered with a move for the wrong side. They play `akhara17sides`
  now (engine `fsf-17sides`), which keeps the per-side rules.
- `variant_engines/shatranj`: Sjaak II claims the end of a bare king (`1-0 {Bare king}`)
  one ply before Fairy-Stockfish's rules end the game (the bared side may still bare back
  on its move), and a draw when both kings are bare, which Fairy-Stockfish plays on to
  the seventy-move rule. Akhara now accepts a claim that every legal move reaches, and
  scores two bare kings as a draw by insufficient material.
- `tournaments/round_robin`: Fairy-Stockfish at Skill 5 lost on time at `1+0.05` while
  other games ran beside it; the scenarios at `1+0.05` (and `maharajah/round_robin`)
  allow 200 ms over the clock, like `variant_engines`. A later run failed its first
  attempt with an illegal move: its openings (`armies.fen`) hold variant sides too, so it
  now plays Fairy-Stockfish as `akhara17sides` as well.
