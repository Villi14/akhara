// What came with "an arena that is easy to use" (docs/PLAN.md, (d)), in the real app
// window with real engines, the user's way:
//
//   cd ui && flutter test integration_test/new_features_test.dart -d macos
//
// Stop while an engine thinks at a long time control, and what the history says of it; an
// engine behind a wrapper script is gone after Stop; "Try it" on a first run; a quick match
// from the built-in openings; an engine that keeps failing, and Resume; engines added by
// their program alone; the other modes and the estimate.
//
// The engines that must misbehave are the referee's fake engine (referee/build).

import 'dart:io';
import 'dart:ui' show Locale;

import 'package:akhara_ui/core/history.dart';
import 'package:akhara_ui/core/live_tournament.dart';
import 'package:akhara_ui/core/protocol.dart';
import 'package:akhara_ui/core/settings.dart';
import 'package:akhara_ui/l10n/app_localizations.dart';
import 'package:akhara_ui/model/app_model.dart';
import 'package:akhara_ui/views/engines_view.dart';
import 'package:akhara_ui/views/history_view.dart';
import 'package:akhara_ui/views/live_view.dart';
import 'package:akhara_ui/views/main_menu_view.dart';
import 'package:file_selector_platform_interface/file_selector_platform_interface.dart';
import 'package:flutter/widgets.dart' show Navigator, NavigatorState, Scrollable, SizedBox;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';

import 'support/live_app.dart';

/// The orthodox start position.
const _orthodox = 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  final engines = Engines.find();
  final l10n = lookupAppLocalizations(const Locale('en'));
  final exe = Platform.isWindows ? '.exe' : '';
  final fake = File('${engines.repo}/referee/build/akhara_fake_engine$exe');

  testWidgets(
    'Stop at a long time control: at once, no error, "Stopped" in the history',
    (tester) async {
      final errors = collectFlutterErrors();
      final app = await openApp(
        tester,
        engines,
        (_) => AppSettings(
          akharaPath: engines.akhara,
          languageCode: 'en',
          // the first pair plays its two games fast (a tournament without a finished game
          // is not kept), then comes the one with an hour
          engines: [
            engines.maharajahEntry(),
            engines.fsfEntry(),
            engines.fsfEntry(name: 'Slow')..tc = '3600+0',
          ],
          tournament: TournamentSetup(
            rounds: 1,
            tc: '2+0.05',
            timeMarginMs: 500,
            maxMoves: 10,
            selected: ['Maharajah', 'Fairy-Stockfish', 'Slow'],
          ),
        ),
      );
      await startFromMenu(tester, l10n);
      final live = app.live!;
      await waitFor(
        tester,
        () =>
            live.finished.isNotEmpty &&
            live.running.values.any((g) => _thinking(g) == 'Slow' && _thinkingFor(g) > const Duration(seconds: 3)),
        'long think of the slow engine',
      );
      final clock = Stopwatch()..start();
      await _pressStop(tester, app, l10n);
      expect(clock.elapsed, lessThan(const Duration(seconds: 10)));
      expect((live.error, live.cancelled), (null, true));
      expect(statusLine(l10n.statusStopped, l10n, live.finished.length, live.totalGames), findsOneWidget);

      final record = await _onlyRecord(tester, app);
      expect((record.status, record.error), (TournamentStatus.stopped, ''));
      expect((record.games, record.totalGames), (live.finished.length, live.totalGames));
      await _openHistory(tester, l10n);
      expect(find.textContaining(' · ${l10n.statusStopped} · ${record.games}/${record.totalGames}'), findsOneWidget);
      expect(find.text(l10n.statusFailed), findsNothing);
      _expectNoErrors(tester, errors);
      await linger(tester);
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );

  testWidgets(
    'an engine behind a wrapper script is gone after Stop',
    (tester) async {
      final errors = collectFlutterErrors();
      // a program name of its own, to find its process by
      final dir = Directory.systemTemp.createTempSync('akhara_wrapped_');
      final name = 'akhara_wrapped_$pid$exe';
      final engine = await fake.copy('${dir.path}/$name');
      addTearDown(() async {
        // a failed test must not leave it running
        for (final id in await _processes(name)) {
          Process.killPid(id, ProcessSignal.sigkill);
        }
        await Future<void>.delayed(const Duration(milliseconds: 300));
        dir.deleteSync(recursive: true);
      });
      final File wrapper;
      final String command;
      // the script waits for its engine, which never answers "go" and hears no "stop"
      if (Platform.isWindows) {
        wrapper = File('${dir.path}/engine.cmd')..writeAsStringSync('@"%~dp0$name" --hang-at 1\r\n');
        command = quoteCommandWord(wrapper.path);
      } else {
        wrapper = File('${dir.path}/engine.sh')
          ..writeAsStringSync('#!/bin/sh\n"${engine.path}" --hang-at 1\nexit \$?\n');
        command = '/bin/sh ${quoteCommandWord(wrapper.path)}';
      }
      final app = await openApp(
        tester,
        engines,
        (_) => AppSettings(
          akharaPath: engines.akhara,
          languageCode: 'en',
          engines: [EngineEntry(name: 'Wrapped', command: command), engines.fsfEntry()],
          tournament: TournamentSetup(rounds: 1, tc: '600+0', selected: ['Wrapped', 'Fairy-Stockfish']),
        ),
      );
      await startFromMenu(tester, l10n);
      final live = app.live!;
      await waitFor(
        tester,
        () => live.running.values.any((g) => _thinking(g) == 'Wrapped' && _thinkingFor(g) > const Duration(seconds: 1)),
        'think of the wrapped engine',
      );
      expect(await _processes(name), hasLength(1));
      await _pressStop(tester, app, l10n);
      expect((live.error, live.cancelled), (null, true));
      var left = await _processes(name);
      for (var i = 0; i < 20 && left.isNotEmpty; ++i) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
        left = await _processes(name);
      }
      expect(left, isEmpty, reason: 'the engine outlived its wrapper');
      _expectNoErrors(tester, errors);
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  testWidgets(
    'Try it on a first run: two games of Akhara Sparring, kept in the history',
    (tester) async {
      final errors = collectFlutterErrors();
      // the settings of a new machine: no file yet
      final none = File('${Directory.systemTemp.path}/akhara_no_settings_$pid.json');
      expect(none.existsSync(), isFalse);
      final first = await AppSettings.load(none);
      final app = await openApp(
        tester,
        engines,
        (_) => first
          ..akharaPath = engines.akhara
          ..languageCode = 'en',
      );
      final setup = app.settings.tournament.toJson().toString();
      await tester.tap(find.text(l10n.tryIt));
      await waitFor(tester, () => find.byType(LiveView).evaluate().isNotEmpty, 'the live screen');
      final live = app.live!;
      await waitFor(tester, () => live.done && !app.running, 'the end of the two games', minutes: 3);
      await tester.pump();
      expect((live.error, live.cancelled, live.warnings.length), (null, false, 0));
      expect((live.finished.length, live.totalGames), (2, 2));
      expect(live.engineNames.first, 'Akhara Sparring');
      expect(statusLine(l10n.statusFinished, l10n, 2, 2), findsOneWidget);
      expect(app.settings.tournament.toJson().toString(), setup, reason: "the user's own setup stays");

      final record = await _onlyRecord(tester, app);
      expect((record.status, record.games), (TournamentStatus.finished, 2));
      expect('[Event '.allMatches(app.history.pgn(record).readAsStringSync()), hasLength(2));
      await _openHistory(tester, l10n);
      expect(find.textContaining(' · ${l10n.statusFinished} · 2/2'), findsOneWidget);
      _expectNoErrors(tester, errors);
      await linger(tester);
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );

  testWidgets(
    'Quick match from the built-in openings, both chosen in the game settings',
    (tester) async {
      final errors = collectFlutterErrors();
      final app = await openApp(
        tester,
        engines,
        (_) => AppSettings(
          akharaPath: engines.akhara,
          languageCode: 'en',
          engines: [engines.maharajahEntry(), engines.fsfEntry()],
          tournament: TournamentSetup(
            rounds: 7,
            tc: '1+0.05',
            timeMarginMs: 500,
            openings: OpeningsChoice.pieces17,
            selected: ['Maharajah', 'Fairy-Stockfish'],
          ),
        ),
      );
      final t = app.settings.tournament;
      await tester.tap(find.widgetWithText(RoundedButton, l10n.tournament));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(RoundedButton, l10n.next));
      await tester.pumpAndSettle();
      expect(t.mode, isNull);
      await _tapText(tester, l10n.modeQuick);
      expect((t.mode, t.rounds), (TournamentMode.quick, 2));
      // the row opens a dialog with the choices
      await _tapText(tester, l10n.openingsPieces17);
      await tester.tap(find.widgetWithText(RoundedButton, l10n.openingsBuiltIn));
      await tester.pumpAndSettle();
      expect(t.openings, OpeningsChoice.book);
      await tester.tap(find.widgetWithText(RoundedButton, l10n.startTournament));
      await waitFor(tester, () => find.byType(LiveView).evaluate().isNotEmpty, 'the live screen');

      final live = app.live!;
      await waitFor(tester, () => live.done && !app.running, 'the end of the match', minutes: 4);
      await tester.pump();
      expect((live.error, live.cancelled), (null, false));
      expect((live.finished.length, live.totalGames), (4, 4));
      final fens = [for (final g in live.schedule) g.fen];
      expect((fens[0], fens[2]), (fens[1], fens[3]), reason: 'each opening twice, colours swapped');
      expect(fens.toSet(), hasLength(2));
      expect(fens.where((f) => f.startsWith(_orthodox)), isEmpty);
      for (final game in live.finished) {
        final end = game.finished!;
        expect(['illegal_move', 'engine_failure', 'false_claim'], isNot(contains(end.termination)), reason: end.detail);
      }
      expect((await _onlyRecord(tester, app)).openings, 'builtin:chess');
      _expectNoErrors(tester, errors);
      await linger(tester);
    },
    timeout: const Timeout(Duration(minutes: 6)),
  );

  testWidgets(
    'an engine that keeps failing: the question, Resume, and the rest of the games',
    (tester) async {
      final errors = collectFlutterErrors();
      final app = await openApp(
        tester,
        engines,
        (_) => AppSettings(
          akharaPath: engines.akhara,
          languageCode: 'en',
          engines: [
            engines.fsfEntry(),
            EngineEntry(name: 'Failing', command: '${quoteCommandWord(fake.path)} --illegal-at 1'),
          ],
          tournament: TournamentSetup(rounds: 2, tc: '2+0.05', selected: ['Fairy-Stockfish', 'Failing']),
        ),
      );
      await startFromMenu(tester, l10n);
      final live = app.live!;
      await waitFor(tester, () => app.paused, 'the question');
      await linger(tester, seconds: 1); // the live page never settles
      final warning = live.warnings.single;
      expect((warning.kind, warning.engine), (EngineWarningKind.repeatedFailures, 'Failing'));
      expect(find.text(l10n.warnHeld), findsOneWidget);
      expect(find.textContaining('Failing made an illegal move'), findsAtLeastNWidgets(1));
      await linger(tester, seconds: 1);
      expect(live.finished, hasLength(2), reason: 'no game before the answer');

      await scrollTo(tester, l10n.resumeTournament);
      await tester.tap(find.widgetWithText(RoundedButton, l10n.resumeTournament));
      await waitFor(tester, () => live.done && !app.running, 'the end of the tournament');
      await tester.pump();
      expect((live.error, live.cancelled, live.finished.length), (null, false, 4));
      expect(find.text(l10n.warnHeld), findsNothing);
      expect(live.standings.firstWhere((s) => s.name == 'Failing').losses, 4);
      expect((await _onlyRecord(tester, app)).status, TournamentStatus.finished);
      _expectNoErrors(tester, errors);
      await linger(tester);
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  testWidgets(
    'Add engine: a program tells its protocol, name and options, and plays',
    (tester) async {
      final errors = collectFlutterErrors();
      final picker = _Picker(engines.maharajah);
      final platform = FileSelectorPlatform.instance;
      FileSelectorPlatform.instance = picker;
      addTearDown(() => FileSelectorPlatform.instance = platform);
      final app = await openApp(
        tester,
        engines,
        (_) => AppSettings(
          akharaPath: engines.akhara,
          languageCode: 'en',
          tournament: TournamentSetup(rounds: 1, tc: '1+0.05', timeMarginMs: 500, maxMoves: 6),
        ),
      );
      await tester.tap(find.widgetWithText(RoundedButton, l10n.engines));
      await tester.pumpAndSettle();
      expect(find.byType(EnginesView), findsOneWidget);
      for (final (i, program) in [engines.maharajah, engines.fsf].indexed) {
        picker.path = program;
        await tester.ensureVisible(find.text(l10n.addEngine));
        await tester.tap(find.text(l10n.addEngine));
        await waitFor(
          tester,
          () => app.settings.engines.length == i + 1 && !app.isReading(app.settings.engines.last),
          'the answer of $program',
        );
        final added = app.settings.engines.last;
        expect(added.protocol, 'uci');
        expect(added.advertised, isNotEmpty);
        expect(find.text(added.name), findsAtLeastNWidgets(1));
      }
      final [maharajah, fsf] = app.settings.engines;
      expect(maharajah.name, contains('Maharajah'));
      expect(fsf.name, contains('Fairy-Stockfish'));
      app.settings.tournament.selected = [maharajah.name, fsf.name];
      tester.state<NavigatorState>(find.byType(Navigator)).popUntil((route) => route.isFirst);
      await tester.pumpAndSettle();
      expect(find.text(l10n.tryIt), findsNothing, reason: 'the user has engines now');
      await startFromMenu(tester, l10n);
      final live = app.live!;
      await waitFor(tester, () => live.done && !app.running, 'the end of the tournament');
      expect((live.error, live.finished.length), (null, 2));
      expect(live.engineNames, [maharajah.name, fsf.name]);
      _expectNoErrors(tester, errors);
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  testWidgets(
    'the other modes: the number of games they plan, and an SPRT match that starts',
    (tester) async {
      final errors = collectFlutterErrors();
      final app = await openApp(
        tester,
        engines,
        (_) => AppSettings(
          akharaPath: engines.akhara,
          languageCode: 'en',
          engines: [engines.maharajahEntry(), engines.fsfEntry()],
          tournament: TournamentSetup(tc: '1+0.05', timeMarginMs: 500, selected: ['Maharajah', 'Fairy-Stockfish']),
        ),
      );
      final t = app.settings.tournament;
      await tester.tap(find.widgetWithText(RoundedButton, l10n.tournament));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(RoundedButton, l10n.next));
      await tester.pumpAndSettle();
      await _tapText(tester, l10n.modeExact);
      expect((t.mode, t.rounds, t.sprt), (TournamentMode.exact, 100, false));
      expect(find.textContaining('Games: 200 · about '), findsOneWidget);
      await _tapText(tester, l10n.modeNewVersion);
      expect((t.mode, t.rounds, t.sprt), (TournamentMode.newVersion, 5000, true));
      expect(find.textContaining('Games: up to 10000 · at most about '), findsOneWidget);
      await tester.tap(find.widgetWithText(RoundedButton, l10n.startTournament));
      await waitFor(tester, () => find.byType(LiveView).evaluate().isNotEmpty, 'the live screen');
      final live = app.live!;
      await waitFor(tester, () => live.sprt != null, 'the test after a game', minutes: 3);
      expect(live.totalGames, 10000);
      await _pressStop(tester, app, l10n);
      expect((live.error, live.cancelled), (null, true));
      final record = await _onlyRecord(tester, app);
      expect((record.status, record.sprt != null), (TournamentStatus.stopped, true));
      _expectNoErrors(tester, errors);
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );

  testWidgets(
    'nodes per move, chosen in the game settings: no clock, and the same games twice',
    (tester) async {
      final errors = collectFlutterErrors();
      final played = <List<String>>[];
      for (var run = 0; run < 2; ++run) {
        final app = await openApp(
          tester,
          engines,
          (_) => AppSettings(
            akharaPath: engines.akhara,
            languageCode: 'en',
            engines: [
              engines.fsfEntry()..options['Threads'] = '1',
              EngineEntry(name: 'Sparring', command: quoteCommandWord('${fake.parent.path}/akhara_sparring$exe')),
            ],
            tournament: TournamentSetup(rounds: 1, maxMoves: 20, selected: ['Fairy-Stockfish', 'Sparring']),
          ),
        );
        await tester.tap(find.widgetWithText(RoundedButton, l10n.tournament));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(RoundedButton, l10n.next));
        await tester.pumpAndSettle();
        await _tapText(tester, l10n.limitNodes);
        expect(app.settings.tournament.tc, 'nodes=100000');
        await tester.tap(find.widgetWithText(RoundedButton, l10n.startTournament));
        await waitFor(tester, () => find.byType(LiveView).evaluate().isNotEmpty, 'the live screen');
        final live = app.live!;
        await waitFor(tester, () => live.done && !app.running, 'the end of the tournament');
        await tester.pump();
        expect((live.error, live.finished.length), (null, 2));
        expect(find.text(l10n.nodesValue('100000')), findsNWidgets(2), reason: 'both engines, instead of clocks');
        expect(live.pgn, contains('[NodesPerMove "100000"]'));
        played.add([for (final g in live.finished) g.moves.map((m) => m.uci).join(' ')]);
        expect(played.last, everyElement(isNotEmpty));
        // the next app starts from a clean window
        await tester.pumpWidget(const SizedBox());
      }
      expect(played[1], played[0]);
      _expectNoErrors(tester, errors);
    },
    timeout: const Timeout(Duration(minutes: 4)),
  );
}

/// The system's file dialog, answered with [path].
class _Picker extends FileSelectorPlatform {
  _Picker(this.path);

  String path;

  @override
  Future<XFile?> openFile({
    List<XTypeGroup>? acceptedTypeGroups,
    String? initialDirectory,
    String? confirmButtonText,
  }) async => XFile(path);
}

/// The engine whose move [game] waits for.
String _thinking(LiveGame game) => game.playedByWhite(game.moves.length) ? game.white : game.black;

Duration _thinkingFor(LiveGame game) => DateTime.now().difference(game.clockTime);

Future<void> _pressStop(WidgetTester tester, AppModel app, AppLocalizations l10n) async {
  await scrollTo(tester, l10n.stop);
  await tester.tap(find.widgetWithText(RoundedButton, l10n.stop));
  await waitFor(tester, () => app.live!.done && !app.running, 'akhara to stop');
  await tester.pump();
}

/// The history's one record, once it is written to its end.
Future<TournamentRecord> _onlyRecord(WidgetTester tester, AppModel app) async {
  await waitFor(
    tester,
    () => app.history.records.length == 1 && app.history.records.single.status != TournamentStatus.running,
    'the record in the history',
  );
  expect(app.history.error, isNull);
  return app.history.records.single;
}

/// Back to the main menu, then History.
Future<void> _openHistory(WidgetTester tester, AppLocalizations l10n) async {
  tester.state<NavigatorState>(find.byType(Navigator)).popUntil((route) => route.isFirst);
  await tester.pumpAndSettle();
  expect(find.byType(MainMenuView), findsOneWidget);
  await tester.tap(find.widgetWithText(RoundedButton, l10n.history));
  await tester.pumpAndSettle();
  expect(find.byType(HistoryView), findsOneWidget);
}

Future<void> _tapText(WidgetTester tester, String text) async {
  await tester.scrollUntilVisible(find.text(text), 200, scrollable: find.byType(Scrollable).first);
  await tester.pumpAndSettle();
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

/// The process ids of the program [name].
Future<List<int>> _processes(String name) async {
  if (Platform.isWindows) {
    final out = await Process.run('tasklist', ['/FI', 'IMAGENAME eq $name', '/FO', 'CSV', '/NH']);
    return [for (final m in RegExp(r'^"[^"]*","(\d+)"', multiLine: true).allMatches('${out.stdout}')) int.parse(m[1]!)];
  }
  // Linux's comm is the bare name cut to 15 characters; the command line has the whole path
  // (its first word: the temporary directory has no spaces)
  final out = await Process.run('ps', ['-axo', Platform.isLinux ? 'pid=,args=' : 'pid=,comm=']);
  return [
    for (final line in '${out.stdout}'.split('\n'))
      if (RegExp(r'^\s*(\d+)\s+(.*\S)').firstMatch(line) case final m?
          when (Platform.isLinux ? m[2]!.split(' ').first : m[2]!).endsWith('/$name'))
        int.parse(m[1]!),
  ];
}

void _expectNoErrors(WidgetTester tester, List<String> errors) {
  expect(tester.takeException(), isNull);
  expect(errors, isEmpty, reason: errors.take(3).join('\n---\n'));
}
