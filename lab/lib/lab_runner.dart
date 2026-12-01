// Runs the lab's scenarios: real engines through the akhara binary, every event of the
// run checked against the scenario's expectation and kept as a recording
// (recordings/<suite>/<scenario>.jsonl) that the UI's visual tests replay.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'lab_suite.dart';
import 'workspace.dart';

const _usage = '''
Akhara lab: real engine matches through akhara, recorded for the UI's visual tests.

  bash lab/lab list                          suites and their scenarios
  bash lab/lab run <suite|all> [options]     play, check, record
      --only=id1,id2   only these scenarios
      --jobs=N         scenarios at the same time (default 2)
  bash lab/lab validate                      suites sound, every scenario recorded,
                                             every recording meets its expectation

Engines: see lib/workspace.dart for the paths and their environment variables.
''';

Future<void> labMain(List<String> args) async {
  final ws = Workspace.detect();
  final command = args.firstOrNull;
  switch (command) {
    case 'list':
      for (final suite in Suite.all(ws)) {
        stdout.writeln('${suite.name}: ${suite.description}');
        for (final s in suite.scenarios) {
          stdout.writeln('  ${s.id.padRight(28)} ${s.description}');
        }
      }
    case 'validate':
      exitCode = _validate(ws) ? 0 : 1;
    case 'run':
      exitCode = await _run(ws, args.skip(1).toList());
    default:
      stdout.write(_usage);
      exitCode = command == null || command == 'help' || command == '--help' || command == '-h' ? 0 : 64;
  }
}

bool _validate(Workspace ws) {
  final problems = <String>[];
  final known = <String>{};
  for (final suite in Suite.all(ws)) {
    problems.addAll(suite.problems(ws));
    for (final s in suite.scenarios) {
      final file = File('${ws.recordings.path}/${suite.name}/${s.id}.jsonl');
      known.add(file.absolute.path);
      if (!file.existsSync()) {
        problems.add('${suite.name}/${s.id}: not recorded (bash lab/lab run ${suite.name} --only=${s.id})');
        continue;
      }
      final recording = Recording.parse(file.readAsLinesSync());
      for (final p in recording.check(s.expect, recording.exitCode ?? 0)) {
        problems.add('${suite.name}/${s.id}: recording: $p');
      }
    }
  }
  if (ws.recordings.existsSync()) {
    for (final f in ws.recordings.listSync(recursive: true).whereType<File>()) {
      if (f.path.endsWith('.jsonl') && !known.contains(f.absolute.path)) {
        problems.add('${ws.anonymize(f.path)}: no scenario of that name');
      }
    }
  }
  for (final p in problems) {
    stderr.writeln(p);
  }
  stdout.writeln(problems.isEmpty ? 'lab: all suites sound and recorded' : 'lab: ${problems.length} problem(s)');
  return problems.isEmpty;
}

Future<int> _run(Workspace ws, List<String> args) async {
  final target = args.where((a) => !a.startsWith('--')).firstOrNull;
  String? option(String name) =>
      args.where((a) => a.startsWith('--$name=')).map((a) => a.substring(name.length + 3)).firstOrNull;
  final only = option('only')?.split(',').toSet();
  final jobs = int.tryParse(option('jobs') ?? '') ?? 2;
  if (target == null) {
    stderr.write(_usage);
    return 64;
  }
  final all = Suite.all(ws);
  final suites = target == 'all' ? all : all.where((s) => s.name == target).toList();
  if (suites.isEmpty) {
    stderr.writeln('lab: no suite "$target" (bash lab/lab list)');
    return 64;
  }
  final problems = [for (final s in suites) ...s.problems(ws)];
  if (problems.isNotEmpty) {
    problems.forEach(stderr.writeln);
    return 65;
  }
  final work = [
    for (final suite in suites)
      for (final s in suite.scenarios)
        if (only == null || only.contains(s.id)) (suite, s),
  ];
  if (work.isEmpty) {
    stderr.writeln('lab: no scenario matches --only');
    return 64;
  }
  final kinds = {for (final (_, s) in work) ...s.engines.map((e) => e.kind)};
  final missing = ws.missing(
    needsMaharajah: kinds.contains('maharajah'),
    needsFsf: kinds.contains('fsf') || kinds.contains('fsf-variant'),
    needsFake: kinds.contains('fake'),
  );
  if (missing.isNotEmpty) {
    stderr.writeln('lab: not found:');
    missing.forEach((m) => stderr.writeln('  $m'));
    return 69;
  }

  final results = <(Suite, Scenario, Outcome)>[];
  var next = 0;
  Future<void> worker() async {
    while (next < work.length) {
      final (suite, scenario) = work[next++];
      final outcome = await _play(ws, suite, scenario);
      results.add((suite, scenario, outcome));
      final mark = outcome.passed ? 'PASS' : 'FAIL';
      stdout.writeln('$mark ${suite.name}/${scenario.id} (${outcome.summary})');
      for (final p in outcome.problems) {
        stdout.writeln('     $p');
      }
    }
  }

  await Future.wait([for (var i = 0; i < jobs.clamp(1, work.length); ++i) worker()]);
  _report(ws, results);
  final failed = results.where((r) => !r.$3.passed).length;
  stdout.writeln('lab: ${results.length - failed} passed, $failed failed; report in ${ws.anonymize(ws.reports.path)}');
  return failed == 0 ? 0 : 1;
}

class Outcome {
  Outcome(this.passed, this.problems, this.summary, this.attempts);
  final bool passed;
  final List<String> problems;
  final String summary;
  final int attempts;
}

Future<Outcome> _play(Workspace ws, Suite suite, Scenario scenario) async {
  var problems = <String>[];
  var summary = '';
  for (var attempt = 1; attempt <= scenario.attempts; ++attempt) {
    final run = await _runAkhara(ws, scenario);
    final recording = Recording.parse(run.lines);
    problems = [
      if (run.timedOut) 'timed out after ${scenario.timeoutSeconds} s',
      ...recording.check(scenario.expect, run.exitCode),
    ];
    summary = '${recording.summary}, attempt $attempt/${scenario.attempts}';
    final header = jsonEncode({
      'event': 'lab',
      'suite': suite.name,
      'scenario': scenario.id,
      'description': scenario.description,
      'engines': [for (final e in scenario.engines) e.displayName],
      'arguments': [for (final a in scenario.arguments(ws)) ws.anonymize(a)],
      'exit_code': run.exitCode,
    });
    final body = [header, ...run.lines.map(ws.anonymize)].join('\n');
    final dir = problems.isEmpty ? ws.recordings : ws.failed;
    final file = File('${dir.path}/${suite.name}/${scenario.id}.jsonl');
    file.parent.createSync(recursive: true);
    file.writeAsStringSync('$body\n');
    if (problems.isEmpty) {
      return Outcome(true, const [], summary, attempt);
    }
    if (run.stderr.trim().isNotEmpty && attempt == scenario.attempts) {
      problems.add('stderr: ${ws.anonymize(run.stderr.trim().split('\n').take(5).join(' | '))}');
    }
  }
  return Outcome(false, problems, summary, scenario.attempts);
}

class _Run {
  _Run(this.lines, this.exitCode, this.stderr, this.timedOut);
  final List<String> lines;
  final int exitCode;
  final String stderr;
  final bool timedOut;
}

Future<_Run> _runAkhara(Workspace ws, Scenario scenario) async {
  final process = await Process.start(ws.akhara, scenario.arguments(ws), workingDirectory: ws.lab.path);
  final lines = <String>[];
  final err = StringBuffer();
  var stopped = false;
  final out = process.stdout.transform(utf8.decoder).transform(const LineSplitter()).listen((line) {
    lines.add(line);
    final limit = scenario.stopAfterPlies;
    if (limit != null && !stopped) {
      final event = jsonDecode(line) as Map<String, dynamic>;
      if (event['event'] == 'move' && (event['ply'] as int) >= limit) {
        stopped = true;
        process.stdin.writeln('stop');
      }
    }
  }).asFuture<void>();
  final errDone = process.stderr.transform(utf8.decoder).listen(err.write).asFuture<void>();
  var timedOut = false;
  final code = await process.exitCode.timeout(
    Duration(seconds: scenario.timeoutSeconds),
    onTimeout: () {
      timedOut = true;
      process.kill(ProcessSignal.sigkill);
      return process.exitCode;
    },
  );
  await out;
  await errDone;
  // stdin stays open for the whole run: akhara cancels when it closes
  await process.stdin.close().catchError((_) {});
  return _Run(lines, code, err.toString(), timedOut);
}

/// A run's events, read back for the checks.
class Recording {
  Recording(this.events, this.exitCode);

  factory Recording.parse(List<String> lines) {
    final events = <Map<String, dynamic>>[];
    int? exit;
    for (final line in lines) {
      if (line.trim().isEmpty) continue;
      final e = jsonDecode(line) as Map<String, dynamic>;
      if (e['event'] == 'lab') {
        exit = e['exit_code'] as int?;
        continue;
      }
      events.add(e);
    }
    return Recording(events, exit);
  }

  final List<Map<String, dynamic>> events;
  final int? exitCode;

  Iterable<Map<String, dynamic>> of(String kind) => events.where((e) => e['event'] == kind);

  String get summary {
    final ends = [for (final g in of('game_finished')) g['termination']];
    if (ends.isEmpty) return of('error').map((e) => 'error').join() + (of('game_cancelled').isEmpty ? '' : 'cancelled');
    final counts = <Object?, int>{};
    for (final t in ends) {
      counts[t] = (counts[t] ?? 0) + 1;
    }
    return counts.entries.map((e) => e.value == 1 ? '${e.key}' : '${e.key} ×${e.value}').join(', ');
  }

  List<String> check(Expectation expect, int exitCode) {
    final out = <String>[];
    if (exitCode != expect.exitCode) out.add('exit code $exitCode, expected ${expect.exitCode}');
    final ends = [for (final g in of('game_finished')) g['termination'] as String];
    for (final t in ends) {
      if (!terminations.contains(t)) out.add('unknown termination "$t"');
    }
    if (expect.allEndIn.isNotEmpty) {
      final other = ends.where((t) => !expect.allEndIn.contains(t)).toSet();
      if (other.isNotEmpty) out.add('games ended in ${other.join(', ')}, expected only ${expect.allEndIn.join(', ')}');
    }
    for (final t in expect.someEndIn) {
      if (!ends.contains(t)) out.add('no game ended in $t (got ${ends.isEmpty ? 'none' : ends.join(', ')})');
    }
    final sans = [for (final m in of('move')) m['san'] as String];
    for (final pattern in expect.san) {
      final re = RegExp(pattern);
      if (!sans.any(re.hasMatch)) out.add('no move matches /$pattern/');
    }
    final kinds = {for (final e in events) e['event']};
    for (final kind in expect.events) {
      if (!kinds.contains(kind)) out.add('no "$kind" event');
    }
    final finished = of('tournament_finished').firstOrNull;
    if (expect.exitCode == 0 && finished == null) out.add('no tournament_finished');
    if (finished != null && finished['cancelled'] != expect.cancelled) {
      out.add('cancelled ${finished['cancelled']}, expected ${expect.cancelled}');
    }
    return out;
  }
}

void _report(Workspace ws, List<(Suite, Scenario, Outcome)> results) {
  ws.reports.createSync(recursive: true);
  final bySuite = <String, List<(Suite, Scenario, Outcome)>>{};
  for (final r in results) {
    bySuite.putIfAbsent(r.$1.name, () => []).add(r);
  }
  for (final MapEntry(key: name, value: rows) in bySuite.entries) {
    rows.sort((a, b) => a.$1.scenarios.indexOf(a.$2).compareTo(b.$1.scenarios.indexOf(b.$2)));
    final md = StringBuffer()
      ..writeln('# Lab suite $name')
      ..writeln()
      ..writeln(rows.first.$1.description)
      ..writeln()
      ..writeln('| scenario | result | games | attempts | problems |')
      ..writeln('| --- | --- | --- | --- | --- |');
    for (final (_, s, o) in rows) {
      md.writeln('| ${s.id} | ${o.passed ? 'pass' : '**FAIL**'} | ${o.summary.split(', attempt').first} | '
          '${o.attempts}/${s.attempts} | ${o.problems.join('; ').replaceAll('|', '/')} |');
    }
    File('${ws.reports.path}/$name.md').writeAsStringSync(md.toString());
  }
}
