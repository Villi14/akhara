// The tournament history: what stays on disk, and its page.

import 'dart:convert';
import 'dart:io';

import 'package:akhara_ui/core/akhara_process.dart';
import 'package:akhara_ui/core/app_controller.dart';
import 'package:akhara_ui/core/history.dart';
import 'package:akhara_ui/core/live_tournament.dart';
import 'package:akhara_ui/core/protocol.dart';
import 'package:akhara_ui/core/settings.dart';
import 'package:akhara_ui/main.dart';
import 'package:akhara_ui/views/history_view.dart';
import 'package:akhara_ui/views/main_menu_view.dart';
import 'package:file_selector_platform_interface/file_selector_platform_interface.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';

import 'support/harness.dart';

const _standings = [
  Standing(name: 'B', wins: 0, draws: 1, losses: 1, points: 0.5, elo: -190, margin: 80),
  Standing(name: 'A', wins: 1, draws: 1, losses: 0, points: 1.5, elo: 190, margin: 80),
];

void _play(LiveTournament live, int game) => live
  ..apply(GameStarted(
    game: game,
    round: '1',
    white: 'A',
    black: 'B',
    fen: startFen,
    whiteTc: '1',
    blackTc: '1',
    whiteClockMs: 1000,
    blackClockMs: 1000,
  ))
  ..apply(GameFinished(game: game, result: '1-0', termination: 'normal', reason: '', detail: '', pgn: '[Game "$game"]\n\n'))
  ..apply(StandingsUpdated(game, _standings));

LiveTournament _live([DateTime? at]) => LiveTournament(['A', 'B'], clock: () => at ?? clockNow)
  ..apply(const SeedEvent(7))
  ..apply(const TournamentStarted([
    ScheduledGame(1, 1, 0, 1, startFen),
    ScheduledGame(2, 1, 1, 0, startFen),
  ]));

final _engines = [EngineEntry(name: 'A', command: 'a', tc: '2+1'), EngineEntry(name: 'B', command: 'b')];

class _Model extends TestModel {
  _Model(Directory dir) : history = TournamentHistory(dir), super(AppSettings(hasSeenOnboarding: true, languageCode: 'en'));

  @override
  // ignore: overridden_fields
  final TournamentHistory history;
}

class _SaveTo extends FileSelectorPlatform {
  _SaveTo(this.path);
  final String path;
  @override
  Future<FileSaveLocation?> getSaveLocation({
    List<XTypeGroup>? acceptedTypeGroups,
    SaveDialogOptions options = const SaveDialogOptions(),
  }) async => FileSaveLocation(path);
}

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('akhara_history'));
  tearDown(() => dir.deleteSync(recursive: true));

  Future<List<TournamentRecord>> read() async {
    final history = TournamentHistory(dir);
    await history.load();
    return history.records;
  }

  test('a finished tournament is read back whole', () async {
    final history = TournamentHistory(dir);
    final live = _live();
    final setup = TournamentSetup(tc: '1', openings: OpeningsChoice.book, randomOpenings: true, sprt: true);
    final end = history.follow(live, setup, _engines);
    setup.tc = '99'; // the user goes on setting up the next one
    _play(live, 1);
    live.apply(const SprtUpdated(llr: 1.5, lower: -2.94, upper: 2.94, decision: 'H1'));
    _play(live, 2);
    live.apply(const TournamentFinished(false, _standings));
    await end(stopped: false);

    final r = (await read()).single;
    expect((r.id, r.status, r.games, r.totalGames), ('20261201-120000', TournamentStatus.finished, 2, 2));
    expect((r.tc, r.openings, r.seed, r.started), ('1', 'builtin:chess', 7, clockNow));
    expect(r.engines, [(name: 'A', tc: '2+1'), (name: 'B', tc: '')]);
    expect(Standing.ranked(r.standings).map((s) => (s.name, s.points, s.elo)), [('A', 1.5, 190), ('B', 0.5, -190)]);
    expect((r.sprt!.llr, r.sprt!.decision), (1.5, 'H1'));
    expect(history.pgn(r).readAsStringSync(), '[Game "1"]\n\n[Game "2"]\n\n');
    expect(history.error, isNull);
  });

  test('the app dies in the middle: the finished games are there, marked as interrupted', () async {
    final history = TournamentHistory(dir);
    final live = _live();
    history.follow(live, TournamentSetup(), _engines);
    _play(live, 1);
    for (var i = 0; i < 100 && history.records.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    expect(history.records.single.status, TournamentStatus.running);
    expect(history.isRunning(history.records.single), isTrue);
    await history.remove(history.records.single); // not while it is written
    // opening the page does not lose the running one, nor shows it twice
    await history.load();
    expect(history.records.single.status, TournamentStatus.running);
    final r = (await read()).single;
    expect((r.status, r.games), (TournamentStatus.interrupted, 1));
    expect(history.pgn(r).readAsStringSync(), contains('Game "1"'));
  });

  test('stopped and failed; without a finished game nothing is kept', () async {
    Future<void> run(DateTime at, {bool game = true, bool stopped = false, String? error}) async {
      final live = _live(at);
      final end = TournamentHistory(dir).follow(live, TournamentSetup(), _engines);
      if (game) _play(live, 1);
      if (error != null) live.apply(ErrorEvent(error));
      live.ended();
      await end(stopped: stopped);
    }

    await run(DateTime(2026, 1, 1), game: false);
    expect(dir.listSync(), isEmpty);
    await run(DateTime(2026, 1, 2), error: 'boom');
    await run(DateTime(2026, 1, 3), stopped: true, error: 'killed');
    await run(DateTime(2026, 1, 3), stopped: true); // the same second
    final records = await read();
    expect(records.map((r) => r.id), ['20260103-000000-2', '20260103-000000', '20260102-000000']);
    expect(records.map((r) => r.status.name), ['stopped', 'stopped', 'failed']);
    expect(records.last.error, 'boom');
  });

  test('what is no record is left out; removing takes only its own files', () async {
    final live = _live();
    final history = TournamentHistory(dir);
    final end = history.follow(live, TournamentSetup(), _engines);
    _play(live, 1);
    await end(stopped: false);
    Directory('${dir.path}/empty').createSync();
    Directory('${dir.path}/broken').createSync();
    File('${dir.path}/broken/tournament.json').writeAsStringSync('{"status":"fin');
    File('${dir.path}/note.txt').writeAsStringSync('mine');
    final r = (await read()).single;
    final mine = File('${dir.path}/${r.id}/notes.txt')..writeAsStringSync('mine');
    await history.remove(r);
    expect(history.records, isEmpty);
    expect(await read(), isEmpty);
    expect((mine.existsSync(), history.pgn(r).existsSync()), (true, false));
  });

  test('a history that cannot be written says so and does not stop the tournament', () async {
    final file = File('${dir.path}/file')..writeAsStringSync('');
    final history = TournamentHistory(Directory('${file.path}/history'));
    final live = _live();
    final end = history.follow(live, TournamentSetup(), _engines);
    _play(live, 1);
    await end(stopped: false);
    expect(history.error, isNotNull);
    expect((live.finished.length, history.records.length), (1, 0));
  });

  final akhara = findAkhara('');
  test('a real tournament is kept, its games as akhara wrote them', () async {
    final app = await AppController.load(File('${dir.path}/settings.json'));
    app.settings.akharaPath = akhara!;
    final fake = File('../referee/build/akhara_fake_engine${Platform.isWindows ? '.exe' : ''}').absolute.path;
    app.settings.engines
      ..clear()
      ..addAll([for (final n in ['A', 'B']) EngineEntry(name: n, command: quoteCommandWord(fake))]);
    app.settings.tournament = TournamentSetup(rounds: 2, tc: '5', selected: ['A', 'B'], maxMoves: 10);
    await app.start();
    for (var i = 0; i < 1000 && (app.running || app.history.records.isEmpty || app.history.isRunning(app.history.records.first)); i++) {
      if (app.paused) await app.resume();
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    final history = TournamentHistory(app.history.directory);
    await history.load();
    final r = history.records.single;
    expect((r.status, r.games, r.totalGames), (TournamentStatus.finished, 4, 4));
    expect(history.pgn(r).readAsStringSync(), app.live!.pgn);
    expect(jsonEncode([for (final s in r.standings) s.toJson()]), jsonEncode([for (final s in app.live!.standings) s.toJson()]));
  }, skip: akhara == null ? 'no akhara' : null);

  testWidgets('the page: the newest first, another one by a tap, save and remove', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.runAsync(() async {
      for (final (day, variant) in [(1, 'xiangqi'), (2, '')]) {
        final live = _live(DateTime(2026, 5, day, 9, 30));
        final end = TournamentHistory(dir).follow(live, TournamentSetup(variant: variant), _engines);
        _play(live, 1);
        await end(stopped: day == 1);
      }
    });
    final app = _Model(dir);
    await tester.pumpWidget(AppProviders(app, home: const MainMenuView()));
    await settle(tester);
    await tester.tap(find.text('History'));
    await settle(tester);
    // the page reads the folder itself; the disk takes real time
    for (var i = 0; i < 100 && app.history.records.length < 2; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
    }
    await settle(tester);
    expect(find.byType(HistoryView), findsOneWidget);
    expect(find.text('A – B'), findsNWidgets(2));
    expect(find.text('May 2, 2026 09:30 · Finished · 1/2'), findsOneWidget);
    expect(find.text('10+0.1 · A: 2+1'), findsOneWidget);
    expect(find.text('+190'), findsOneWidget);
    expect(find.text('xiangqi'), findsNothing);
    await tester.tap(find.text('May 1, 2026 09:30 · Stopped · 1/2'));
    await settle(tester);
    expect(find.text('xiangqi'), findsOneWidget);

    final saved = File('${dir.path}/saved.pgn');
    final before = FileSelectorPlatform.instance;
    FileSelectorPlatform.instance = _SaveTo(saved.path);
    addTearDown(() => FileSelectorPlatform.instance = before);
    await tester.tap(find.widgetWithText(RoundedButton, 'Save PGN'));
    for (var i = 0; i < 100 && !(saved.existsSync() && saved.lengthSync() > 0); i++) {
      await tester.pump();
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
    }
    expect(saved.readAsStringSync(), '[Game "1"]\n\n');

    await tester.runAsync(() => app.history.remove(app.history.records.last));
    await settle(tester);
    expect(find.text('A – B'), findsOneWidget);
    expect(find.text('xiangqi'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
