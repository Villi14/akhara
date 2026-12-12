import 'dart:convert';
import 'dart:io';

import 'workspace.dart';

/// The engines a scenario can name. Each `fsf` kind is Fairy-Stockfish with one of the
/// two variant files (see fsf/akhara_lab.ini for why there are two).
const engineKinds = {
  'maharajah': 'Maharajah (MaharajahCXX): orthodox pieces and A, C, M, per-side rules',
  'fsf': 'Fairy-Stockfish with referee/fsf/akhara17.ini: all 17 pieces, promotes to N B R Q',
  'fsf-variant': 'Fairy-Stockfish with lab/fsf/akhara_lab.ini: also promotes to A, C, M',
  'fsf-maharajah': "Fairy-Stockfish with referee/fsf/maharajah.ini: Maharajah's per-side rules (FEN fields 7/8)",
  'fsf-17sides': 'Fairy-Stockfish with akhara17.ini, akhara17sides: all 17 pieces and the per-side rules',
  'sparring': 'Akhara Sparring (referee/sparring): small alpha-beta engine, all 17 pieces, UCI',
  'fairymax': "Fairy-Max (H.G. Muller): xboard, the variants of its fmax.ini (\"variant\" names one)",
  'sjaak': 'Sjaak II (Evert Glebbeek): xboard, many built-in variants',
  'microchess': 'MicroChess (Maksim Korzh): xboard protocol version 1, orthodox chess from the start position, fixed depth',
  'pikafish': 'Pikafish: UCI, xiangqi only',
  'stockfish': 'Stockfish: UCI, orthodox chess only',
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
  'resignation',
  'false_claim',
  'variant_rule',
};

/// Kinds that speak only xboard; the others speak UCI unless "proto" says otherwise.
const _xboardKinds = {'fairymax', 'sjaak', 'microchess'};

class LabEngine {
  LabEngine({
    required this.kind,
    this.name,
    this.options = const {},
    this.tc,
    this.args = const [],
    String? proto,
    this.variant,
    int? ranks,
  }) : ranks = ranks ?? (kind == 'pikafish' ? 0 : 1),
       proto = proto ?? (_xboardKinds.contains(kind) ? 'xboard' : 'uci');

  factory LabEngine.fromJson(Map<String, dynamic> j) => LabEngine(
    kind: j['engine'] as String,
    name: j['name'] as String?,
    options: {for (final e in ((j['options'] ?? {}) as Map).entries) e.key as String: '${e.value}'},
    tc: j['tc'] as String?,
    args: [for (final a in (j['args'] ?? []) as List) a as String],
    proto: j['proto'] as String?,
    variant: j['variant'] as String?,
    ranks: j['ranks'] as int?,
  );

  final String kind;
  final String? name;
  final Map<String, String> options;
  final String? tc;
  final List<String> args;

  /// uci or xboard
  final String proto;

  /// the engine's own name of the game, when it differs from the scenario's variant
  final String? variant;

  /// the number of the first rank in the engine's moves (Pikafish, and Sjaak II in
  /// xiangqi: 0)
  final int ranks;

  String get displayName =>
      name ??
      switch (kind) {
        'maharajah' => 'Maharajah',
        'fsf' || 'fsf-variant' || 'fsf-maharajah' || 'fsf-17sides' => 'Fairy-Stockfish',
        'sparring' => 'Akhara Sparring',
        'fairymax' => 'Fairy-Max',
        'sjaak' => 'Sjaak II',
        'microchess' => 'MicroChess',
        'pikafish' => 'Pikafish',
        'stockfish' => 'Stockfish',
        'fake' => 'FakeEngine',
        _ => 'Missing engine',
      };

  /// The `--engine` fields for akhara. [game] is the scenario's Fairy-Stockfish variant
  /// (null: Akhara's own game), [variantFile] the variants.ini it comes from.
  List<String> fields(Workspace ws, {String? game, String? variantFile}) {
    String quoted(String path) => path.contains(' ') ? '"$path"' : path;
    final told = variant ?? game;
    // (command, VariantPath, UCI_Variant) for a UCI engine; xboard engines get variant=
    final (cmd, variantPath, uciVariant) = switch (kind) {
      'maharajah' => (quoted(ws.maharajah), null, null),
      'fsf' when game == null => (quoted(ws.fsf), '${ws.repo.path}/referee/fsf/akhara17.ini', 'akhara17'),
      'fsf' => (quoted(ws.fsf), variantFile, told),
      'fsf-variant' => (quoted(ws.fsf), '${ws.lab.path}/fsf/akhara_lab.ini', 'akhara_lab'),
      'fsf-maharajah' => (quoted(ws.fsf), '${ws.repo.path}/referee/fsf/maharajah.ini', 'maharajah'),
      'fsf-17sides' => (quoted(ws.fsf), '${ws.repo.path}/referee/fsf/akhara17.ini', 'akhara17sides'),
      'sparring' => (quoted(ws.sparring), null, null),
      'fairymax' => ('${quoted(ws.fairymax)} ${quoted(ws.fairymaxIni)}', null, null),
      'sjaak' => (quoted(ws.sjaak), null, null),
      'microchess' => (quoted(ws.microchess), null, null),
      'pikafish' => (quoted(ws.pikafish), null, null),
      'stockfish' => (quoted(ws.stockfish), null, null),
      'fake' => ([quoted(ws.fake), ...args].join(' '), null, null),
      _ => (quoted('${ws.lab.path}/build/no-such-engine'), null, null),
    };
    final xboard = proto == 'xboard';
    return [
      'name=$displayName',
      'cmd=$cmd',
      if (xboard) 'proto=xboard',
      if (ranks != 1) 'ranks=$ranks',
      if (variantPath != null) 'option.VariantPath=$variantPath',
      if (xboard && told != null && kind != 'fake') 'variant=$told',
      if (!xboard && uciVariant != null) 'option.UCI_Variant=$uciVariant',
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
    this.variant,
    this.variantFile,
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
    variant: j['variant'] as String?,
    variantFile: j['variantFile'] as String?,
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

  /// the game: a Fairy-Stockfish variant (`--variant`), null for Akhara's own; from
  /// [variantFile] (a variants.ini, relative to the repository) when it is not built in
  final String? variant, variantFile;
  final List<String> args;

  /// send `stop` once a move of this ply number arrives
  final int? stopAfterPlies;
  final int timeoutSeconds, attempts;
  final Expectation expect;

  /// akhara's arguments.
  String? _variantPath(Workspace ws) => variantFile == null ? null : '${ws.repo.path}/$variantFile';

  List<String> arguments(Workspace ws) => [
    '--json',
    if (_variantPath(ws) case final path?) ...['--variant-file', path],
    if (variant != null) ...['--variant', variant!],
    for (final e in engines) ...['--engine', ...e.fields(ws, game: variant, variantFile: _variantPath(ws))],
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
      if (s.engines.map((e) => e.proto).toSet().length > 1) out.add('$at: engines of different protocols');
      for (final e in s.engines) {
        if (e.proto != 'uci' && e.proto != 'xboard') out.add('$at: proto "${e.proto}"');
        if (_xboardKinds.contains(e.kind) && e.proto != 'xboard') out.add('$at: ${e.kind} speaks only xboard');
        if (e.kind == 'microchess' && (s.variant ?? s.fen ?? s.openings) != null) {
          out.add('$at: microchess plays only chess from the start position');
        }
      }
      if (s.variantFile != null && s.variant == null) out.add('$at: variantFile without variant');
      if (s.variantFile != null && !File('${ws.repo.path}/${s.variantFile}').existsSync())
        out.add('$at: no file ${s.variantFile}');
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
