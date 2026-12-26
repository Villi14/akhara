// What the widget tests share: the app's fonts (and the macOS ones the app falls back
// on), a model with fixed data, and settling the screen (images load in real time).

import 'dart:convert';
import 'dart:io';

import 'package:akhara_ui/core/live_tournament.dart';
import 'package:akhara_ui/core/protocol.dart';
import 'package:akhara_ui/core/settings.dart';
import 'package:akhara_ui/model/app_model.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Montserrat, CupertinoIcons and MaterialIcons, as the app bundles them.
Future<void> loadFonts() async {
  final loader = FontLoader('Montserrat')
    ..addFont(rootBundle.load('packages/maharajah_shared_ui/fonts/Montserrat-Regular.ttf'))
    ..addFont(rootBundle.load('packages/maharajah_shared_ui/fonts/Montserrat-Bold.ttf'));
  await loader.load();
  await (FontLoader('packages/cupertino_icons/CupertinoIcons')
        ..addFont(rootBundle.load('packages/cupertino_icons/assets/CupertinoIcons.ttf')))
      .load();
  final icons = File(
    '${Platform.environment['FLUTTER_ROOT'] ?? ''}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  if (icons.existsSync()) await _load('MaterialIcons', icons);
}

/// The macOS fonts the app gets from the system: San Francisco for Cupertino's and
/// Material's own labels, and a font for each script Montserrat lacks. Families named in
/// [fallbackFor]; false when this is not a Mac that has them (then those texts show
/// as boxes and the pictures are not compared).
Future<bool> loadSystemFonts() async {
  const dir = '/System/Library/Fonts';
  final files = {
    'CupertinoSystemText': '$dir/SFNS.ttf',
    'CupertinoSystemDisplay': '$dir/SFNS.ttf',
    // Material's macOS text theme (the dialogs' buttons)
    '.AppleSystemUIFont': '$dir/SFNS.ttf',
    'FallbackDevanagari': '$dir/Kohinoor.ttc',
    'FallbackBengali': '$dir/KohinoorBangla.ttc',
    'FallbackArabic': '$dir/GeezaPro.ttc',
    'FallbackUrdu': '$dir/NotoNastaliq.ttc',
    'FallbackJapanese': '$dir/ヒラギノ角ゴシック W3.ttc',
    'FallbackKorean': '$dir/AppleSDGothicNeo.ttc',
  };
  if (!Platform.isMacOS || files.values.any((f) => !File(f).existsSync())) return false;
  for (final MapEntry(key: family, value: path) in files.entries) {
    await _load(family, File(path));
  }
  return true;
}

/// The fallback fonts for [languageCode], its own script first (as macOS picks
/// Noto Nastaliq for Urdu and Geeza Pro for Arabic).
List<String> fallbackFor(String languageCode) {
  const all = [
    'FallbackDevanagari',
    'FallbackBengali',
    'FallbackArabic',
    'FallbackJapanese',
    'FallbackKorean',
  ];
  return switch (languageCode) {
    'ur' => ['FallbackUrdu', ...all],
    'ko' => ['FallbackKorean', ...all],
    _ => all,
  };
}

Future<void> _load(String family, File file) =>
    (FontLoader(family)..addFont(Future.value(ByteData.sublistView(file.readAsBytesSync())))).load();

/// The model over a scratch settings file, the akhara binary in one fixed place (the
/// real lookup finds whatever this machine has).
class TestModel extends AppModel {
  TestModel([AppSettings? settings, this.akharaPath = '/Applications/Akhara.app/Contents/Resources/akhara'])
    : super(File('${Directory.systemTemp.path}/akhara_widget_test_$pid.json'), settings ?? AppSettings());

  final String? akharaPath;

  @override
  String? get akhara => akharaPath;

  /// As if akhara ran until its tournament is over (Running, Stop enabled).
  @override
  bool get running => live != null && !live!.done;
}

/// Two engines, the first with the options an engine advertises (every kind).
List<EngineEntry> sampleEngines() => [
  EngineEntry(
    name: 'Fairy-Stockfish',
    command: '/opt/fsf/stockfish',
    tc: '60+1',
    options: {'Hash': '256', 'Use NNUE': 'false'},
    advertised: const [
      EngineOption(name: 'Hash', type: 'spin', defaultValue: '16', min: 1, max: 33554432),
      EngineOption(name: 'Threads', type: 'spin', defaultValue: '1', min: 1, max: 512),
      EngineOption(name: 'Use NNUE', type: 'check', defaultValue: 'true'),
      EngineOption(name: 'Ponder', type: 'check', defaultValue: 'false'),
      EngineOption(name: 'UCI_Variant', type: 'combo', defaultValue: 'chess', vars: ['chess', 'akhara', 'shatranj']),
      EngineOption(name: 'EvalFile', type: 'string', defaultValue: 'nn-46832cfbead3.nnue'),
      EngineOption(name: 'Clear Hash', type: 'button'),
    ],
  ),
  EngineEntry(name: 'Maharajah', command: '/opt/maharajah/maharajah', options: {'Use NNUE': 'false'}),
  EngineEntry(name: 'Engine 3', command: ''),
];

const startFen = 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1';
const baseFen = 'tmackzgh/xyuwfpnb/8/8/8/8/XYUWFPNB/TMACKZGH w - - 0 1 Vv';

/// A fixed moment, so running clocks read the same in every picture.
final clockNow = DateTime(2026, 12, 1, 12);

/// A tournament under way: game 1 a few moves in, game 2 on the 17-piece base just
/// started, one game finished, standings and SPRT so far.
LiveTournament runningTournament() {
  final live = LiveTournament(['Fairy-Stockfish', 'Maharajah (no NNUE)'], clock: () => clockNow);
  live
    ..apply(const TournamentStarted([
      ScheduledGame(1, 1, 0, 1, startFen),
      ScheduledGame(2, 1, 1, 0, baseFen),
      ScheduledGame(3, 2, 0, 1, startFen),
      ScheduledGame(4, 2, 1, 0, baseFen),
    ]))
    ..apply(const GameStarted(
      game: 3,
      round: '2',
      white: 'Fairy-Stockfish',
      black: 'Maharajah (no NNUE)',
      fen: startFen,
      whiteTc: '60+1',
      blackTc: '60+1',
      whiteClockMs: 60000,
      blackClockMs: 60000,
    ))
    ..apply(const GameFinished(
      game: 3,
      result: '1-0',
      termination: 'adjudication',
      reason: 'resign',
      detail: 'score 900 for 3 moves',
      pgn: '',
    ))
    ..apply(const StandingsUpdated(3, [
      Standing(name: 'Fairy-Stockfish', wins: 1, draws: 0, losses: 0, points: 1, elo: 191.2, margin: 400, los: 0.84),
      Standing(name: 'Maharajah (no NNUE)', wins: 0, draws: 0, losses: 1, points: 0, elo: -191.2, margin: 400, los: 0.16),
    ]))
    ..apply(const SprtUpdated(llr: 0.42, lower: -2.94, upper: 2.94, decision: null))
    ..apply(const GameStarted(
      game: 1,
      round: '1',
      white: 'Fairy-Stockfish',
      black: 'Maharajah (no NNUE)',
      fen: startFen,
      whiteTc: '60+1',
      blackTc: '60+1',
      whiteClockMs: 60000,
      blackClockMs: 60000,
    ));
  const moves = [
    ('e2e4', 'e4', 'rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq e3 0 1 -', 31),
    ('e7e5', 'e5', 'rnbqkbnr/pppp1ppp/8/4p3/4P3/8/PPPP1PPP/RNBQKBNR w KQkq e6 0 2 -', 25),
    ('g1f3', 'Nf3', 'rnbqkbnr/pppp1ppp/8/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R b KQkq - 1 2 -', 40),
    ('b8c6', 'Nc6', 'r1bqkbnr/pppp1ppp/2n5/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq - 2 3 -', 33),
    ('f1b5', 'Bb5', 'r1bqkbnr/pppp1ppp/2n5/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R b KQkq - 3 3 -', 45),
  ];
  var white = 60000, black = 60000;
  for (final (i, (uci, san, fen, cp)) in moves.indexed) {
    if (i.isEven) {
      white += 1000 - 812 * (i + 1);
    } else {
      black += 1000 - 700 * (i + 1);
    }
    live.apply(MovePlayed(
      game: 1,
      ply: i + 1,
      uci: uci,
      san: san,
      fen: fen,
      score: Score(cp: i.isEven ? cp : -cp),
      timeMs: 812,
      whiteClockMs: white,
      blackClockMs: black,
    ));
  }
  live.apply(const GameStarted(
    game: 2,
    round: '1',
    white: 'Maharajah (no NNUE)',
    black: 'Fairy-Stockfish',
    fen: baseFen,
    whiteTc: '60+1',
    blackTc: '60+1',
    whiteClockMs: 60000,
    blackClockMs: 60000,
  ));
  return live;
}

/// The same tournament played out: every game finished, SPRT decided.
LiveTournament finishedTournament() {
  final live = runningTournament();
  for (final (game, result) in [(1, '1/2-1/2'), (2, '0-1'), (4, '1-0')]) {
    if (game == 4) {
      live.apply(const GameStarted(
        game: 4,
        round: '2',
        white: 'Maharajah (no NNUE)',
        black: 'Fairy-Stockfish',
        fen: baseFen,
        whiteTc: '60+1',
        blackTc: '60+1',
        whiteClockMs: 60000,
        blackClockMs: 60000,
      ));
    }
    live.apply(GameFinished(game: game, result: result, termination: 'normal', reason: '', detail: '', pgn: ''));
  }
  live
    ..apply(const SprtUpdated(llr: 2.97, lower: -2.94, upper: 2.94, decision: 'H1'))
    ..apply(const TournamentFinished(false, [
      Standing(name: 'Fairy-Stockfish', wins: 2, draws: 1, losses: 1, points: 2.5, elo: 88.7, margin: 312.4, los: 0.71),
      Standing(name: 'Maharajah (no NNUE)', wins: 1, draws: 1, losses: 2, points: 1.5, elo: -88.7, margin: 312.4, los: 0.29),
    ]));
  return live;
}

/// Lets images decode (real time) and animations run (test time).
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 5; ++i) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// A run of the lab (`../lab/recordings/<suite>/<scenario>.jsonl`): real engines through
/// akhara, each event as akhara wrote it, after a "lab" line naming the engines.
class LabRecording {
  LabRecording(this.suite, this.scenario, this.engines, this.lines);

  final String suite, scenario;
  final List<String> engines;

  /// akhara's lines, without the lab's own
  final List<String> lines;

  String get name => '$suite/$scenario';

  List<AkharaEvent> get events => [for (final l in lines) AkharaEvent.parse(l)!];

  /// The live tournament once the first [count] events (all by default) arrived, at
  /// [clockNow] (clocks read what akhara last reported).
  LiveTournament replay([int? count]) {
    final live = LiveTournament(engines, clock: () => clockNow);
    for (final e in events.take(count ?? lines.length)) {
      live.apply(e);
    }
    if (count == null || count >= lines.length) live.ended();
    return live;
  }

  /// The moments worth a picture, name → how many events had arrived: halfway through
  /// the first game, right after each of the first [maxGames] games ended, the end.
  Map<String, int> moments({int maxGames = 6}) {
    final all = events;
    final out = <String, int>{};
    final firstGame = all.whereType<GameStarted>().firstOrNull?.game;
    final moves = [
      for (final (i, e) in all.indexed)
        if (e is MovePlayed && e.game == firstGame) i,
    ];
    if (moves.length >= 2) out['game${firstGame}_ply${moves.length ~/ 2}'] = moves[moves.length ~/ 2 - 1] + 1;
    var games = 0;
    for (final (i, e) in all.indexed) {
      if (e is GameFinished && games++ < maxGames) out['game${e.game}_end'] = i + 1;
    }
    out['end'] = all.length;
    return out;
  }
}

/// Every recording of the lab, in suite and scenario order.
List<LabRecording> labRecordings([String dir = '../lab/recordings']) {
  final root = Directory(dir);
  if (!root.existsSync()) return [];
  final files = root.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.jsonl')).toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  return [
    for (final f in files)
      () {
        final lines = f.readAsLinesSync().where((l) => l.trim().isNotEmpty).toList();
        final header = jsonDecode(lines.first) as Map<String, dynamic>;
        return LabRecording(
          header['suite'] as String,
          header['scenario'] as String,
          [for (final n in header['engines'] as List) n as String],
          lines.skip(1).toList(),
        );
      }(),
  ];
}
