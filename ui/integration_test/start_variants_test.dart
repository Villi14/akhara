// Every way to start a tournament, in the real app window with real engines: the
// user's way (main menu → Tournament → Start), then the live screen must show the
// board with the game being played on it.
//
//   cd ui && flutter test integration_test/start_variants_test.dart -d macos
//
// Each variant: the live screen opens and stays (it does not flash back to the
// setup), the board shows the shown game's position with a piece on every occupied
// square, the moves come, no Flutter error, no text cut; a screenshot of the window goes to
// ui/build/live_screens/<variant>.png; then Stop, and akhara stops. About 2 minutes.
//
// The first variant is the setup as the app saves it on a new machine: no akhara
// path, so the app looks for akhara itself (it once found its own executable,
// Akhara.app/Contents/MacOS/Akhara, as "akhara" and opened a second window instead
// of a tournament).

import 'dart:io';
import 'dart:ui' show Locale, Offset, Size;

import 'package:akhara_ui/core/akhara_process.dart';
import 'package:akhara_ui/core/live_tournament.dart';
import 'package:akhara_ui/core/settings.dart';
import 'package:akhara_ui/l10n/app_localizations.dart';
import 'package:akhara_ui/model/app_model.dart';
import 'package:akhara_ui/views/components/board/fen_board.dart';
import 'package:akhara_ui/views/live_view.dart';
import 'package:akhara_ui/views/tournament_game_view.dart';
import 'package:akhara_ui/views/tournament_view.dart';
import 'package:flutter/rendering.dart' show RenderBox;
import 'package:flutter/widgets.dart' show Navigator, NavigatorState, Scrollable;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';

import '../test/support/clipped_text.dart';
import 'support/live_app.dart';

/// Maharajah's army for White against an orthodox Black (lab/suites/variants.json).
const _maharajahArmy = 'rnbqkbnr/pppppppp/8/8/8/3P4/PPPPPPPP/RNBMKBN1 w kq - 0 1 V a2b2c2d2e2f2g2h2';

/// Both armies variant: promotion to A, C, M on both sides (the lab's FSF file).
const _bothArmies = 'rnackan1/pppppppp/8/8/8/3P4/PPPPPPPP/RNBMKBN1 w - - 0 1 Vv a2b2c2d2e2f2g2h2a7b7c7d7e7f7g7h7';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  final engines = Engines.find();

  testWidgets(
    'saved setup: akhara found by the app, Fairy-Stockfish first, Ukrainian',
    (tester) async {
      final errors = collectFlutterErrors();
      final app = await openApp(
        tester,
        engines,
        (_) => AppSettings(
          // empty, as on a new machine: the app finds akhara itself
          languageCode: 'uk',
          engines: [engines.fsfEntry(), engines.maharajahEntry()],
          tournament: TournamentSetup(rounds: 4, tc: '10+0.1', event: 'Akhara', selected: ['Fairy-Stockfish', 'Maharajah']),
        ),
      );
      final found = app.akhara;
      expect(found, isNotNull);
      expect(isAppItself(found!), isFalse, reason: '$found is the app');
      expect(File(found).resolveSymbolicLinksSync(), File(engines.akhara).resolveSymbolicLinksSync());

      final l10n = _l10n('uk');
      await startFromMenu(tester, l10n);
      final live = await _playing(tester, app, errors);
      expect(live.engineNames, ['Fairy-Stockfish', 'Maharajah']);
      expect(live.running.values.first.white, 'Fairy-Stockfish');
      await _shoot(tester, engines, 'saved_setup_uk');
      await _stop(tester, app, l10n, errors);
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  testWidgets(
    'gauntlet of three, Maharajah first, its own time control, English',
    (tester) async {
      final errors = collectFlutterErrors();
      final app = await openApp(
        tester,
        engines,
        (_) => AppSettings(
          akharaPath: engines.akhara,
          languageCode: 'en',
          engines: [
            engines.maharajahEntry()..tc = '8+0.08',
            engines.fsfEntry(),
            engines.fsfEntry(name: 'Fairy-Stockfish 2'),
          ],
          tournament: TournamentSetup(
            format: TournamentFormat.gauntlet,
            rounds: 2,
            tc: '5+0.1',
            selected: ['Maharajah', 'Fairy-Stockfish', 'Fairy-Stockfish 2'],
          ),
        ),
      );
      final l10n = _l10n('en');
      await startFromMenu(tester, l10n);
      final live = await _playing(tester, app, errors);
      // the gauntlet engine plays every game
      for (final g in live.schedule) {
        expect([g.white, g.black], contains(0), reason: 'game ${g.game}');
      }
      final game = live.running.values.first;
      final maharajahTc = game.white == 'Maharajah' ? game.whiteTc : game.blackTc;
      expect(maharajahTc, '8+0.08');
      await _shoot(tester, engines, 'gauntlet_en');
      await _stop(tester, app, l10n, errors);
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  testWidgets(
    'two games at once: both boards, switched between',
    (tester) async {
      final errors = collectFlutterErrors();
      final app = await openApp(
        tester,
        engines,
        (_) => AppSettings(
          akharaPath: engines.akhara,
          languageCode: 'en',
          engines: [engines.maharajahEntry(), engines.fsfEntry(), engines.fsfEntry(name: 'Fairy-Stockfish 2')],
          tournament: TournamentSetup(
            rounds: 1,
            tc: '5+0.1',
            concurrency: 2,
            selected: ['Maharajah', 'Fairy-Stockfish', 'Fairy-Stockfish 2'],
          ),
        ),
      );
      final l10n = _l10n('en');
      await startFromMenu(tester, l10n);
      final live = app.live!;
      await waitFor(
        tester,
        () => live.running.length == 2 && live.running.values.every((g) => g.moves.length >= 2),
        'two games with moves',
      );
      final numbers = live.running.keys.toList()..sort();
      for (final n in numbers) {
        await tester.tap(find.text('#$n'));
        await tester.pump();
        final game = live.running[n];
        if (game == null) continue; // finished meanwhile
        _expectBoard(tester, game);
        expect(find.text(l10n.gameAndRound(n, game.round)), findsOneWidget);
      }
      _expectNoErrors(tester, errors);
      await _shoot(tester, engines, 'two_boards_en');
      await _stop(tester, app, l10n, errors);
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  testWidgets(
    'SPRT and adjudication, Arabic (right to left)',
    (tester) async {
      final errors = collectFlutterErrors();
      final app = await openApp(
        tester,
        engines,
        (_) => AppSettings(
          akharaPath: engines.akhara,
          languageCode: 'ar',
          engines: [engines.maharajahEntry(), engines.fsfEntry()],
          tournament: TournamentSetup(
            rounds: 10,
            tc: '5+0.1',
            sprt: true,
            drawMoveNumber: 30,
            drawMoveCount: 8,
            drawScore: 10,
            resignMoveCount: 3,
            resignScore: 600,
            selected: ['Maharajah', 'Fairy-Stockfish'],
          ),
        ),
      );
      final l10n = _l10n('ar');
      await startFromMenu(tester, l10n);
      await _playing(tester, app, errors);
      await _shoot(tester, engines, 'sprt_ar');
      await _stop(tester, app, l10n, errors);
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  testWidgets(
    "openings file: Maharajah's army, random order with a seed, PGN file",
    (tester) async {
      final errors = collectFlutterErrors();
      final pgn = File('${Directory.systemTemp.createTempSync('akhara_pgn_').path}/games.pgn');
      addTearDown(() => pgn.parent.deleteSync(recursive: true));
      final app = await openApp(
        tester,
        engines,
        openingsFen: _maharajahArmy,
        (openings) => AppSettings(
          akharaPath: engines.akhara,
          languageCode: 'en',
          engines: [engines.maharajahEntry(), engines.fsfEntry()],
          tournament: TournamentSetup(
            rounds: 2,
            tc: '5+0.1',
            maxMoves: 12,
            openingsPath: openings,
            randomOpenings: true,
            seed: '42',
            pgnPath: pgn.path,
            selected: ['Maharajah', 'Fairy-Stockfish'],
          ),
        ),
      );
      final l10n = _l10n('en');
      await startFromMenu(tester, l10n);
      final live = await _playing(tester, app, errors);
      expect(live.running.values.first.startFen, _maharajahArmy);
      expect(live.seed, 42);
      expect(find.text(l10n.seedValue(42)), findsOneWidget);
      // the Maharajah (M) is on the board
      expect(parseFenBoard(tester.widget<FenBoard>(find.byType(FenBoard)).fen), contains('M'));
      await _shoot(tester, engines, 'openings_maharajah_army_en');
      await waitFor(tester, () => live.finished.isNotEmpty, 'a finished game');
      await tester.pump();
      _expectBoardOrFinished(tester, live);
      await _stop(tester, app, l10n, errors);
      expect(pgn.readAsStringSync(), contains('[Event '));
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  testWidgets(
    "both armies: the lab's Fairy-Stockfish file",
    (tester) async {
      final errors = collectFlutterErrors();
      final app = await openApp(
        tester,
        engines,
        openingsFen: _bothArmies,
        (openings) => AppSettings(
          akharaPath: engines.akhara,
          languageCode: 'en',
          engines: [engines.maharajahEntry(), engines.fsfEntry(lab: true)],
          tournament: TournamentSetup(
            rounds: 1,
            tc: '5+0.1',
            openingsPath: openings,
            selected: ['Maharajah', 'Fairy-Stockfish'],
          ),
        ),
      );
      final l10n = _l10n('en');
      await startFromMenu(tester, l10n);
      final live = await _playing(tester, app, errors);
      expect(live.running.values.first.startFen, _bothArmies);
      await _shoot(tester, engines, 'both_armies_en');
      await _stop(tester, app, l10n, errors);
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  // Maharajah_ui's window, the smallest, and a full 1920x1200 screen, the largest text
  for (final (label, size) in [('1024x768', const Size(1024, 768)), ('1920x1200', const Size(1920, 1200))]) {
    testWidgets(
      '$label window: board and panel side by side, no text cut',
      (tester) async {
        tester.view.physicalSize = size * tester.view.devicePixelRatio;
        addTearDown(tester.view.resetPhysicalSize);
        final errors = collectFlutterErrors();
        final app = await openApp(
          tester,
          engines,
          (_) => AppSettings(
            akharaPath: engines.akhara,
            languageCode: 'uk',
            engines: [engines.maharajahEntry(), engines.fsfEntry()],
            tournament: TournamentSetup(rounds: 2, tc: '5+0.1', selected: ['Maharajah', 'Fairy-Stockfish']),
          ),
        );
        final l10n = _l10n('uk');
        expectNoClippedText(tester);
        await startFromMenu(tester, l10n);
        await _playing(tester, app, errors);
        final window = Offset.zero & size;
        final board = tester.getRect(find.byType(FenBoard));
        // the scrolling parts: the tournament's column, the move list, the finished games
        final parts = [
          for (final e in find.byType(Scrollable).evaluate())
            if (e.renderObject case final RenderBox box) box.localToGlobal(Offset.zero) & box.size,
        ];
        expect(board.width, greaterThan(size.height * 0.5), reason: 'the board is the main thing');
        expect(window.contains(board.topLeft) && window.contains(board.bottomRight - const Offset(1, 1)), isTrue);
        expect(
          parts.any((r) => r.left >= 0 && r.right <= board.left && r.top < board.bottom),
          isTrue,
          reason: 'the tournament beside the board, on the left',
        );
        expect(
          parts.any((r) => r.left >= board.right && r.right <= size.width && r.top < board.bottom),
          isTrue,
          reason: 'the game beside the board, on the right',
        );
        expectNoClippedText(tester);
        await _shoot(tester, engines, 'window_${label}_uk');
        await _stop(tester, app, l10n, errors);
        expectNoClippedText(tester);
      },
      timeout: const Timeout(Duration(minutes: 3)),
    );
  }

  testWidgets(
    'back to the setup while it runs, and in again by Live games',
    (tester) async {
      final errors = collectFlutterErrors();
      final app = await openApp(
        tester,
        engines,
        (_) => AppSettings(
          akharaPath: engines.akhara,
          languageCode: 'en',
          engines: [engines.maharajahEntry(), engines.fsfEntry()],
          tournament: TournamentSetup(rounds: 4, tc: '5+0.1', selected: ['Maharajah', 'Fairy-Stockfish']),
        ),
      );
      final l10n = _l10n('en');
      await startFromMenu(tester, l10n);
      final live = await _playing(tester, app, errors);
      tester.state<NavigatorState>(find.byType(Navigator)).pop();
      await tester.pumpAndSettle();
      // back to the setup's second step, Game settings, where Start tournament was
      expect(find.byType(TournamentGameView), findsOneWidget);
      expect(find.text(l10n.tournamentRunning), findsOneWidget);
      final moves = live.running.values.first.moves.length;
      await tester.tap(find.widgetWithText(RoundedButton, l10n.liveGames));
      await waitFor(tester, () => find.byType(LiveView).evaluate().isNotEmpty, 'the live screen again');
      await waitFor(tester, () => (live.running.values.firstOrNull?.moves.length ?? 0) > moves, 'more moves');
      await tester.pump();
      _expectBoardOrFinished(tester, live);
      await _shoot(tester, engines, 'back_and_in_en');
      await _stop(tester, app, l10n, errors);
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  testWidgets(
    "an engine that cannot start: the live screen says why",
    (tester) async {
      final errors = collectFlutterErrors();
      final app = await openApp(
        tester,
        engines,
        (_) => AppSettings(
          akharaPath: engines.akhara,
          languageCode: 'en',
          engines: [engines.maharajahEntry(), EngineEntry(name: 'Broken', command: '/nonexistent/engine')],
          tournament: TournamentSetup(rounds: 1, tc: '5+0.1', selected: ['Maharajah', 'Broken']),
        ),
      );
      final l10n = _l10n('en');
      await startFromMenu(tester, l10n);
      final live = app.live!;
      await waitFor(tester, () => live.done && !app.running, 'akhara to give up');
      await tester.pump();
      expect(find.byType(LiveView), findsOneWidget, reason: 'the live screen stays');
      expect(live.error, contains('/nonexistent/engine'));
      expect(find.text(live.error!), findsOneWidget);
      expect(find.textContaining(l10n.statusFailed), findsOneWidget);
      _expectNoErrors(tester, errors);
      await _shoot(tester, engines, 'engine_cannot_start_en');
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );
}

AppLocalizations _l10n(String code) => lookupAppLocalizations(Locale(code));

/// Waits for the live screen to show a game with a few moves, and checks it.
Future<LiveTournament> _playing(WidgetTester tester, AppModel app, List<String> errors) async {
  final live = app.live!;
  await waitFor(
    tester,
    () => live.error != null || live.running.values.any((g) => g.moves.length >= 3),
    'three moves',
  );
  expect(live.error, isNull);
  await tester.pump();
  expect(find.byType(LiveView), findsOneWidget, reason: 'the live screen stays');
  expect(find.byType(TournamentView), findsNothing, reason: 'the setup is behind it');
  _expectBoardOrFinished(tester, live);
  _expectNoErrors(tester, errors);
  expectNoClippedText(tester);
  return live;
}

/// The board shows the game on it as it stands: its position, a piece on every
/// occupied square.
void _expectBoard(WidgetTester tester, LiveGame game) {
  final board = tester.widget<FenBoard>(find.byType(FenBoard));
  expect(board.fen, game.fen, reason: 'game ${game.number} on the board');
  final occupied = parseFenBoard(game.fen).whereType<String>().length;
  final pictures = find.descendant(of: find.byType(FenBoard), matching: find.byType(SvgPicture));
  expect(pictures.evaluate().length, occupied, reason: 'every piece drawn');
}

/// The shown game (the lowest running one, or the last finished) is on the board.
void _expectBoardOrFinished(WidgetTester tester, LiveTournament live) {
  final running = live.running.values.toList()..sort((a, b) => a.number.compareTo(b.number));
  final shown = running.firstOrNull ?? live.finished.last;
  _expectBoard(tester, shown);
}

void _expectNoErrors(WidgetTester tester, List<String> errors) {
  expect(tester.takeException(), isNull);
  expect(errors, isEmpty, reason: errors.take(3).join('\n---\n'));
}

Future<void> _shoot(WidgetTester tester, Engines engines, String name) async {
  final file = await screenshot(tester, engines, name);
  // ignore: avoid_print
  print('screenshot: ${file.path}');
}

/// Stop on the live screen, then akhara stops and the screen says so.
Future<void> _stop(WidgetTester tester, AppModel app, AppLocalizations l10n, List<String> errors) async {
  final live = app.live!;
  if (!live.done) {
    await scrollTo(tester, l10n.stop);
    expect(button(tester, l10n.stop).onPressed, isNotNull);
    await tester.tap(find.widgetWithText(RoundedButton, l10n.stop));
  }
  await waitFor(tester, () => live.done && !app.running, 'akhara to stop');
  await tester.pump();
  expect(live.error, isNull);
  await scrollTo(tester, l10n.stop);
  expect(button(tester, l10n.stop).onPressed, isNull);
  _expectNoErrors(tester, errors);
  await linger(tester, seconds: 1);
}
