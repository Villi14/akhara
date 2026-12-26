// What the user configured: engines and the tournament setup, saved as one JSON file,
// and their translation into akhara's command line.

import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:maharajah_shared_ui/model/piece_themes.dart';

import 'protocol.dart';

class EngineEntry {
  String name;

  /// executable and arguments, as `cmd=` takes them (quotes group, backslash escapes)
  String command;

  /// working directory; empty = akhara's own
  String directory;

  /// the engine's protocol: `uci` or `xboard` (CECP)
  String protocol;

  /// xboard: "variant NAME" every game (`variant=`); empty = none
  String variant;

  /// the number of the board's first rank in the engine's moves (`ranks=`): 1, or 0 for
  /// engines that count from 0 (Pikafish, UCCI and xboard xiangqi engines)
  int ranks;

  /// options set by the user (name -> value), sent in this order
  Map<String, String> options;

  /// own time control "S[+I]"; empty = the tournament's
  String tc;
  bool restart;

  /// options the engine advertised when last probed (for the editor)
  List<EngineOption> advertised;

  EngineEntry({
    required this.name,
    required this.command,
    this.directory = '',
    this.protocol = 'uci',
    this.variant = '',
    this.ranks = 1,
    Map<String, String>? options,
    this.tc = '',
    this.restart = false,
    List<EngineOption>? advertised,
  }) : options = options ?? {},
       advertised = advertised ?? [];

  /// NNUE switched off for an engine that has the option.
  bool get xboard => protocol == 'xboard';

  /// Akhara Sparring (with arguments or without), found where the app keeps it.
  bool get builtIn => command.split(' ').first == sparringCommand;

  bool get nnueOff => options['Use NNUE']?.toLowerCase() == 'false';

  /// The name in standings and PGN: says when NNUE is off, so the same engine can play
  /// itself with and without it.
  String get displayName =>
      nnueOff && !name.contains('no NNUE') ? '$name (no NNUE)' : name;

  EngineEntry copy() => EngineEntry(
    name: name,
    command: command,
    directory: directory,
    protocol: protocol,
    variant: variant,
    ranks: ranks,
    options: Map.of(options),
    tc: tc,
    restart: restart,
    advertised: List.of(advertised),
  );

  /// A time control of its own that akhara refuses.
  bool get badTimeControl => tc.isNotEmpty && parseTimeControl(tc) == null;

  factory EngineEntry.fromJson(Map<String, dynamic> j) => EngineEntry(
    name: j['name'] as String? ?? '',
    command: j['command'] as String? ?? '',
    directory: j['directory'] as String? ?? '',
    protocol: j['protocol'] == 'xboard' ? 'xboard' : 'uci',
    variant: j['variant'] as String? ?? '',
    ranks: j['ranks'] == 0 ? 0 : 1,
    options: {
      for (final e in ((j['options'] as Map?) ?? {}).entries)
        e.key as String: e.value as String,
    },
    tc: j['tc'] as String? ?? '',
    restart: j['restart'] == true,
    advertised: [
      for (final o in (j['advertised'] as List?) ?? const [])
        EngineOption.fromJson(o as Map<String, dynamic>),
    ],
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'command': command,
    'directory': directory,
    'protocol': protocol,
    'variant': variant,
    'ranks': ranks,
    'options': options,
    'tc': tc,
    'restart': restart,
    'advertised': [for (final o in advertised) o.toJson()],
  };

  /// The fields of `--engine` (or of `--probe` without name=).
  List<String> engineFields({bool withName = true}) => [
    if (withName) 'name=$displayName',
    'cmd=$command',
    if (directory.isNotEmpty) 'dir=$directory',
    if (xboard) 'proto=xboard',
    if (xboard && variant.isNotEmpty) 'variant=$variant',
    if (ranks == 0) 'ranks=0',
    for (final e in options.entries) 'option.${e.key}=${e.value}',
    if (tc.isNotEmpty) 'tc=$tc',
    if (restart) 'restart=on',
  ];
}

/// The command of Akhara Sparring, the engine that comes with the app: a name, not a path,
/// because the app may move (an AppImage does at every start); AppController finds it.
const sparringCommand = 'akhara_sparring';

/// Akhara Sparring at full strength and a weaker one: engines for a first tournament.
List<EngineEntry> sparringEngines() => [
  EngineEntry(name: 'Akhara Sparring', command: sparringCommand),
  EngineEntry(
    name: 'Akhara Sparring (depth 4)',
    command: sparringCommand,
    options: {'Depth': '4'},
  ),
];

/// Quotes an executable path for `cmd=` when it contains spaces, quotes or backslashes.
String quoteCommandWord(String word) {
  if (!word.contains(RegExp(r'[\s"\\]'))) return word;
  return '"${word.replaceAll(r'\', r'\\').replaceAll('"', r'\"')}"';
}

enum TournamentFormat { roundRobin, gauntlet }

/// The usual SPRT bounds: does the first engine gain, or is it no weaker.
enum SprtPreset {
  gain(0, 5),
  noRegression(-5, 0);

  const SprtPreset(this.elo0, this.elo1);

  final double elo0, elo1;
}

/// Base and increment, in seconds, of a time control akhara takes (`parse_tc`), or its nodes
/// per move ("nodes=100000", no clock then), or null.
({double base, double increment, int nodes})? parseTimeControl(String text) {
  if (RegExp(r'^nodes=(\d{1,12})$').firstMatch(text) case final limit?) {
    final nodes = int.parse(limit[1]!);
    return nodes == 0 ? null : (base: 0, increment: 0, nodes: nodes);
  }
  final match = RegExp(
    r'^(\d+\.?\d*|\.\d+)(?:\+(\d+\.?\d*|\.\d+))?$',
  ).firstMatch(text);
  if (match == null) return null;
  final base = double.parse(match[1]!);
  final increment = double.parse(match[2] ?? '0');
  // akhara counts in milliseconds
  if ((base * 1000).round() <= 0 || base > 1e6 || increment > 1e6) return null;
  return (base: base, increment: increment, nodes: 0);
}

/// Where the games start.
enum OpeningsChoice {
  /// the game's start position
  start,

  /// akhara's own openings for the game ([TournamentSetup.builtInBook])
  book,

  /// akhara's own armies of the 17 pieces (Akhara's own game only)
  pieces17,

  /// the user's file ([TournamentSetup.openingsPath])
  file,
}

/// Ready-made settings for what the user wants to know ([TournamentSetup.mode]).
enum TournamentMode {
  /// a few games to watch
  quick(rounds: 2),

  /// how far apart the engines are
  exact(rounds: 100, drawMoveNumber: 40, drawMoveCount: 8, drawScore: 10),

  /// SPRT: is a new version better
  newVersion(rounds: 5000, drawMoveNumber: 40, drawMoveCount: 8, drawScore: 10);

  const TournamentMode({
    required this.rounds,
    this.drawMoveNumber = 0,
    this.drawMoveCount = 0,
    this.drawScore = 0,
  });

  final int rounds, drawMoveNumber, drawMoveCount, drawScore;
  static const resignMoveCount = 3, resignScore = 1000, maxMoves = 200;
}

class TournamentSetup {
  TournamentFormat format;
  int rounds;
  String tc;
  int timeMarginMs;
  int concurrency;
  String openingsPath;
  OpeningsChoice openings;
  bool randomOpenings;

  /// whether the game settings show the rest under Advanced
  bool advanced;
  String seed; // empty = random
  String event;
  String pgnPath; // empty = none

  /// the game: empty = Akhara's own (the 17-piece base), otherwise a Fairy-Stockfish
  /// variant (`--variant`), built in or from [variantFile] (`--variant-file`)
  String variant;
  String variantFile;
  // adjudication; 0 = off
  int drawMoveNumber, drawMoveCount, drawScore;
  int resignMoveCount, resignScore;
  int maxMoves;
  // SPRT (exactly two engines)
  bool sprt;
  double sprtElo0, sprtElo1, sprtAlpha, sprtBeta;

  /// The preset whose bounds are set, or null for the user's own bounds.
  /// Setting one leaves alpha and beta alone.
  SprtPreset? get sprtPreset {
    for (final p in SprtPreset.values) {
      if (p.elo0 == sprtElo0 && p.elo1 == sprtElo1) return p;
    }
    return null;
  }

  set sprtPreset(SprtPreset? preset) {
    if (preset == null) return;
    sprtElo0 = preset.elo0;
    sprtElo1 = preset.elo1;
  }

  /// names of the playing engines, in play order (the first is the gauntlet's)
  List<String> selected;

  TournamentSetup({
    this.format = TournamentFormat.roundRobin,
    this.rounds = 1,
    this.tc = '10+0.1',
    this.timeMarginMs = 0,
    this.concurrency = 1,
    this.openingsPath = '',
    OpeningsChoice? openings,
    this.randomOpenings = false,
    this.advanced = false,
    this.seed = '',
    this.event = 'Akhara',
    this.pgnPath = '',
    this.variant = '',
    this.variantFile = '',
    this.drawMoveNumber = 0,
    this.drawMoveCount = 0,
    this.drawScore = 0,
    this.resignMoveCount = 0,
    this.resignScore = 0,
    this.maxMoves = 0,
    this.sprt = false,
    this.sprtElo0 = 0,
    this.sprtElo1 = 5,
    this.sprtAlpha = 0.05,
    this.sprtBeta = 0.05,
    List<String>? selected,
  }) : selected = selected ?? [],
       openings =
           openings ??
           (openingsPath.isEmpty ? OpeningsChoice.start : OpeningsChoice.file);

  /// akhara's own openings for this game, or null when it has none.
  String? get builtInBook => switch (variant) {
    '' || 'chess' => 'chess',
    'fischerandom' => 'chess960',
    _ => null,
  };

  /// What `--openings` takes; null for the start position.
  String? get openingsArgument => switch (openings) {
    OpeningsChoice.start => null,
    OpeningsChoice.book =>
      builtInBook == null ? null : 'builtin:$builtInBook',
    OpeningsChoice.pieces17 => variant.isEmpty ? 'builtin:base17' : null,
    OpeningsChoice.file => openingsPath.isEmpty ? null : openingsPath,
  };

  /// The mode these settings are, or null for the user's own. The time control, the games
  /// at once and which openings are played are free in every mode.
  TournamentMode? get mode {
    for (final m in TournamentMode.values) {
      if (rounds == m.rounds &&
          drawMoveNumber == m.drawMoveNumber &&
          drawMoveCount == m.drawMoveCount &&
          drawScore == m.drawScore &&
          resignMoveCount == TournamentMode.resignMoveCount &&
          resignScore == TournamentMode.resignScore &&
          maxMoves == TournamentMode.maxMoves &&
          openings != OpeningsChoice.start &&
          sprt == (m == TournamentMode.newVersion) &&
          (!sprt || sprtPreset != null)) {
        return m;
      }
    }
    return null;
  }

  set mode(TournamentMode? m) {
    if (m == null) return;
    rounds = m.rounds;
    drawMoveNumber = m.drawMoveNumber;
    drawMoveCount = m.drawMoveCount;
    drawScore = m.drawScore;
    resignMoveCount = TournamentMode.resignMoveCount;
    resignScore = TournamentMode.resignScore;
    maxMoves = TournamentMode.maxMoves;
    if (openings == OpeningsChoice.start) openings = OpeningsChoice.book;
    randomOpenings = true;
    sprt = m == TournamentMode.newVersion;
    if (sprt) sprtPreset ??= SprtPreset.gain;
    // one game to watch, or many at once with half the processors left to the engines'
    // clocks
    concurrency = m == TournamentMode.quick
        ? 1
        : max(1, Platform.numberOfProcessors ~/ 2);
  }

  factory TournamentSetup.fromJson(Map<String, dynamic> j) {
    int i(String k, int d) => (j[k] as num?)?.toInt() ?? d;
    double f(String k, double d) => (j[k] as num?)?.toDouble() ?? d;
    String s(String k, String d) => j[k] as String? ?? d;
    final setup = TournamentSetup(
      format: j['format'] == 'gauntlet'
          ? TournamentFormat.gauntlet
          : TournamentFormat.roundRobin,
      rounds: i('rounds', 1),
      tc: s('tc', '10+0.1'),
      timeMarginMs: i('timeMarginMs', 0),
      concurrency: i('concurrency', 1),
      openingsPath: s('openingsPath', ''),
      openings: OpeningsChoice.values.asNameMap()[j['openings']],
      randomOpenings: j['randomOpenings'] == true,
      seed: s('seed', ''),
      event: s('event', 'Akhara'),
      pgnPath: s('pgnPath', ''),
      variant: s('variant', ''),
      variantFile: s('variantFile', ''),
      drawMoveNumber: i('drawMoveNumber', 0),
      drawMoveCount: i('drawMoveCount', 0),
      drawScore: i('drawScore', 0),
      resignMoveCount: i('resignMoveCount', 0),
      resignScore: i('resignScore', 0),
      maxMoves: i('maxMoves', 0),
      sprt: j['sprt'] == true,
      sprtElo0: f('sprtElo0', 0),
      sprtElo1: f('sprtElo1', 5),
      sprtAlpha: f('sprtAlpha', 0.05),
      sprtBeta: f('sprtBeta', 0.05),
      selected: [
        for (final n in (j['selected'] as List?) ?? const []) n as String,
      ],
    );
    // settings from before the modes: what the user set stays in sight
    setup.advanced = j['advanced'] as bool? ?? setup.mode == null;
    return setup;
  }

  Map<String, dynamic> toJson() => {
    'format': format == TournamentFormat.gauntlet ? 'gauntlet' : 'round-robin',
    'rounds': rounds,
    'tc': tc,
    'timeMarginMs': timeMarginMs,
    'concurrency': concurrency,
    'openings': openings.name,
    'openingsPath': openingsPath,
    'advanced': advanced,
    'randomOpenings': randomOpenings,
    'seed': seed,
    'event': event,
    'pgnPath': pgnPath,
    'variant': variant,
    'variantFile': variantFile,
    'drawMoveNumber': drawMoveNumber,
    'drawMoveCount': drawMoveCount,
    'drawScore': drawScore,
    'resignMoveCount': resignMoveCount,
    'resignScore': resignScore,
    'maxMoves': maxMoves,
    'sprt': sprt,
    'sprtElo0': sprtElo0,
    'sprtElo1': sprtElo1,
    'sprtAlpha': sprtAlpha,
    'sprtBeta': sprtBeta,
    'selected': selected,
  };

  /// An engine's `--engine` fields with the game told to it, unless the user set it
  /// already: a UCI engine gets VariantPath (before) and UCI_Variant (after its own
  /// options), an xboard engine `variant=`.
  List<String> engineFields(EngineEntry engine) {
    final fields = engine.engineFields();
    if (variant.isEmpty) return fields;
    if (engine.xboard) {
      return [
        ...fields,
        if (engine.variant.isEmpty) 'variant=$variant',
      ];
    }
    final firstOption = fields.indexWhere((f) => f.startsWith('option.'));
    final at = firstOption < 0
        ? fields.indexWhere((f) => f.startsWith('tc=') || f == 'restart=on')
        : firstOption;
    final insert = at < 0 ? fields.length : at;
    return [
      ...fields.sublist(0, insert),
      if (variantFile.isNotEmpty && !engine.options.containsKey('VariantPath'))
        'option.VariantPath=$variantFile',
      ...fields.sublist(insert),
      if (!engine.options.containsKey('UCI_Variant'))
        'option.UCI_Variant=$variant',
    ];
  }

  /// An xboard engine would play by nodes per move, which its protocol does not have.
  bool nodesNeedUci(List<EngineEntry> engines) => engines.any(
    (e) =>
        e.xboard &&
        (parseTimeControl(e.tc.isEmpty ? tc : e.tc)?.nodes ?? 0) > 0,
  );

  /// The seed is used and is no number akhara takes.
  bool get badSeed =>
      openingsArgument != null &&
      randomOpenings &&
      seed.isNotEmpty &&
      !RegExp(r'^\d{1,19}$').hasMatch(seed);

  /// Openings from a file, and no file.
  bool get noOpeningsFile =>
      openings == OpeningsChoice.file &&
      (openingsPath.isEmpty || !File(openingsPath).existsSync());

  /// SPRT bounds akhara refuses (`sprt_status`).
  bool get badSprt =>
      sprt &&
      !(sprtElo0 < sprtElo1 &&
          [sprtAlpha, sprtBeta].every((p) => p > 0 && p < 0.5));

  /// The number of games between these engines (SPRT may stop earlier) and about how long
  /// they take (unknown with nodes per move), or null when they cannot be played. An engine is taken to spend 0.85 of the
  /// clock it gets for 60 moves: 67 games of Fairy-Stockfish and Maharajah at short time
  /// controls took 0.70 to 0.92 of it.
  ({int games, Duration? time})? estimate(List<EngineEntry> engines) {
    if (engines.length < 2) return null;
    final moves = maxMoves > 0 ? min(60, maxMoves) : 60;
    final clocks = <double>[];
    var clock = true;
    for (final e in engines) {
      final control = parseTimeControl(e.tc.isEmpty ? tc : e.tc);
      if (control == null) return null;
      if (control.nodes > 0) clock = false;
      clocks.add(0.85 * (control.base + control.increment * moves));
    }
    var pairs = 0;
    var seconds = 0.0, longest = 0.0;
    for (var i = 0; i < clocks.length; i++) {
      if (format == TournamentFormat.gauntlet && i > 0) break;
      for (var j = i + 1; j < clocks.length; j++) {
        pairs++;
        seconds += clocks[i] + clocks[j];
        longest = max(longest, clocks[i] + clocks[j]);
      }
    }
    final wall = max(longest, seconds * 2 * rounds / concurrency);
    return (
      games: pairs * 2 * rounds,
      time: clock ? Duration(milliseconds: (wall * 1000).round()) : null,
    );
  }

  /// akhara's arguments for these engines (in this order), --json included.
  List<String> arguments(List<EngineEntry> engines) {
    String n(double v) =>
        v == v.roundToDouble() ? v.toInt().toString() : v.toString();
    final openingsFile = openingsArgument;
    return [
      '--json',
      '--hold-on-trouble',
      for (final e in engines) ...['--engine', ...engineFields(e)],
      if (variant.isNotEmpty) ...['--variant', variant],
      if (variant.isNotEmpty && variantFile.isNotEmpty) ...[
        '--variant-file',
        variantFile,
      ],
      '--tournament',
      format == TournamentFormat.gauntlet ? 'gauntlet' : 'round-robin',
      '--rounds',
      '$rounds',
      '--tc',
      tc,
      if (timeMarginMs > 0) ...['--timemargin', '$timeMarginMs'],
      if (concurrency > 1) ...['--concurrency', '$concurrency'],
      if (openingsFile != null) ...[
        '--openings',
        openingsFile,
        if (randomOpenings) 'order=random',
      ],
      if (openingsFile != null && randomOpenings && seed.isNotEmpty) ...[
        '--seed',
        seed,
      ],
      if (event.isNotEmpty) ...['--event', event],
      if (pgnPath.isNotEmpty) ...['--pgnout', pgnPath],
      if (drawMoveCount > 0) ...[
        '--draw',
        'movenumber=$drawMoveNumber',
        'movecount=$drawMoveCount',
        'score=$drawScore',
      ],
      if (resignMoveCount > 0) ...[
        '--resign',
        'movecount=$resignMoveCount',
        'score=$resignScore',
      ],
      if (maxMoves > 0) ...['--maxmoves', '$maxMoves'],
      if (sprt && engines.length == 2) ...[
        '--sprt',
        'elo0=${n(sprtElo0)}',
        'elo1=${n(sprtElo1)}',
        'alpha=${n(sprtAlpha)}',
        'beta=${n(sprtBeta)}',
      ],
    ];
  }
}

/// Maharajah_ui's defaults (user_preferences.dart).
const defaultThemeName = 'Ocean';
const defaultBoardThemeName = 'Mahogany';

class AppSettings {
  /// path of the akhara binary; empty = found automatically (see AkharaBinary)
  String akharaPath;

  /// screen theme name (Maharajah_ui's themeList)
  String themeName;

  /// board theme name (Maharajah_ui's boardThemeList)
  String boardTheme;

  /// piece set name (maharajah_shared_ui's pieceThemes)
  String pieceTheme;

  /// the language picked in Settings, or empty to follow the system
  String languageCode;

  /// the docs were read through (or closed) once: they open first until then
  bool hasSeenOnboarding;
  List<EngineEntry> engines;
  TournamentSetup tournament;

  AppSettings({
    this.akharaPath = '',
    this.themeName = defaultThemeName,
    this.boardTheme = defaultBoardThemeName,
    this.pieceTheme = defaultPieceTheme,
    this.languageCode = '',
    this.hasSeenOnboarding = false,
    List<EngineEntry>? engines,
    TournamentSetup? tournament,
  }) : engines = engines ?? [],
       tournament = tournament ?? TournamentSetup();

  factory AppSettings.fromJson(Map<String, dynamic> j) => AppSettings(
    akharaPath: j['akharaPath'] as String? ?? '',
    themeName: j['themeName'] as String? ?? defaultThemeName,
    boardTheme: j['boardTheme'] as String? ?? defaultBoardThemeName,
    pieceTheme: j['pieceTheme'] as String? ?? defaultPieceTheme,
    languageCode: j['languageCode'] as String? ?? '',
    hasSeenOnboarding: j['hasSeenOnboarding'] == true,
    engines: [
      for (final e in (j['engines'] as List?) ?? const [])
        EngineEntry.fromJson(e as Map<String, dynamic>),
    ],
    tournament: j['tournament'] is Map<String, dynamic>
        ? TournamentSetup.fromJson(j['tournament'] as Map<String, dynamic>)
        : null,
  );

  Map<String, dynamic> toJson() => {
    'akharaPath': akharaPath,
    'themeName': themeName,
    'boardTheme': boardTheme,
    'pieceTheme': pieceTheme,
    'languageCode': languageCode,
    'hasSeenOnboarding': hasSeenOnboarding,
    'engines': [for (final e in engines) e.toJson()],
    'tournament': tournament.toJson(),
  };

  static Future<AppSettings> load(File file) async {
    try {
      if (await file.exists()) {
        return AppSettings.fromJson(
          jsonDecode(await file.readAsString()) as Map<String, dynamic>,
        );
      }
    } on FormatException {
      // a damaged file starts over; the old one is kept beside it
      await file.copy('${file.path}.bad');
      return AppSettings();
    }
    // the first run: a tournament that can start at once
    final engines = sparringEngines();
    return AppSettings(
      engines: engines,
      tournament: TournamentSetup(selected: [for (final e in engines) e.name])
        ..mode = TournamentMode.quick,
    );
  }

  Future<void> save(File file) async {
    await file.parent.create(recursive: true);
    final tmp = File('${file.path}.tmp');
    await tmp.writeAsString(
      const JsonEncoder.withIndent('  ').convert(toJson()),
    );
    await tmp.rename(file.path);
  }

  /// [base], or [base] with the first number after it that no engine has.
  String uniqueEngineName(String base) {
    var name = base;
    for (var i = 2; engines.any((e) => e.name == name); ++i) {
      name = '$base $i';
    }
    return name;
  }

  /// Renames [engine], in the tournament's selection too.
  void renameEngine(EngineEntry engine, String name) {
    final old = engine.name;
    engine.name = name;
    final at = tournament.selected.indexOf(old);
    if (at >= 0) tournament.selected[at] = name;
  }

  /// A copy of [engine] under a free name, right after it in the list; when
  /// [play], it also plays, right after [engine] if that one plays.
  EngineEntry duplicateEngine(EngineEntry engine, {bool play = false}) {
    final copy = engine.copy()..name = uniqueEngineName(engine.name);
    engines.insert(engines.indexOf(engine) + 1, copy);
    if (play) {
      final at = tournament.selected.indexOf(engine.name);
      tournament.selected.insert(
        at >= 0 ? at + 1 : tournament.selected.length,
        copy.name,
      );
    }
    return copy;
  }

  /// The selected engines, in the tournament's order (unknown names skipped).
  List<EngineEntry> selectedEngines() => [
    for (final name in tournament.selected)
      ...engines.where((e) => e.name == name).take(1),
  ];
}
