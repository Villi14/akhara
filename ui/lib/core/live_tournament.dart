// The tournament as the UI shows it, built from akhara's events.

import 'dart:math';

import 'package:flutter/foundation.dart';

import 'protocol.dart';

class LiveMove {
  final String san, uci;

  /// the position after the move
  final String fen;
  final Score? score;
  final int timeMs;
  const LiveMove(this.san, this.uci, this.fen, this.score, this.timeMs);

  /// SAN marks a check with + and a mate with #.
  bool get givesCheck => san.endsWith('+') || san.endsWith('#');
}

class LiveGame {
  final int number;
  final String round, white, black, startFen, whiteTc, blackTc;
  String fen;
  int whiteClockMs, blackClockMs;

  /// when the clocks above were reported (the side to move's clock runs from here)
  DateTime clockTime;

  /// The game waits on a paused tournament: no clock runs.
  bool paused = false;
  final List<LiveMove> moves = [];
  GameFinished? finished;

  LiveGame(GameStarted e, DateTime now)
    : number = e.game,
      round = e.round,
      white = e.white,
      black = e.black,
      startFen = e.fen,
      whiteTc = e.whiteTc,
      blackTc = e.blackTc,
      fen = e.fen,
      whiteClockMs = e.whiteClockMs,
      blackClockMs = e.blackClockMs,
      clockTime = now;

  bool get whiteToMove => fen.split(' ').elementAtOrNull(1) != 'b';

  /// The position after [ply] moves (0: the start).
  String fenAt(int ply) => ply == 0 ? startFen : moves[ply - 1].fen;
  String? get lastMove => moves.isEmpty ? null : moves.last.uci;

  /// Both clocks now: the side to move's keeps running while the game is on.
  (int white, int black) clocksAt(DateTime now) {
    if (finished != null || paused) return (whiteClockMs, blackClockMs);
    final running = now.difference(clockTime).inMilliseconds;
    return whiteToMove
        ? (whiteClockMs - running, blackClockMs)
        : (whiteClockMs, blackClockMs - running);
  }

  bool get _whiteStarts => startFen.split(' ').elementAtOrNull(1) != 'b';

  /// Whether the move at [index] was White's.
  bool playedByWhite(int index) => (index % 2 == 0) == _whiteStarts;

  /// The score of move [index] from White's side (engines report their own).
  Score? whiteScore(int index) {
    final score = moves[index].score;
    if (score == null) return null;
    return playedByWhite(index) ? score : score.flipped;
  }

  /// Maharajah_ui's PositionEvaluation.logisticK: centipawns to an expected
  /// result (lichess's value for chess is 0.00368).
  static const double _logisticK = 0.00375;

  /// White's expected result (0..1) after move [index], as its engine sees it.
  double? _whiteShare(int index) => switch (whiteScore(index)) {
    null => null,
    Score(mate: final mate?) => mate > 0 ? 1.0 : 0.0,
    final s => 1 / (1 + exp(-_logisticK * (s.cp ?? 0))),
  };

  /// White's expected result in every position for the evaluation graph, the
  /// start (even) first. The two engines take turns and see the same position
  /// differently, so each move's share is the mean of its own and the move
  /// before it: one of each engine, without the saw's teeth between them. A
  /// mate is shown at once. A move without a score keeps the last share: an
  /// engine that gives none (MicroChess) leaves the line to its opponent.
  /// Null before the first score, so two such engines draw no line.
  List<double?> get whiteShares {
    final shares = <double?>[if (moves.isNotEmpty) 0.5];
    double? last;
    for (var i = 0; i < moves.length; ++i) {
      last = switch ((_whiteShare(i), i == 0 ? null : _whiteShare(i - 1))) {
        (final share?, final before?) when whiteScore(i)!.mate == null =>
          (share + before) / 2,
        (final share?, _) => share,
        (null, _) => last,
      };
      shares.add(last);
    }
    return shares;
  }

  /// The index of each side's last move among the first [count] moves.
  int? lastMoveOf({required bool white, int? count}) {
    for (var i = (count ?? moves.length) - 1; i >= 0; --i) {
      if (playedByWhite(i) == white) return i;
    }
    return null;
  }
}

class LiveTournament extends ChangeNotifier {
  final List<String> engineNames;
  List<ScheduledGame> schedule = [];

  /// The game every board of this tournament shows.
  GameInfo game = GameInfo.akhara;
  final Map<int, LiveGame> running = {};
  final List<LiveGame> finished = [];
  List<Standing> standings;
  SprtUpdated? sprt;

  /// What akhara warned of and the user has not answered yet.
  final List<EngineWarning> warnings = [];
  int? seed;
  String? error;
  bool done = false, cancelled = false;

  /// ok to show with a live clock; the UI rebuilds on its own timer
  final DateTime Function() clock;

  LiveTournament(this.engineNames, {DateTime Function()? clock})
    : clock = clock ?? DateTime.now,
      standings = [
        for (final n in engineNames)
          Standing(name: n, wins: 0, draws: 0, losses: 0, points: 0),
      ];

  int get totalGames => schedule.length;

  /// All games' PGN in the order they finished.
  String get pgn => finished.map((g) => g.finished!.pgn).join();

  void apply(AkharaEvent event) {
    final now = clock();
    switch (event) {
      case GameInfo e:
        game = e;
      case SeedEvent e:
        seed = e.seed;
      case TournamentStarted e:
        schedule = e.schedule;
      case GameStarted e:
        running[e.game] = LiveGame(e, now);
      case MovePlayed e:
        final game = running[e.game];
        if (game == null) return;
        game.moves.add(LiveMove(e.san, e.uci, e.fen, e.score, e.timeMs));
        game.fen = e.fen;
        game.whiteClockMs = e.whiteClockMs;
        game.blackClockMs = e.blackClockMs;
        game.clockTime = now;
      case GameFinished e:
        final game = running.remove(e.game);
        if (game == null) return;
        game.finished = e;
        finished.add(game);
      case GameCancelled e:
        running.remove(e.game);
      case GamePaused e:
        final game = running[e.game];
        if (game == null) return;
        game.paused = true;
      case GameResumed e:
        final game = running[e.game];
        if (game == null) return;
        game.paused = false;
        game.clockTime = now;
      case StandingsUpdated e:
        standings = e.standings;
      case SprtUpdated e:
        sprt = e;
      case EngineWarning e:
        warnings.add(e);
      case TournamentFinished e:
        standings = e.standings;
        cancelled = e.cancelled;
        done = true;
        running.clear();
      case ErrorEvent e:
        error = e.message;
      case EngineInfo() || VariantsList() || UnknownEvent():
        return;
    }
    notifyListeners();
  }

  /// The user goes on: the warnings are answered.
  void clearWarnings() {
    warnings.clear();
    notifyListeners();
  }

  /// The process ended (after an error, or killed): nothing runs any more.
  void ended() {
    if (done) return;
    done = true;
    running.clear();
    notifyListeners();
  }

  /// Standings best first: points, then fewer games (a better rate), then name.
  List<Standing> get ranked {
    final list = List.of(standings);
    list.sort((a, b) {
      final rate = (b.games == 0 ? 0 : b.points / b.games).compareTo(
        a.games == 0 ? 0 : a.points / a.games,
      );
      if (b.points != a.points) return b.points.compareTo(a.points);
      if (rate != 0) return rate;
      return a.name.compareTo(b.name);
    });
    return list;
  }
}
