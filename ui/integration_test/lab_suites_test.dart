// The lab's suites (../lab/suites/*.json) played in the real app window: every scenario
// becomes the app's own engines and tournament setup, is started from the main menu as a
// user would, and is watched move by move until akhara has played every game. Then the
// games are checked against the scenario's expectation (as `bash lab/lab run` checks
// its recordings) and the results written to lab/build/reports/app/<suite>.md.
//
//   bash lab/lab app maharajah                     one suite (or "all")
//   bash lab/lab app variant_engines --only=chess960,xiangqi_pikafish
//
// or directly: cd ui && flutter test integration_test/lab_suites_test.dart -d linux
//   --dart-define=LAB_SUITE=maharajah [--dart-define=LAB_ONLY=a,b]
//
// Engines where the lab finds them (lab/lib/workspace.dart). Scenarios that only akhara's
// command line can play (a fake engine, a stop after some moves, an expected failure)
// are skipped.

import 'dart:io';
import 'dart:ui' show Locale;

import 'package:akhara_lab/lab_suite.dart';
import 'package:akhara_lab/workspace.dart';
import 'package:akhara_ui/core/live_tournament.dart';
import 'package:akhara_ui/core/settings.dart';
import 'package:akhara_ui/l10n/app_localizations.dart';
import 'package:akhara_ui/main.dart';
import 'package:akhara_ui/model/app_model.dart';
import 'package:flutter/widgets.dart' show SizedBox;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'support/live_app.dart';

const _suite = String.fromEnvironment('LAB_SUITE', defaultValue: 'all');
const _only = String.fromEnvironment('LAB_ONLY');

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  final ws = Workspace.detect(labDir: '${Engines.find().repo}/lab');
  final l10n = lookupAppLocalizations(const Locale('en'));
  final only = _only.isEmpty ? null : _only.split(',').toSet();
  final suites = [
    for (final s in Suite.all(ws))
      if (_suite == 'all' || _suite.split(',').contains(s.name)) s,
  ];
  final results = <String, List<_Result>>{};

  tearDownAll(() => _report(ws, suites, results));

  test('the suites exist', () {
    expect(suites, isNotEmpty, reason: 'no lab suite "$_suite"');
  });

  for (final suite in suites) {
    group(suite.name, () {
      for (final scenario in suite.scenarios) {
        if (only != null && !only.contains(scenario.id)) continue;
        final why = _notInApp(scenario);
        testWidgets(
          scenario.id,
          (tester) async {
            final missing = ws.missing({for (final e in scenario.engines) e.kind});
            if (missing.isNotEmpty) fail('missing:\n${missing.join('\n')}');
            final clock = Stopwatch()..start();
            // as lab_runner: a scenario that hangs on the engines' choices (a false claim,
            // a time loss) is played again, up to its attempts
            late LiveTournament live;
            var problems = <String>[];
            for (var attempt = 1; attempt <= scenario.attempts; ++attempt) {
              // the last attempt's app out of the tree, so the next one starts fresh
              if (attempt > 1) await tester.pumpWidget(const SizedBox.shrink());
              final app = await _open(tester, ws, scenario);
              await startFromMenu(tester, l10n);
              live = app.live!;
              await waitFor(
                tester,
                () {
                  // a scenario may expect failures (makruk's false claims): go on
                  if (app.paused) app.resume();
                  return live.done && !app.running;
                },
                'the end of the tournament',
                minutes: (scenario.timeoutSeconds / 60).ceil(),
              );
              await tester.pump();
              problems = _check(live, scenario.expect);
              // ignore: avoid_print
              print(
                '${problems.isEmpty ? 'PASS' : 'FAIL'} ${suite.name}/${scenario.id}'
                ' (attempt $attempt/${scenario.attempts})\n${_standingsText(live)}'
                '${problems.isEmpty ? '' : '\n     ${problems.join('\n     ')}'}',
              );
              await linger(tester, seconds: 3);
              if (problems.isEmpty) break;
            }
            results.putIfAbsent(suite.name, () => []).add(_Result(scenario, live, problems, clock.elapsed.inSeconds));
            expect(problems, isEmpty);
          },
          skip: why != null,
          timeout: Timeout(Duration(seconds: scenario.attempts * (scenario.timeoutSeconds + 120))),
        );
      }
    });
  }
}

/// Why the app cannot play [s], or null when it can.
String? _notInApp(Scenario s) {
  if (s.stopAfterPlies != null) return 'stops after some moves';
  if (s.expect.exitCode != 0 || s.expect.cancelled) return 'expects akhara to fail';
  if (s.engines.any((e) => e.kind == 'fake' || e.kind == 'missing')) return 'test engine';
  return null;
}

/// The scenario as the app's settings: its engines (by the fields the lab gives akhara)
/// and the tournament from its arguments; a single FEN goes to an openings file.
Future<AppModel> _open(WidgetTester tester, Workspace ws, Scenario s) async {
  final dir = Directory.systemTemp.createTempSync('akhara_lab_app_');
  addTearDown(() => dir.deleteSync(recursive: true));
  var openings = s.openings == null ? '' : '${ws.lab.path}/${s.openings}';
  if (s.fen != null) {
    openings = '${dir.path}/start.fen';
    File(openings).writeAsStringSync('${s.fen}\n');
  }
  final variantFile = s.variantFile == null ? '' : '${ws.repo.path}/${s.variantFile}';
  final engines = [
    for (final e in s.engines) _entry(e.fields(ws, game: s.variant, variantFile: variantFile.isEmpty ? null : variantFile)),
  ];
  final setup = _setup(s.args)
    ..openingsPath = openings
    ..openings = openings.isEmpty ? OpeningsChoice.start : OpeningsChoice.file
    ..variant = s.variant ?? ''
    ..variantFile = variantFile
    ..event = 'Akhara lab: ${s.id}'
    ..selected = [for (final e in engines) e.name];
  final app = AppModel(
    File('${dir.path}/settings.json'),
    AppSettings(akharaPath: ws.akhara, languageCode: 'en', engines: engines, tournament: setup),
  );
  addTearDown(() => app.stop());
  app.settings.hasSeenOnboarding = true;
  await tester.pumpWidget(AppProviders(app));
  await tester.pumpAndSettle();
  return app;
}

/// An engine from akhara's `--engine` fields.
EngineEntry _entry(List<String> fields) {
  final entry = EngineEntry(name: '', command: '');
  for (final f in fields) {
    final eq = f.indexOf('=');
    final (key, value) = (f.substring(0, eq), f.substring(eq + 1));
    switch (key) {
      case 'name':
        entry.name = value;
      case 'cmd':
        entry.command = value;
      case 'proto':
        entry.protocol = value;
      case 'variant':
        entry.variant = value;
      case 'ranks':
        entry.ranks = int.parse(value);
      case 'tc':
        entry.tc = value;
      default:
        if (key.startsWith('option.')) entry.options[key.substring(7)] = value;
    }
  }
  return entry;
}

/// The tournament from a scenario's akhara arguments.
TournamentSetup _setup(List<String> args) {
  final t = TournamentSetup(rounds: 1, tc: '10+0.1');
  Map<String, String> named(int from) => {
    for (var i = from; i < args.length && args[i].contains('=') && !args[i].startsWith('--'); ++i)
      args[i].split('=')[0]: args[i].split('=')[1],
  };
  for (var i = 0; i < args.length; ++i) {
    final next = i + 1 < args.length ? args[i + 1] : '';
    switch (args[i]) {
      case '--rounds':
        t.rounds = int.parse(next);
      case '--tc':
        t.tc = next;
      case '--maxmoves':
        t.maxMoves = int.parse(next);
      case '--concurrency':
        t.concurrency = int.parse(next);
      case '--timemargin':
        t.timeMarginMs = int.parse(next);
      case '--tournament':
        t.format = next == 'gauntlet' ? TournamentFormat.gauntlet : TournamentFormat.roundRobin;
      case '--seed':
        t.seed = next;
      case 'order=random':
        t.randomOpenings = true;
      case '--resign':
        final n = named(i + 1);
        t.resignMoveCount = int.parse(n['movecount']!);
        t.resignScore = int.parse(n['score']!);
      case '--draw':
        final n = named(i + 1);
        t.drawMoveNumber = int.parse(n['movenumber'] ?? '0');
        t.drawMoveCount = int.parse(n['movecount']!);
        t.drawScore = int.parse(n['score']!);
      case '--sprt':
        final n = named(i + 1);
        t.sprt = true;
        t.sprtElo0 = double.parse(n['elo0']!);
        t.sprtElo1 = double.parse(n['elo1']!);
        if (n['alpha'] != null) t.sprtAlpha = double.parse(n['alpha']!);
        if (n['beta'] != null) t.sprtBeta = double.parse(n['beta']!);
    }
  }
  return t;
}

/// What the finished tournament breaks of [expect], empty when it meets it.
List<String> _check(LiveTournament live, Expectation expect) {
  final out = <String>[
    if (live.error != null) 'error: ${live.error}',
    if (live.cancelled) 'cancelled',
    // an SPRT that decides stops the tournament before its last round
    if (live.finished.length != live.totalGames && live.sprt?.decision == null)
      '${live.finished.length} of ${live.totalGames} games finished',
  ];
  final ends = [for (final g in live.finished) g.finished!.termination];
  if (expect.allEndIn.isNotEmpty) {
    for (final g in live.finished) {
      final end = g.finished!;
      if (!expect.allEndIn.contains(end.termination)) out.add('game ${g.number} ended in ${end.termination}: ${end.reason} ${end.detail}');
    }
  }
  for (final t in expect.someEndIn) {
    if (!ends.contains(t)) out.add('no game ended in $t');
  }
  final sans = [for (final g in live.finished) ...g.moves.map((m) => m.san)];
  for (final pattern in expect.san) {
    if (!sans.any(RegExp(pattern).hasMatch)) out.add('no move matches /$pattern/');
  }
  for (final kind in expect.events) {
    final seen = switch (kind) {
      'standings' => live.standings.isNotEmpty,
      'tournament_finished' => live.done,
      'sprt' => live.sprt != null,
      'seed' => live.seed != null,
      _ => true,
    };
    if (!seen) out.add('no "$kind" event');
  }
  return out;
}

String _standingsText(LiveTournament live) => [
  for (final s in live.ranked)
    '     ${s.name.padRight(28)} ${s.points.toStringAsFixed(1)}/${s.wins + s.draws + s.losses}  '
        '+${s.wins} =${s.draws} -${s.losses}',
].join('\n');

class _Result {
  _Result(this.scenario, this.live, this.problems, this.seconds);
  final Scenario scenario;
  final LiveTournament live;
  final List<String> problems;
  final int seconds;
}

/// `lab/build/reports/app/<suite>.md`: per scenario the standings and every game.
void _report(Workspace ws, List<Suite> suites, Map<String, List<_Result>> results) {
  final dir = Directory('${ws.reports.path}/app')..createSync(recursive: true);
  for (final suite in suites) {
    final rows = results[suite.name];
    if (rows == null) continue;
    final md = StringBuffer()
      ..writeln('# Lab suite ${suite.name}, played in the app')
      ..writeln()
      ..writeln(suite.description)
      ..writeln()
      ..writeln('| scenario | result | games | seconds | problems |')
      ..writeln('| --- | --- | --- | --- | --- |');
    for (final r in rows) {
      md.writeln('| ${r.scenario.id} | ${r.problems.isEmpty ? 'pass' : '**FAIL**'} | ${r.live.finished.length} | '
          '${r.seconds} | ${r.problems.join('; ').replaceAll('|', '/')} |');
    }
    for (final r in rows) {
      md
        ..writeln()
        ..writeln('## ${r.scenario.id}')
        ..writeln()
        ..writeln(r.scenario.description)
        ..writeln()
        ..writeln('| # | engine | points | W | D | L | Elo | ± |')
        ..writeln('| --- | --- | --- | --- | --- | --- | --- | --- |');
      for (final (i, s) in r.live.ranked.indexed) {
        md.writeln('| ${i + 1} | ${s.name} | ${s.points.toStringAsFixed(1)} | ${s.wins} | ${s.draws} | ${s.losses} | '
            '${s.elo?.round() ?? '-'} | ${s.margin?.round() ?? '-'} |');
      }
      md
        ..writeln()
        ..writeln('| game | white | black | result | end | moves |')
        ..writeln('| --- | --- | --- | --- | --- | --- |');
      final games = [...r.live.finished]..sort((a, b) => a.number.compareTo(b.number));
      for (final g in games) {
        final end = g.finished!;
        md.writeln('| ${g.number} | ${g.white} | ${g.black} | ${end.result} | '
            '${[end.termination, if (end.detail.isNotEmpty) end.detail].join(': ').replaceAll('|', '/')} | ${(g.moves.length + 1) ~/ 2} |');
      }
    }
    File('${dir.path}/${suite.name}.md').writeAsStringSync(md.toString());
  }
}
