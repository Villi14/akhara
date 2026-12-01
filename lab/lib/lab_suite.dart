import 'dart:convert';
import 'dart:io';

import 'workspace.dart';

/// The engines a scenario can name. Each `fsf` kind is Fairy-Stockfish with one of the
/// two variant files (see fsf/akhara_lab.ini for why there are two).
const engineKinds = {
  'maharajah': 'Maharajah (MaharajahCXX): orthodox pieces and A, C, M, per-side rules',
  'fsf': 'Fairy-Stockfish with referee/fsf/akhara17.ini: all 17 pieces, promotes to N B R Q',
  'fsf-variant': 'Fairy-Stockfish with lab/fsf/akhara_lab.ini: also promotes to A, C, M',
  'fake': "Akhara's scriptable test engine (referee/tests/fake_engine), \"args\" passed on",
  'missing': 'a command that does not exist (an engine that cannot start)',
};

/// Termination codes of docs/PROTOCOL.md.
const terminations = {
  'checkmate',
  'stalemate',
  'repetition',
  'fifty_moves',
  'insufficient_material',
  'adjudicated_draw',
  'adjudicated_resign',
  'max_moves',
  'illegal_move',
  'time_forfeit',
  'engine_failure',
};

class LabEngine {
  LabEngine({required this.kind, this.name, this.options = const {}, this.tc, this.args = const []});

  factory LabEngine.fromJson(Map<String, dynamic> j) => LabEngine(
    kind: j['engine'] as String,
    name: j['name'] as String?,
    options: {for (final e in ((j['options'] ?? {}) as Map).entries) e.key as String: '${e.value}'},
    tc: j['tc'] as String?,
    args: [for (final a in (j['args'] ?? []) as List) a as String],
  );

  final String kind;
  final String? name;
  final Map<String, String> options;
  final String? tc;
  final List<String> args;

  String get displayName =>
      name ??
      switch (kind) {
        'maharajah' => 'Maharajah',
        'fsf' || 'fsf-variant' => 'Fairy-Stockfish',
        'fake' => 'FakeEngine',
        _ => 'Missing engine',
      };

  /// The `--engine` fields for akhara.
  List<String> fields(Workspace ws) {
    String quoted(String path) => path.contains(' ') ? '"$path"' : path;
    final (cmd, variant) = switch (kind) {
      'maharajah' => (quoted(ws.maharajah), null),
      'fsf' => (quoted(ws.fsf), ('${ws.repo.path}/referee/fsf/akhara17.ini', 'akhara17')),
      'fsf-variant' => (quoted(ws.fsf), ('${ws.lab.path}/fsf/akhara_lab.ini', 'akhara_lab')),
      'fake' => ([quoted(ws.fake), ...args].join(' '), null),
      _ => (quoted('${ws.lab.path}/build/no-such-engine'), null),
    };
    return [
      'name=$displayName',
      'cmd=$cmd',
      if (variant case (final path, final name)) ...['option.VariantPath=$path', 'option.UCI_Variant=$name'],
      for (final MapEntry(:key, :value) in options.entries) 'option.$key=$value',
      if (tc != null) 'tc=$tc',
    ];
  }
}

/// What a run must show for its recording to be kept.
class Expectation {
  Expectation({
    this.allEndIn = const [],
    this.someEndIn = const [],
    this.san = const [],
    this.events = const [],
    this.exitCode = 0,
    this.cancelled = false,
  });

  factory Expectation.fromJson(Map<String, dynamic> j) {
    List<String> list(String key) => [for (final v in (j[key] ?? []) as List) v as String];
    return Expectation(
      allEndIn: list('allEndIn'),
      someEndIn: list('someEndIn'),
      san: list('san'),
      events: list('events'),
      exitCode: (j['exitCode'] ?? 0) as int,
      cancelled: (j['cancelled'] ?? false) as bool,
    );
  }

  /// every finished game ends with one of these codes
  final List<String> allEndIn;

  /// each of these codes ends at least one game
  final List<String> someEndIn;

  /// each pattern (a regular expression) matches the SAN of some move
  final List<String> san;

  /// each of these events appears in the stream
  final List<String> events;

  final int exitCode;

  /// the tournament ends cancelled
  final bool cancelled;
}

class Scenario {
  Scenario({
    required this.id,
    required this.description,
    required this.engines,
    this.fen,
    this.openings,
    this.args = const [],
    this.stopAfterPlies,
    this.timeoutSeconds = 600,
    this.attempts = 1,
    required this.expect,
  });

  factory Scenario.fromJson(Map<String, dynamic> j) => Scenario(
    id: j['id'] as String,
    description: j['description'] as String,
    engines: [for (final e in j['engines'] as List) LabEngine.fromJson(e as Map<String, dynamic>)],
    fen: j['fen'] as String?,
    openings: j['openings'] as String?,
    args: [for (final a in (j['args'] ?? []) as List) a as String],
    stopAfterPlies: j['stopAfterPlies'] as int?,
    timeoutSeconds: (j['timeoutSeconds'] ?? 600) as int,
    attempts: (j['attempts'] ?? 1) as int,
    expect: Expectation.fromJson((j['expect'] ?? {}) as Map<String, dynamic>),
  );

  final String id, description;
  final List<LabEngine> engines;

  /// one start position (`--fen`), or a file of them under lab/ (`--openings`, extra
  /// fields such as `order=random` go in [args] right after it)
  final String? fen, openings;
  final List<String> args;

  /// send `stop` once a move of this ply number arrives
  final int? stopAfterPlies;
  final int timeoutSeconds, attempts;
  final Expectation expect;

  /// akhara's arguments.
  List<String> arguments(Workspace ws) => [
    '--json',
    for (final e in engines) ...['--engine', ...e.fields(ws)],
    if (fen != null) ...['--fen', fen!],
    if (openings != null) ...['--openings', '${ws.lab.path}/$openings'],
    ...args,
  ];
}

class Suite {
  Suite({required this.name, required this.description, required this.scenarios, required this.file});

  factory Suite.load(File file) {
    final j = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    return Suite(
      name: j['name'] as String,
      description: j['description'] as String,
      scenarios: [for (final s in j['scenarios'] as List) Scenario.fromJson(s as Map<String, dynamic>)],
      file: file,
    );
  }

  final String name, description;
  final List<Scenario> scenarios;
  final File file;

  static List<Suite> all(Workspace ws) {
    final files = Directory('${ws.lab.path}/suites').listSync().whereType<File>().where((f) => f.path.endsWith('.json')).toList()
      ..sort((a, b) => a.path.compareTo(b.path));
    return [for (final f in files) Suite.load(f)];
  }

  /// Problems in the suite's own definition, empty when it is sound.
  List<String> problems(Workspace ws) {
    final out = <String>[];
    final base = file.uri.pathSegments.last.replaceAll('.json', '');
    if (base != name) out.add('$name: file is $base.json');
    final ids = <String>{};
    for (final s in scenarios) {
      final at = '$name/${s.id}';
      if (!RegExp(r'^[a-z0-9_]+$').hasMatch(s.id)) out.add('$at: id must be lower_snake_case');
      if (!ids.add(s.id)) out.add('$at: id used twice');
      if (s.engines.length < 2) out.add('$at: fewer than two engines');
      final names = <String>{};
      for (final e in s.engines) {
        if (!engineKinds.containsKey(e.kind)) out.add('$at: unknown engine "${e.kind}"');
        if (!names.add(e.displayName)) out.add('$at: two engines named "${e.displayName}"');
      }
      if (s.fen != null && s.openings != null) out.add('$at: both fen and openings');
      if (s.openings != null && !File('${ws.lab.path}/${s.openings}').existsSync()) {
        out.add('$at: no file ${s.openings}');
      }
      for (final code in [...s.expect.allEndIn, ...s.expect.someEndIn]) {
        if (!terminations.contains(code)) out.add('$at: unknown termination "$code"');
      }
      for (final pattern in s.expect.san) {
        try {
          RegExp(pattern);
        } on FormatException {
          out.add('$at: bad pattern "$pattern"');
        }
      }
      if (s.attempts < 1) out.add('$at: attempts < 1');
    }
    return out;
  }
}
