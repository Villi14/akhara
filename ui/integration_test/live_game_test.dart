// Real games in the real app window: Maharajah against Fairy-Stockfish through akhara,
// played move by move on the board while you watch.
//
//   cd ui && flutter test integration_test -d macos
//
// The test opens the app as a user would: main menu → Tournament → Start. "a whole
// tournament" waits until akhara has played every game and checks the result, the
// standings and that Stop is off; "Stop" starts a long tournament, presses Stop after a
// few moves and checks that akhara stopped.
//
// Engines are found as the lab finds them (lab/lib/workspace.dart): MaharajahCXX and the
// Maharajah monorepo next to Akhara, or AKHARA_BIN, AKHARA_LAB_MAHARAJAH, AKHARA_LAB_FSF.
// The time control and the move limit can be changed for a slower or faster game:
//
//   flutter test integration_test -d macos --dart-define=LIVE_TC=20+0.2 --dart-define=LIVE_MAXMOVES=80
//
// LIVE_FEN starts every game from a position of the Maharajah game (as an openings file
// would), e.g. White's Maharajah army against an orthodox Black (lab/suites/variants.json):
//
//   --dart-define="LIVE_FEN=rnbqkbnr/pppppppp/8/8/8/3P4/PPPPPPPP/RNBMKBN1 w kq - 0 1 V a2b2c2d2e2f2g2h2"
//
// LIVE_FSF=variant gives Fairy-Stockfish lab/fsf/akhara_lab.ini instead of
// referee/fsf/akhara17.ini: it may then promote to A, C, M and read such promotions, as
// a game where both sides are variant needs (lab/fsf/akhara_lab.ini says why there are
// two files). Both armies, promotion to A, C, M on both sides:
//
//   --dart-define=LIVE_FSF=variant
//   "--dart-define=LIVE_FEN=rnackan1/pppppppp/8/8/8/3P4/PPPPPPPP/RNBMKBN1 w - - 0 1 Vv a2b2c2d2e2f2g2h2a7b7c7d7e7f7g7h7"

import 'dart:ui' show Locale;

import 'package:akhara_ui/core/settings.dart';
import 'package:akhara_ui/l10n/app_localizations.dart';
import 'package:akhara_ui/model/app_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';

import 'support/live_app.dart';

const _tc = String.fromEnvironment('LIVE_TC', defaultValue: '5+0.1');
const _maxMoves = int.fromEnvironment('LIVE_MAXMOVES', defaultValue: 60);
const _fen = String.fromEnvironment('LIVE_FEN');
const _fsfVariant = String.fromEnvironment('LIVE_FSF') == 'variant';

const _terminations = {
  'checkmate',
  'stalemate',
  'repetition',
  'fifty_moves',
  'insufficient_material',
  'max_moves',
};

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  // every frame drawn as it happens, so the game is seen move by move
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  final engines = Engines.find();
  final l10n = lookupAppLocalizations(const Locale('en'));

  testWidgets(
    'a whole tournament',
    (tester) async {
      final app = await _open(tester, engines, rounds: 1);
      await startFromMenu(tester, l10n);

      final live = app.live!;
      await waitFor(tester, () => live.running.values.any((g) => g.moves.isNotEmpty), 'the first move');
      expect(statusLine(l10n.statusRunning, l10n, live.finished.length, live.totalGames), findsOneWidget);
      final first = live.running.values.first;
      // the move list: the number and the move are apart ("1." · "d4" and its score)
      expect(find.text('1.'), findsOneWidget);
      expect(find.text(first.moves.first.san), findsOneWidget);

      await waitFor(tester, () => live.done, 'the end of the tournament', minutes: 15);
      await waitFor(tester, () => !app.running, 'akhara to exit');
      await tester.pump();

      expect(live.error, isNull);
      expect(live.cancelled, isFalse);
      expect(live.totalGames, greaterThan(0));
      expect(live.finished, hasLength(live.totalGames));
      for (final game in live.finished) {
        final end = game.finished!;
        expect(_terminations, contains(end.termination), reason: 'game ${game.number}: ${end.reason}');
        expect(game.moves, isNotEmpty);
        expect(game.pgn, contains('[Result "${end.result}"]'));
      }
      expect(live.standings.map((s) => s.name).toSet(), {'Maharajah', 'Fairy-Stockfish'});
      final points = live.standings.fold<double>(0, (sum, s) => sum + s.points);
      expect(points, live.totalGames.toDouble());
      expect(statusLine(l10n.statusFinished, l10n, live.finished.length, live.totalGames), findsOneWidget);
      await scrollTo(tester, l10n.stop);
      expect(button(tester, l10n.stop).onPressed, isNull);
      expect(button(tester, l10n.savePgn).onPressed, isNotNull);
      await linger(tester);
    },
    timeout: const Timeout(Duration(minutes: 20)),
  );

  testWidgets(
    'Stop',
    (tester) async {
      final app = await _open(tester, engines, rounds: 50);
      await startFromMenu(tester, l10n);

      final live = app.live!;
      await waitFor(tester, () => live.running.values.any((g) => g.moves.length >= 6), 'six moves');
      await scrollTo(tester, l10n.stop);
      expect(button(tester, l10n.stop).onPressed, isNotNull);
      await tester.tap(find.widgetWithText(RoundedButton, l10n.stop));

      await waitFor(tester, () => live.done && !app.running, 'akhara to stop');
      await tester.pump();
      expect(live.cancelled, isTrue);
      expect(live.error, isNull);
      expect(live.finished.length, lessThan(live.totalGames));
      await scrollTo(tester, l10n.stop);
      expect(statusLine(l10n.statusStopped, l10n, live.finished.length, live.totalGames), findsOneWidget);
      expect(button(tester, l10n.stop).onPressed, isNull);
      await linger(tester);
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );
}

/// The app on a fresh settings file: the two engines, a round robin of [rounds].
Future<AppModel> _open(WidgetTester tester, Engines engines, {required int rounds}) => openApp(
  tester,
  engines,
  openingsFen: _fen,
  (openings) => AppSettings(
    akharaPath: engines.akhara,
    languageCode: 'en',
    engines: [engines.maharajahEntry(), engines.fsfEntry(lab: _fsfVariant)],
    tournament: TournamentSetup(
      rounds: rounds,
      tc: _tc,
      maxMoves: _maxMoves,
      openingsPath: openings,
      event: 'Akhara live test',
      selected: ['Maharajah', 'Fairy-Stockfish'],
    ),
  ),
);
