# Akhara — plan (current state, 2026-12-26)

Engine-vs-engine tournament runner for the 17-piece base, in the spirit of cutechess-cli /
XBoard's tourney manager. Akhara never plays: it runs engines, referees, records. **No new
engine is written here, and MaharajahCXX (the Maharajah engine) is never modified for
Akhara.** Origin: `docs/ideas/engine_arena_17_pieces_2026-12-01.md` in the Maharajah monorepo
(`~/Projects/Maharajah`, private); this file supersedes it for Akhara.

## Decisions (owner, 2026-12-01)

- One public repo `Villi14/akhara`, GPL-3 (MIT until 2026-12-04, see GAMES.md). Desktop only (Windows, macOS, Linux): engines are
  child processes, impossible on iOS/Android and blocked by the Mac App Store sandbox.
  Distribution = GitHub releases (Windows zip/installer, macOS dmg signed + notarized,
  Linux AppImage).
- **Core + CLI in C++**, next to `referee/`. **Dart/Flutter only for the UI.** No fork of
  cutechess (GPL, Qt) or XBoard.
- UI board taken from the Maharajah app (`Maharajah_ui`); owner agreed to open the reused
  app code (board, themes, own piece images) under MIT.
- In-app Tournament of the Maharajah app stays a debug-only video rig; Akhara is the public
  tool.
- Name Akhara (Indian wrestling ground); binary `akhara`.
- **UI = an exact copy of Maharajah_ui (owner, 2026-12-01):** the same buttons,
  panels, screens' look, settings, colours, themes, font (Montserrat), icon and the same
  languages (Maharajah_ui `l10n/`: en ar bn de es fr hi id ja ko pl pt ru tr uk ur,
  gen-l10n as in its `l10n.yaml`). Not "in the spirit of": reuse its widgets/components
  and colours, only the content (engines, tournament, live games) is Akhara's.
- Piece images: Maharajah_ui's piece sets, from `maharajah_shared_ui`; the pieces only
  Akhara has in the same styles, kept here (owner, 2026-12-19; was: all from Wikimedia
  Commons, 2026-12-01). CC BY-SA allowed (owner, 2026-12-01), besides BSD/CC0/MIT.

## Steps

### (a) Referee — DONE (commit 0a82f7f)

`referee/`: rules copied from MaharajahCXX `main` `fcde12e` + nine pieces. See README.
Key facts for later steps:

- `Board::parse_fen` / `to_fen` / `generate_moves` (pseudo-legal) / `make_move` (false if
  illegal; `pop_state` undoes) / `parse_move("e2e4")` / `in_check` / `is_draw`
  (repetition, 50-move, insufficient material; the last two only with `standard_rules`).
- Piece enum: P..k (Maharajah's 18), then `W F WN FN WFN BW RF BWN RFN`, `w f wn fn wfn bw rf
  bwn rfn`. FEN letters provisional `W F X Y Z H G U T` (never D/d) — freeze before first
  release. Promotion letters for the nine: none (pawns never promote to them).
- FEN field 7 (`V`/`v`/`-`) = per-side variant rules (no castling, promotion also to A/C/M,
  double step only for pawns listed in field 8). Without field 7 a side holding a non-orthodox
  piece is variant. Authoritative rules: Maharajah monorepo `docs/MAHARAJAH_RULES.md` §7.
- References: `referee/fsf/akhara17.ini` defines all 17 for Fairy-Stockfish (FSF binary in
  the monorepo: `third_party/fairy-stockfish/src/stockfish`, build 250726).

### (b) Tournament core + CLI in C++ — DONE (POSIX; Windows written 2026-12-02)

- Engine process layer: spawn, UCI handshake (`uci`/`isready`/`ucinewgame`/`position fen …
  moves …`/`go wtime btime winc binc`/`stop`/`quit`), timeouts, crash = loss, engine
  options (`option.Name=value`). xboard/CECP: done 2026-12-04 (below).
- Game loop: referee checks every move (illegal move = loss), clocks, results: mate,
  stalemate, repetition, 50-move (orthodox only), insufficient material; adjudication
  (draw after N moves within ±X cp, resign at −Y cp for M moves, max moves).
- Tournaments: round-robin and gauntlet first, `--rounds`, colour swap per opening,
  opening book (EPD/FEN list; Maharajah armies are just start FENs), concurrency later.
- Output: PGN (FEN + SetUp tags, variant name), live and final standings, Elo with error
  bars.
- CLI draft:

  ```text
  akhara --engine name=Maharajah cmd=./maharajah \
         --engine name=FSF cmd=./fairy-stockfish option.VariantPath=akhara17.ini option.UCI_Variant=akhara17sides \
         --rounds 50 --tc 10+0.1 --openings armies.epd --pgnout games.pgn
  ```

**Done (POSIX):** `referee/` builds `akhara_core` (headers `Engine.h`, `Game.h`,
`Tournament.h`, `Cli.h`) and the `akhara` CLI (`akhara --help`).

- Engine: no shell; `cmd=` split into argv (quotes/backslash), `dir=` working dir, exec
  errors reported through a CLOEXEC pipe, SIGPIPE ignored, killed (SIGKILL to its process
  group) on timeout or after a 0.5 s `quit` grace. `info score cp/mate` parsed
  (mate = ±(100000 − N)).
  `--each` applies dir/option/debug to all engines; `debug` echoes UCI to stderr.
- Game: `position fen <start> moves …` (never the current FEN), real clocks, forfeit at
  clock + `--timemargin`; crash / failure to start / protocol error = loss
  (`engine failure`), illegal move = loss; mate, stalemate, threefold, 50-move (orthodox
  positions only), insufficient material; adjudication `--draw movenumber= movecount=
  score=` (both sides, 2×movecount plies), `--resign movecount= score=` (one-sided, own
  moves), `--maxmoves` (full moves). One engine process per game per side.
- PGN: SAN (FEN letters uppercase for all pieces; disambiguation ignores pinned rivals),
  `Variant "akhara17"` + SetUp/FEN when the start is not orthodox, Termination tag,
  reason comment, 80-column movetext. `--tc S+I` in seconds (cutechess style), or `nodes=N` per move.
- Tournament: round robin / gauntlet; each encounter plays one opening twice, colours
  swapped; openings cycle in file order (FEN with fields 7/8, or EPD → "0 1"); all engines
  start once before game 1 (abort if one cannot). Live standings after every game: Elo vs
  field ± 95% (cutechess formula), LOS, draw %. `GameObserver` / `TournamentObserver` =
  the event stream (game started, move with score/clocks, game finished, standings).
- Per-engine `tc=` (UCI `winc`/`binc` per side; PGN `White/BlackTimeControl` when they
  differ). Processes are kept between games (`play_game(Engine&, Engine&, …)`); an engine
  that fails is stopped so the next game spawns a fresh one; `restart=on` = a new process
  every game. `--each` takes dir/option/tc/restart/debug; an engine's own fields win.
- `--concurrency N`: N worker threads, each with its own engine pool (first worker keeps
  the processes of the start check). Observer calls serialized by one mutex;
  `GameRecord::game_number` identifies the game; standings and PGN in finishing order.
  Spawning: pipe → fork → close under a mutex, all six descriptors CLOEXEC. Referee has no
  mutable globals (const tables, static-local Zobrist), so games run in parallel safely.
  TSan + ASan/UBSan clean.
- `--openings FILE order=random` + `--seed N` (random seed printed): own Fisher-Yates over
  `mt19937_64`, same order on every platform; shuffled once, then cycled.
- `--sprt elo0= elo1= [alpha= beta=]` (two engines; `--rounds` is the cap): generalized
  SPRT with maximum-likelihood W/D/L distributions (fishtest's method, trinomial). The
  normal approximation was tried and rejected: zero variance after a few wins decided H1
  after two games. After a decision no new game starts; running games finish and count.
- Tests: `tests/CoreTests.cpp` (46) against `tests/fake_engine/FakeEngine.cpp` (scripted /
  first / random moves; crash, crash-once, hang, illegal, sleep, no-uciok, score, command
  log). Checked live against FSF 250726 with `akhara17.ini` (concurrency 4, SPRT, random
  openings, per-engine tc). The CLOEXEC/spawn-mutex fix has no test that fails without
  it: the race window is too narrow to hit reliably.
- Army FENs need fields 7/8: without them a side holding a fairy piece is variant with no
  pawn double steps, while FSF allows e2e4 → the referee rightly scores it illegal. FSF
  ignores fields 7/8, so it does not know variant-side castling / promotion limits either.

Windows (2026-12-02, `Engine.cpp` `#ifdef _WIN32`): `spawn()` is the per-platform part,
the handshake is shared. CreateProcessW (UTF-8 → UTF-16; arguments quoted for
CommandLineToArgvW), `CREATE_NO_WINDOW`; stdin an anonymous pipe, stdout a named pipe
`\\.\pipe\akhara-<pid>-<n>` opened overlapped, so `read_line` waits with a deadline as
poll does (one read stays pending across calls; cancelled before the buffer goes);
stderr = Akhara's own or NUL. `PROC_THREAD_ATTRIBUTE_HANDLE_LIST` = only the child's three
handles are inherited (the CLOEXEC rule). The process starts suspended, joins its Job
Object, then runs (2026-12-26). A relative `cmd=` with a path separator is
resolved against `dir=` (CreateProcess would look in Akhara's directory). `split_command`:
backslash escapes only `\`, `"`, space, tab, so typed Windows paths survive. Compiles and
links with MinGW on the Mac (`brew install mingw-w64`, toolchain file with
`CMAKE_SYSTEM_NAME Windows`); run only by CI (windows-2025, MSVC + Ninja).

Outstanding in (b): Later, if wanted: pentanomial SPRT over game pairs (planned, see (e)), PGN in schedule order
under concurrency, pondering.

- Reuse by the UI: chosen in (c) — child process + JSON lines (`docs/PROTOCOL.md`).
- Existing Dart code in the monorepo to read for logic (do NOT port wholesale, the core
  is C++): `Maharajah_lab/lib/elo/` — `arbiter.dart` (repetition key, terminal states),
  `match_runner.dart`, `match_players.dart`, `opening_book.dart`, `elo_stats.dart`,
  `elo_report.dart`, `uci_engine.dart`; `Maharajah_lab/lib/fsf/fsf_engine.dart`,
  `fen_adapter.dart`.

### (c) UI in Flutter (desktop) — macOS working; Windows and Linux built by CI

**Bridge (decided at the start of (c)): child process + JSON lines.** The UI runs the
`akhara` binary; `akhara --json` writes one event per line, `akhara --probe cmd=… --json`
lists an engine's UCI options. Spec: `docs/PROTOCOL.md`. Why not dart:ffi: no callbacks from
the core's worker threads into Dart, no native library per platform in the Flutter build,
a crash stays in akhara, and the UI runs exactly what the CLI runs.

Core additions for the UI (tests in `CoreTests.cpp`, 55 core / 283 total, ASan+UBSan and
TSan clean):

- `EngineOption` / `parse_option_line` / `Engine::options()`, `id_author()`: the
  `option name …` lines of the handshake (names with spaces, combo `var`s, a string
  default runs to the end of the line, `<empty>` = "").
- `MoveEvent::fen`: the position after each move (Akhara FEN), so the UI needs no rules.
- Cancel: `GameConfig::cancel` / `TournamentConfig::cancel` (`std::atomic<bool>*`),
  checked before every move and while an engine thinks or starts; `GameCancelled`,
  `GameObserver::game_cancelled`; a cancelled game counts nowhere. In `--json` mode a
  `stop` line or stdin closing cancels (so akhara also stops when the UI dies).
- `JsonObserver` (`Json.h`): the event stream; termination as stable codes plus text,
  each game's PGN in `game_finished`.

`ui/` (Flutter 3.50, package `akhara_ui`, app "Akhara", bundle `one.maharajah.akhara`):

- `lib/core/`: `protocol.dart` (events), `akhara_process.dart` (find the binary: setting,
  `$AKHARA_BIN`, next to the executable / `Contents/Resources`, else `referee/build/akhara`
  above the working directory or the executable; probe; `TournamentRun` with stop →
  `stop` line, SIGTERM after 30 s, SIGKILL 2 s later), `settings.dart` (engines + setup →
  akhara arguments, saved as JSON in the app support dir), `live_tournament.dart` (events → running games
  with ticking clocks, standings, SPRT, PGN), `app_controller.dart`.
- **UI = Maharajah_ui's own code (2026-12-01).** Copied verbatim from Maharajah_ui
  `lib/` (diff against it to see Akhara's changes): `model/` app_colors (+2 logo
  colours), app_themes, game_palette, app_constants, app_languages, board_themes;
  `views/components/shared/` (buttons, header, glows, ornaments, panels, dialogs,
  segmented control, status overlay, selectable card …; the header's Docs opens the docs),
  `settings_view/` pickers + language picker, `settings_view.dart` (Pieces tab dropped:
  one piece set; Options = language + akhara binary), `main_menu_view` (Tournament gold,
  Engines, Live games where About is; stats = engines, games; logo.png = Maharajah's
  knight + "Akhara" in Apple Chancery with its rim and shadow, made by
  `tool/make_logo.py`, shown by Maharajah's own code), `tournament_widgets.dart` (results card, segmented control). Shell =
  Maharajah's `Chess` widget (`main.dart`: CupertinoApp, Montserrat, desktop scale,
  provider `AppModel`). `model/app_model.dart` = `AppController` + the names the copied
  components read (theme, boardTheme, languageCode, setters, reset); theme / board /
  language are saved in Akhara's settings.json, not shared_preferences.
- Docs = Maharajah_ui's onboarding (2026-12-04): `views/onboarding_view.dart` and
  `components/onboarding_view/` copied (phone carousel, tablet tabs, desktop side
  navigation; first-run rules: shown at start until every page was seen and Back pressed,
  then `hasSeenOnboarding` in settings.json; Skip enters the app for this launch only; the
  header's Docs opens it later). Pages: Overview, Pieces (Maharajah's MoveDiagram for the
  17, moves worked out from the three parts), Engines, Tournament, Live games. Strings:
  Maharajah's onboarding keys where they fit, Akhara's `learnAkhara` / `guide*` in all 16.
- Akhara screens made of those parts: `engines_view.dart` (saved-game cards + Settings
  panels; probe, UCI option editors: check = switch, combo = the language picker's
  dialog, spin/string = the FEN dialog's text field), `tournament_view.dart` (setup;
  Start in the header, gold when ready), `live_view.dart` (Maharajah TournamentView
  layout: board, summary with game selector, clocks in TimerWidget style, standings,
  SPRT bar, finished games, Stop / Save PGN). Shared rows:
  `views/components/shared/settings_rows.dart`, frame `split_screen.dart`. Board
  `views/components/board/fen_board.dart` = Maharajah's ChessBoardWidget frame with its
  Flame board's drawing (pieces in tileSize - 10, last-move and check colours worked out
  from the theme as `ChessGame._updatePaints` does), fed by a FEN. Live view on a wide window (owner, 2026-12-02: "four parts,
  like VSCode, stretched proportionally; the board is only a demonstration"): tournament
  (status, standings, SPRT, Stop / Save PGN pinned) | board | game
  (picker, clocks, TournamentPlaybackBar, Move History filling the column), and the
  finished games as a table along the bottom, a quarter of the height; the columns split the
  width beside the board (min 220, buttons stacked under 320). Phones: one column. A
  finished game is tapped to show it on the board; ← → step, Home / End, Space pauses /
  follows.
- l10n: Maharajah's 16 languages; `tool/akhara_strings.py <Maharajah_ui>/l10n l10n`
  rebuilds `ui/l10n/*.arb` = the Maharajah keys `lib/` uses + Akhara's own strings
  (all 16 translated in that file), then `flutter gen-l10n` (generated
  `lib/l10n/` is committed, as in Maharajah). Pitfall: Maharajah's `start` means
  "New Classic Game"; Akhara uses `startTournament`.
- Saves are chained (`AppController.save`): two quick saves wrote the same .tmp file at
  once (theme picker scrolling); regression test in core_test.
- Checked live on macOS (2026-12-01): the real app driven through every screen and a
  FSF-vs-FSF tournament (probe, 2 games at once, clocks, standings, Save PGN). It found
  two gaps the widget tests could not: `cupertino_icons` was missing (back chevron and
  other CupertinoIcons drew as "?"), and the window was 800x600; now Maharajah's
  `MainFlutterWindow.swift` (1024x768, minimum the same). Driving it through
  `integration_test -d macos` works; keep the real mouse off the window, or its hover
  events clash with the test's pointer 0 (assertion in GestureBinding).
- macOS App Sandbox is off (engines are child processes; distribution outside the App
  Store anyway).
- Tests `ui/test/`: protocol, arguments, settings round trip, AppModel, l10n completeness,
  board helpers, live state, the real binary + fake engine when `referee/build` exists;
  `render_test.dart` pumps all six screens (and the docs' first run) (with `--update-goldens` it writes
  `test/goldens/*.png` to look at; not committed). In the goldens Cupertino icons and
  text inside CupertinoButton (language row, reset) show as boxes: the test loads only
  Montserrat.

**Piece images — four sets (owner, 2026-12-19).** Classic Gradient (default), Classic, Noto
Gradient and Noto, picked in Settings, Pieces, as in Maharajah_ui. K Q R B N P A C M are
`maharajah_shared_ui`'s (`pieceThemeAssetPath`, shared with Maharajah_ui); the nine pieces only
Akhara has are in `ui/assets/pieces/<set>/`, drawn in each set's style by
`ui/tool/compose_pieces.py`. How to run it, the list and the licences:
`ui/assets/pieces/README.md`. Mapping: `pieceImages` in
`ui/lib/views/components/board/fen_board.dart`. (Until then all 17 were Wikimedia Commons files
or made from them.)

The sets have no piece moving like WN, FN, BW, RF, BWN or RFN, hence the composites: the base
piece made smaller at the foot of the square, the disc of a wazir (+) or ferz (×) behind it at
the top centre (owner's choice, 2026-12-19; in front of it from 2026-12-03, a small mark in
the top-left corner from 2026-12-01).

flutter_svg ignores `<style>`: the images style through attributes only.

Next in (c):

- Windows and Linux runners (2026-12-02): `flutter create --platforms=linux,windows`, then
  Maharajah_ui's own changes copied (store / app_control code left out). Windows:
  `Akhara.exe`, 1024x768 with that as minimum (`WM_GETMINMAXINFO`), icon
  `assets/icon/app_icon.ico`, Runner.rc names. Linux: binary `akhara`, id
  `one.maharajah.akhara`, X11 preferred, header bar on GNOME, fixed 1024x768 (Maharajah's
  resize flicker note), icon from the bundle's `share/icons`; `tool/build_appimage.sh`
  (linuxdeploy) with `linux/runner/akhara.desktop`.
- The akhara CLI is built into every app (owner, 2026-12-02: users install only the app).
  Windows/Linux: the runner's CMakeLists `add_subdirectory(../../referee)` (tests off) and
  installs it as `bin/akhara[.exe]`; not beside the app's executable because Windows names
  ignore case (`Akhara.exe`). macOS: Xcode phase "Bundle akhara CLI" runs
  `tool/bundle_akhara_macos.sh` (cmake, the app's ARCHS and deployment target, codesigned
  with the app's identity) into `Contents/Resources`. `findAkhara` tries `bin/` first.
  Linux builds need clang ≥ 19 first in PATH (Flutter compiles with clang; clang 18 lacks
  libstdc++'s `std::expected`).
- CI `.github/workflows/ci.yml` (Linux, Windows, macOS): referee + core tests, flutter
  analyze + test, app build, artifact (AppImage / zip / zip). Unsigned.
- Web: not now (owner, 2026-12-02). A browser cannot start engine processes; the only
  form considered was the core compiled to WASM with WASM-built engines, and requiring
  engines built for the web is too much.
- Not yet checked on a real Windows/Linux desktop: whether a console window flashes when
  the app starts `akhara.exe` (Dart's Process.start), window icon on Linux desktops.
- Signing + notarization (macOS), Windows installer, GitHub releases.
- Engine options are probed on request only; a changed `VariantPath` needs "Read options
  again" before `UCI_Variant` lists `akhara17sides`.
- Later: move list / PGN viewer of finished games, board flip, piece themes, opening
  file preview, tournament presets.

### (d) Next: an arena that is easy to use (owner, 2026-12-26)

The owner wants the arena as friendly as possible. Agreed order: 1-3 first (they answer a
real trap, below), then 4 and 5 for new users (1-5 done), the rest after. The app's look stays an exact
copy of Maharajah_ui, and every new text is in all 16 languages (`ui/l10n/*.arb`).

The trap: `UCI_Chess960` left on for Maharajah in ordinary chess. It read `e8g8` as no
castling, moved for the other side, and lost 30 games of 30 by "illegal move: e8a8".

1. **Akhara tells engines the game itself: DONE 2026-12-26.** `UCI_Chess960` is sent from
   `Rules::chess960` (`Engine::start`), whatever the user set; the engine editor hides it.
   `UCI_Variant` / `VariantPath`: the app sends them (`TournamentSetup.engineFields`) unless the
   user set them; the CLI does not. An engine that does not offer the game, is set to another
   one or lacks `UCI_Chess960` is warned of before the first game (`check_game`,
   `sources/Tournament.cpp`). Not warned of: an engine that lists no games at all (Stockfish
   set to play xiangqi): Pikafish and Maharajah's maharajahd look the same; step 3 stops it.
2. **How a game ended, in the user's language: DONE 2026-12-26.** Who did what and, for an
   engine's own failure, a likely cause, from the `termination` code
   (`ui/lib/views/components/live_view/game_ending.dart`). What an engine or the referee
   says itself (`detail` of a crash, of a variant's rule) stays as it is, in English.
3. **Hold after repeated failures: DONE 2026-12-26.** In the core: the `warning` event and
   `--hold-on-trouble` (docs/PROTOCOL.md), which the app always passes; the live page asks, Resume or
   Stop answers. Two games running by an illegal move, a crash or a false claim, asked once
   per engine; a loss on time is not counted. The CLI without `--json` only prints the warning.
4. **Add an engine in one step: DONE 2026-12-26.** Add engine opens the file picker;
   `identifyEngine` (`ui/lib/core/akhara_process.dart`) asks the program over UCI and xboard at
   once, UCI wins if it speaks both, and the name and options come with the answer. The
   editor's Choose… does the same. A program that does not answer stays in the list with the
   error shown, its command open to edit (`java -jar …`).
5. **First run without an empty screen: DONE 2026-12-26.** Akhara Sparring is bundled beside
   the CLI on all three systems. Its command in the settings is only `akhara_sparring`
   (`EngineEntry.builtIn`), found at every start, since an AppImage moves. A first run has it
   twice (full strength, depth 4), both selected. "Try it" in the main menu, until the user has
   an engine of their own, plays two short games (about 15 s) and leaves the setup alone.
6. **Ready-made modes: DONE 2026-12-26.** Quick match (2 rounds), exact comparison (100
   rounds, about ±40 Elo), new version (SPRT, up to 5000 rounds): `TournamentMode` in
   `ui/lib/core/settings.dart`. A mode is not saved: it is read back from the settings it sets,
   so none is marked once one of them is changed; time control, games at once and the choice
   of openings are free. Adjudication, SPRT bounds, event, time margin and PGN are under
   "Advanced", which starts open for older settings that are no mode. A first run is a quick
   match.
7. **Built-in openings: DONE 2026-12-26.** `--openings builtin:NAME` (`referee/sources/Book.cpp`):
   `chess`, 144 lines of ordinary theory, all within ±0.9 by Fairy-Stockfish at a short search;
   `base17`, 100 armies both sides share, +0.04 to +0.34 by Akhara Sparring; `chess960`, all
   960. In the app the book follows the game; other games have none, and the page says so.
8. **Check before the start, and an estimate: DONE 2026-12-26.** What akhara would refuse
   keeps Start off (`AppController.checkSetup`) and is marked at its field: the time control
   (an engine's own too), the seed, a missing openings file, the SPRT bounds. The number of
   games and about how long they take stand under the time control (`TournamentSetup.estimate`):
   an engine is taken to spend 0.85 of the clock it gets for 60 moves (67 games of
   Fairy-Stockfish and Maharajah: 0.70 to 0.92); with SPRT it is the upper bound. Engines
   that ignore the clock are not foreseen.
9. **Tournament history: DONE 2026-12-26.** `ui/lib/core/history.dart`: a folder per tournament
   in `history/` beside settings.json, with `tournament.json` (engines, settings, standings,
   SPRT, how it ended) and `games.pgn`, both written after every game; a tournament without a
   finished game leaves nothing. One the app did not see the end of is shown as interrupted.
   History in the main menu lists them (`ui/lib/views/history_view.dart`), saves the PGN and
   removes. Nothing is removed by itself. Not there: replaying a kept game on the board.

Found in the code review of 2026-12-26:

- **Stop does not wait for the move being thought about: DONE 2026-12-26.** On cancel the
  engine gets UCI `stop` (xboard `?`), its answer is dropped and the game counts nowhere;
  0.5 s without an answer, or a handshake under way, and it is killed
  (`Engine::set_cancel`, `Engine::abandon`). After the user's own stop the app shows no
  error however akhara ends (`TournamentRun.stop`), and the history says "stopped".
- **An engine is killed with all it started: DONE 2026-12-26.** POSIX: a process group
  per engine; since the terminal's Ctrl-C no longer reaches the
  engines, akhara kills them itself on SIGINT, SIGTERM, SIGHUP, SIGQUIT
  (`kill_engines_on_signals`). Not reached: a process that leaves the group (`setsid`), and
  any engine busy when akhara itself gets SIGKILL. Windows: a Job Object per engine with
  KILL_ON_JOB_CLOSE; it compiles and the engines play in CI (windows-2025), but nothing has
  checked there that a wrapped engine dies: the core's wrapper tests are POSIX only.
  `new_features` (docs/FULL_TEST.md) checks it with a .cmd wrapper, not yet run on Windows.
- **Integration tests of (d): DONE 2026-12-26**, `ui/integration_test/new_features_test.dart`,
  part of `tools/full_test.sh`, which also plays in the CLI the three lab scenarios the app
  cannot.

- **Long tournaments in the app: DONE 2026-12-26.** A finished game is packed (zlib; moves,
  FENs and PGN, `LiveGame.finish`) and only the last one looked at stays unpacked. The narrow
  live page's list of games builds only the rows in sight and scrolls inside its card.
- **A PGN file that cannot be written: DONE 2026-12-26.** `PgnFile` (`Tournament.cpp`) keeps
  the unwritten games, never leaves half a game in the file, tries again after every game and
  says so: warnings `pgn_unwritten` (holds with `--hold-on-trouble`) and `pgn_incomplete`.
  Tested on POSIX with a file size limit, not on Windows.
- **One ranking: DONE 2026-12-26.** CLI (`ranked`) and app (`Standing.ranked`): score
  percentage, then points, then the given order; engines without a game last.
- **Nodes per move: DONE 2026-12-26.** `--tc nodes=N` or an engine's own `tc=nodes=N`, UCI only;
  in the app "Nodes per move" beside "Clock". No clock and no time forfeit; an engine silent
  for 60 s + 10 ms per node (1 h at most) or reporting far more nodes than allowed fails. The
  app gives no time estimate then. An engine must be repeatable itself (one thread).

### (e) Later

- xboard (CECP) — DONE 2026-12-04 (`sources/Xboard.cpp`, `proto=xboard`, `variant=`; the
  app's engine editor has Protocol and Variant, the docs a Protocols chapter listing both
  protocols' commands). An engine that sends no feature within 2 s is asked `uci`: with
  `uciok` it does not speak xboard and fails to start (a UCI engine set to xboard used to
  pass as protocol 1 and hang the tournament), with none in 2 s more it is protocol 1
  (since 2026-12-12, for MicroChess): no options, no `setboard` (the variant's start position
  only), not kept in `force` mode: it answers the opponent's move itself, `go` only starts
  the game, and `a7a8` without a letter promotes to a queen. Every engine of a tournament
  speaks the same protocol (referee and app check it before the first game). A protocol 2
  engine stays in force mode: `new`/`variant`/`force`/`post`/`easy`, at its first move
  `level` + `setboard` (not for the orthodox start), then `force`, the unseen moves
  (`usermove`, SAN after `san=1`),
  `time`/`otim` (centiseconds), `go`; waits for `move` (coordinates, O-O, SAN translated).
  `resign` = `resignation`; a result claimed instead of a move = `false_claim` (FSF claimed
  draws in variant K v K that the referee played on), unless every legal move reaches
  that result at once (`Rules::forced_end`). Checked: FSF over xboard vs FSF over
  UCI, 40 games of armies.fen at 3+0, even. FSF reads `level`'s increment as an integer, so
  0.05 s increments reach it as 0 (it then plays faster than over UCI).
- MicroChess (xboard protocol 1) in the lab and the full test (2026-12-12):
  `variant_engines/chess_xboard1`. Always built from source: its repository has no licence,
  so `lab-engines` cannot carry the binary. It gives no scores; a move without one keeps
  the last share in the evaluation graph (`LiveGame.whiteShares`), so the line is the
  opponent's view, and there is none when no engine gives scores.
- Letter to H.G. Muller (chessvariants.com, maintains XBoard/WinBoard) once Akhara can be
  shown: XBetza for the variant pawn, his letters for the nine pieces, KingSlayer/Fairy-Max
  in Akhara. Owner writes it; no claims beyond what the owner knows.
- Announce: Muller thread, TalkChess, r/ComputerChess, r/MaharajahChess, maharajah.one.
- **SPRT: a second test and an explanation in the app** (owner, 2026-12-22; promised on Reddit,
  where the owner answered which SPRT Akhara uses). To do in a session of its own in this repo.
  - Now (`sprt_status`, `sources/Tournament.cpp`): generalized SPRT with maximum-likelihood
    W/D/L distributions (Van den Bergh, as fishtest), trinomial, logistic Elo bounds,
    defaults `elo0=0 elo1=5`, α = β = 0.05 (LLR bounds ±2.94).
  - Add **pentanomial GSPRT over game pairs** (fishtest, OpenBench, MaharajahCXX
    `tools/match.py`): `make_schedule` already plays every opening twice with colours
    swapped, so a pair's score (0, ½, 1, 1½, 2) is known; the same MLE method over five cells
    instead of three. Decides sooner and more accurately (it sees that some openings favour
    one side). A pair still running at the decision counts once both games end; a pair cut
    short (engine failure, Stop) needs a rule (count its game trinomially, or drop it).
    Choice in CLI and UI (`--sprt ... model=pentanomial|trinomial`); pentanomial the default
    once tested.
  - Maybe: **normalized Elo** bounds (fishtest since 2020), `model=normalized`, whose bounds
    mean the same at any draw rate.
  - Presets in the UI: done 2026-12-25, "Gain" [0, 5] and "No regression" [-5, 0]
    (`SprtPreset`; only the bounds, alpha and beta stay as they are).
  - **Explanation in the app: done 2026-12-25**, the guide's Terms page
    (`ui/lib/views/components/onboarding_view/terms_reference.dart`, all 16 languages): SPRT,
    H0/H1, elo0/elo1, alpha/beta, LLR and the rounds, then Elo and its error, the tournament's
    words, the engines' and the chess rules. Its strings went straight into `ui/l10n/*.arb`:
    `tool/akhara_strings.py` lacks the keys added since the guide and stops on them. To add
    once both exist: trinomial vs pentanomial.
  - Tests: LLR against fishtest's reference numbers for a few W/D/L and pentanomial counts.

## Working rules carried over from the Maharajah project

- Every bug gets a regression test that fails without the fix.
- Commit trailer `Co-Authored-By: Claude …` is kept. No CLAUDE.md / agent guides in the repo.
- Push only when the owner asks. Docs are dense and current-state, written for the next
  session.
- Manual cmake on macOS: `env -u CFLAGS -u CXXFLAGS -u CPPFLAGS cmake …` (Homebrew flags clash).
