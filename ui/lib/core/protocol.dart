// The events of `akhara --json` (docs/PROTOCOL.md), parsed from one line each.

import 'dart:convert';

sealed class AkharaEvent {
  const AkharaEvent();

  /// Parses one stdout line; null for a line that is not a JSON object with "event"
  /// (unknown events become [UnknownEvent], so a newer core does not break the UI).
  static AkharaEvent? parse(String line) {
    final Object? decoded;
    try {
      decoded = jsonDecode(line);
    } on FormatException {
      return null;
    }
    if (decoded is! Map<String, dynamic>) return null;
    final j = decoded;
    final event = j['event'];
    if (event is! String) return null;
    return switch (event) {
      'engine' => EngineInfo.fromJson(j),
      'game' => GameInfo.fromJson(j),
      'variants' => VariantsList(
        [for (final v in (j['variants'] as List?) ?? const []) v as String],
        [for (final v in (j['file'] as List?) ?? const []) v as String],
      ),
      'seed' => SeedEvent(_int(j['seed'])),
      'tournament_started' => TournamentStarted([
        for (final p in j['schedule'] as List)
          ScheduledGame.fromJson(p as Map<String, dynamic>),
      ]),
      'game_started' => GameStarted.fromJson(j),
      'move' => MovePlayed.fromJson(j),
      'game_finished' => GameFinished.fromJson(j),
      'game_cancelled' => GameCancelled(_int(j['game'])),
      'game_paused' => GamePaused(_int(j['game'])),
      'game_resumed' => GameResumed(_int(j['game'])),
      'standings' => StandingsUpdated(
        _int(j['after_game']),
        _standings(j['standings']),
      ),
      'sprt' => SprtUpdated.fromJson(j),
      'warning' => switch (EngineWarningKind.of(j['kind'])) {
        final kind? => EngineWarning(
          kind,
          j['engine'] as String? ?? '',
          game: j['game'] as String? ?? '',
          value: j['value'] as String? ?? '',
          held: j['held'] == true,
        ),
        null => UnknownEvent(event),
      },
      'tournament_finished' => TournamentFinished(
        j['cancelled'] == true,
        _standings(j['standings']),
      ),
      'error' => ErrorEvent(j['message'] as String? ?? 'unknown error'),
      _ => UnknownEvent(event),
    };
  }
}

int _int(Object? v) => (v as num).toInt();
double? _double(Object? v) => v == null ? null : (v as num).toDouble();
List<Standing> _standings(Object? v) => [
  for (final s in v as List) Standing.fromJson(s as Map<String, dynamic>),
];

class EngineOption {
  final String name;
  final String type; // check, spin, combo, button, string
  final String defaultValue;
  final int? min, max;
  final List<String> vars;

  const EngineOption({
    required this.name,
    required this.type,
    this.defaultValue = '',
    this.min,
    this.max,
    this.vars = const [],
  });

  factory EngineOption.fromJson(Map<String, dynamic> j) => EngineOption(
    name: j['name'] as String,
    type: j['type'] as String,
    defaultValue: j['default'] as String? ?? '',
    min: (j['min'] as num?)?.toInt(),
    max: (j['max'] as num?)?.toInt(),
    vars: [for (final v in (j['vars'] as List?) ?? const []) v as String],
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'type': type,
    'default': defaultValue,
    'min': ?min,
    'max': ?max,
    if (vars.isNotEmpty) 'vars': vars,
  };
}

class EngineInfo extends AkharaEvent {
  final String name, author;
  final List<EngineOption> options;
  const EngineInfo(this.name, this.author, this.options);

  factory EngineInfo.fromJson(Map<String, dynamic> j) =>
      EngineInfo(j['name'] as String? ?? '', j['author'] as String? ?? '', [
        for (final o in j['options'] as List)
          EngineOption.fromJson(o as Map<String, dynamic>),
      ]);
}

/// One piece of the game: its FEN letter (uppercase = White), name and moves (Betza).
class PieceInfo {
  final String letter, name, betza;
  const PieceInfo(this.letter, this.name, this.betza);
}

/// The game a tournament plays (`game`, the first event): the board's size, whether
/// captured pieces go to a hand, and its pieces. [variant] empty = Akhara's own game.
class GameInfo extends AkharaEvent {
  final String variant;

  /// How the board is drawn (Fairy-Stockfish's variantTemplate): `xiangqi` and
  /// `janggi` put the pieces on the points of a grid with palaces (xiangqi also has the
  /// river), `shogi` draws shogi pieces; anything else is a chessboard.
  final String boardStyle;
  final int files, ranks;
  final bool hands;
  final String startFen;
  final List<PieceInfo> pieces;
  const GameInfo({
    this.variant = '',
    this.boardStyle = '',
    this.files = 8,
    this.ranks = 8,
    this.hands = false,
    this.startFen = '',
    this.pieces = const [],
  });

  factory GameInfo.fromJson(Map<String, dynamic> j) => GameInfo(
    variant: j['variant'] as String? ?? '',
    boardStyle: j['board_style'] as String? ?? '',
    files: (j['files'] as num?)?.toInt() ?? 8,
    ranks: (j['ranks'] as num?)?.toInt() ?? 8,
    hands: j['hands'] == true,
    startFen: j['start_fen'] as String? ?? '',
    pieces: [
      for (final p in (j['pieces'] as List?) ?? const [])
        PieceInfo(
          (p as Map<String, dynamic>)['letter'] as String? ?? '',
          p['name'] as String? ?? '',
          p['betza'] as String? ?? '',
        ),
    ],
  );

  /// Akhara's own game, as an older core that sends no `game` event plays it.
  static const akhara = GameInfo();

  /// Pieces on the points of a grid with palaces, not in squares.
  bool get onPoints => boardStyle == 'xiangqi' || boardStyle == 'janggi';
}

/// `akhara --variants`: every variant --variant takes, and the ones of --variant-file.
class VariantsList extends AkharaEvent {
  final List<String> variants, file;
  const VariantsList(this.variants, this.file);
}

class SeedEvent extends AkharaEvent {
  final int seed;
  const SeedEvent(this.seed);
}

class ScheduledGame {
  final int game, round, white, black;
  final String fen;
  const ScheduledGame(this.game, this.round, this.white, this.black, this.fen);
  factory ScheduledGame.fromJson(Map<String, dynamic> j) => ScheduledGame(
    _int(j['game']),
    _int(j['round']),
    _int(j['white']),
    _int(j['black']),
    j['fen'] as String,
  );
}

class TournamentStarted extends AkharaEvent {
  final List<ScheduledGame> schedule;
  const TournamentStarted(this.schedule);
}

class GameStarted extends AkharaEvent {
  final int game;
  final String round, white, black, fen, whiteTc, blackTc;
  final int whiteClockMs, blackClockMs;
  const GameStarted({
    required this.game,
    required this.round,
    required this.white,
    required this.black,
    required this.fen,
    required this.whiteTc,
    required this.blackTc,
    required this.whiteClockMs,
    required this.blackClockMs,
  });
  factory GameStarted.fromJson(Map<String, dynamic> j) => GameStarted(
    game: _int(j['game']),
    round: j['round'] as String,
    white: j['white'] as String,
    black: j['black'] as String,
    fen: j['fen'] as String,
    whiteTc: j['white_tc'] as String,
    blackTc: j['black_tc'] as String,
    whiteClockMs: _int(j['white_clock_ms']),
    blackClockMs: _int(j['black_clock_ms']),
  );
}

/// An engine's evaluation from the mover's side: centipawns, or mate in [mate] moves
/// (negative = being mated).
class Score {
  final int? cp, mate;

  /// The search depth the engine reported with it; null when it gave none.
  final int? depth;
  const Score({this.cp, this.mate, this.depth});
  static Score? fromJson(Object? j) {
    if (j is! Map<String, dynamic>) return null;
    return Score(
      cp: (j['cp'] as num?)?.toInt(),
      mate: (j['mate'] as num?)?.toInt(),
      depth: (j['depth'] as num?)?.toInt(),
    );
  }

  /// The same evaluation from the other side.
  Score get flipped => Score(
    cp: cp == null ? null : -cp!,
    mate: mate == null ? null : -mate!,
    depth: depth,
  );

  /// Above 0 when it favours the side it is from, below when it is against.
  int get sign => mate != null
      ? mate!.sign
      : (cp ?? 0).abs() <= drawishCp
      ? 0
      : (cp ?? 0).sign;

  /// Up to this many centipawns either way reads as level.
  static const drawishCp = 30;

  /// "+0.25", "-1.40", "#3", "#-2"
  String format() {
    if (mate != null) return '#$mate';
    final v = (cp ?? 0) / 100;
    return '${v >= 0 ? '+' : ''}${v.toStringAsFixed(2)}';
  }
}

class MovePlayed extends AkharaEvent {
  final int game, ply;
  final String uci, san, fen;
  final Score? score;
  final int timeMs, whiteClockMs, blackClockMs;
  const MovePlayed({
    required this.game,
    required this.ply,
    required this.uci,
    required this.san,
    required this.fen,
    required this.score,
    required this.timeMs,
    required this.whiteClockMs,
    required this.blackClockMs,
  });
  factory MovePlayed.fromJson(Map<String, dynamic> j) => MovePlayed(
    game: _int(j['game']),
    ply: _int(j['ply']),
    uci: j['uci'] as String,
    san: j['san'] as String,
    fen: j['fen'] as String,
    score: Score.fromJson(j['score']),
    timeMs: _int(j['time_ms']),
    whiteClockMs: _int(j['white_clock_ms']),
    blackClockMs: _int(j['black_clock_ms']),
  );
}

class GameFinished extends AkharaEvent {
  final int game;
  final String result, termination, reason, detail, pgn;
  const GameFinished({
    required this.game,
    required this.result,
    required this.termination,
    required this.reason,
    required this.detail,
    required this.pgn,
  });
  factory GameFinished.fromJson(Map<String, dynamic> j) => GameFinished(
    game: _int(j['game']),
    result: j['result'] as String,
    termination: j['termination'] as String,
    reason: j['reason'] as String? ?? '',
    detail: j['detail'] as String? ?? '',
    pgn: j['pgn'] as String? ?? '',
  );
}

class GameCancelled extends AkharaEvent {
  final int game;
  const GameCancelled(this.game);
}

/// The game waits for `resume` before its next move; its clocks stand still.
class GamePaused extends AkharaEvent {
  final int game;
  const GamePaused(this.game);
}

/// The paused game goes on: the side to move's clock runs again.
class GameResumed extends AkharaEvent {
  final int game;
  const GameResumed(this.game);
}

class Standing {
  final String name;
  final int wins, draws, losses;
  final double points;
  final double? elo, margin;
  final double los;
  const Standing({
    required this.name,
    required this.wins,
    required this.draws,
    required this.losses,
    required this.points,
    this.elo,
    this.margin,
    this.los = 0.5,
  });
  int get games => wins + draws + losses;
  factory Standing.fromJson(Map<String, dynamic> j) => Standing(
    name: j['name'] as String,
    wins: _int(j['wins']),
    draws: _int(j['draws']),
    losses: _int(j['losses']),
    points: _double(j['points'])!,
    elo: _double(j['elo']),
    margin: _double(j['margin']),
    los: _double(j['los']) ?? 0.5,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'wins': wins,
    'draws': draws,
    'losses': losses,
    'points': points,
    'elo': ?elo,
    'margin': ?margin,
    'los': los,
  };

  /// Best first, as akhara's own table (`ranked`, Tournament.cpp): score percentage, then
  /// points, then the given order; engines without a game last. By points alone the first
  /// engine of a gauntlet, which plays in every game, would lead whatever its results.
  static List<Standing> ranked(List<Standing> standings) {
    // List.sort does not keep the order of equals
    final list = standings.indexed.toList();
    list.sort((one, two) {
      final (i, a) = one;
      final (j, b) = two;
      if ((a.games == 0) != (b.games == 0)) return a.games == 0 ? 1 : -1;
      final rate = (b.points * a.games).compareTo(a.points * b.games);
      if (rate != 0) return rate;
      final points = b.points.compareTo(a.points);
      return points != 0 ? points : i.compareTo(j);
    });
    return [for (final (_, s) in list) s];
  }
}

class StandingsUpdated extends AkharaEvent {
  final int afterGame;
  final List<Standing> standings;
  const StandingsUpdated(this.afterGame, this.standings);
}

class SprtUpdated extends AkharaEvent {
  final double llr, lower, upper;
  final String? decision; // "H0", "H1" or null
  const SprtUpdated({
    required this.llr,
    required this.lower,
    required this.upper,
    this.decision,
  });

  factory SprtUpdated.fromJson(Map<String, dynamic> j) => SprtUpdated(
    llr: _double(j['llr'])!,
    lower: _double(j['lower'])!,
    upper: _double(j['upper'])!,
    decision: j['decision'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'llr': llr,
    'lower': lower,
    'upper': upper,
    'decision': ?decision,
  };
}

enum EngineWarningKind {
  noVariant('no_variant'),
  otherVariant('other_variant'),
  noChess960('no_chess960'),
  repeatedFailures('repeated_failures'),

  /// games could not be written to the PGN file ([EngineWarning.value]); akhara tries again
  pgnUnwritten('pgn_unwritten'),

  /// the tournament is over and the PGN file still lacks games
  pgnIncomplete('pgn_incomplete');

  const EngineWarningKind(this.code);

  /// its name in the protocol
  final String code;

  static EngineWarningKind? of(Object? code) =>
      values.where((k) => k.code == code).firstOrNull;
}

/// An engine that does not seem to play the tournament's game, or keeps failing, or a PGN
/// file that cannot be written ([engine] is then empty). [held]:
/// the tournament waits for `resume` or `stop`.
class EngineWarning extends AkharaEvent {
  final EngineWarningKind kind;
  final String engine, game, value;
  final bool held;
  const EngineWarning(
    this.kind,
    this.engine, {
    this.game = '',
    this.value = '',
    this.held = false,
  });
}

class TournamentFinished extends AkharaEvent {
  final bool cancelled;
  final List<Standing> standings;
  const TournamentFinished(this.cancelled, this.standings);
}

class ErrorEvent extends AkharaEvent {
  final String message;
  const ErrorEvent(this.message);
}

class UnknownEvent extends AkharaEvent {
  final String name;
  const UnknownEvent(this.name);
}
