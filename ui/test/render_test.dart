// Renders every screen (main menu, settings, engines, tournament, live games with two
// running games, the docs) to catch layout and asset errors, and plays the live page's controls.
// What the screens look like is visual_test.dart's.

import 'package:akhara_ui/core/live_tournament.dart';
import 'package:akhara_ui/core/protocol.dart';
import 'package:akhara_ui/core/settings.dart';
import 'package:akhara_ui/main.dart';
import 'package:akhara_ui/views/about_view.dart';
import 'package:akhara_ui/views/components/board/fen_board.dart';
import 'package:akhara_ui/views/components/chess_view/chess_view_history_controls.dart';
import 'package:akhara_ui/views/components/onboarding_view/move_diagram.dart';
import 'package:akhara_ui/views/components/shared/settings_rows.dart';
import 'package:akhara_ui/views/engines_view.dart';
import 'package:akhara_ui/views/live_view.dart';
import 'package:akhara_ui/views/main_menu_view.dart';
import 'package:akhara_ui/views/onboarding_view.dart';
import 'package:akhara_ui/views/settings_view.dart';
import 'package:akhara_ui/views/tournament_game_view.dart';
import 'package:akhara_ui/views/tournament_view.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons, CupertinoPicker, CupertinoSwitch;
import 'package:file_selector_platform_interface/file_selector_platform_interface.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/views/components/shared/eval_graph.dart';
import 'package:maharajah_shared_ui/views/components/shared/selectable_card.dart';
import 'package:material_ui/material_ui.dart' show LicensePage;

import 'support/harness.dart';

class _Picker extends FileSelectorPlatform {
  String? path;

  @override
  Future<XFile?> openFile({
    List<XTypeGroup>? acceptedTypeGroups,
    String? initialDirectory,
    String? confirmButtonText,
  }) async => path == null ? null : XFile(path!);
}

/// An engine that answers at once, without a process.
class _ReadingModel extends TestModel {
  @override
  Future<void> readEngine(EngineEntry engine, {bool identify = false, String? placeholder}) async {
    expect((identify, placeholder), (true, engine.name));
    engine.advertised = const [EngineOption(name: 'Ponder', type: 'check', defaultValue: 'false')];
    settings.renameEngine(engine, 'Big Fish 3');
    notifyListeners();
  }
}

/// A tournament akhara held itself.
class _HeldModel extends TestModel {
  @override
  bool get paused => true;
}

void main() {
  // A long name used to be scaled down to one line, too small to read.
  for (final size in const [Size(1500, 900), Size(1100, 750), Size(1024, 800)]) {
    testWidgets('long engine names keep their size, on more lines ($size)', (tester) async {
      await tester.runAsync(loadFonts);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      const names = ['Maharajah (level 3, no NNUE)', 'KingSlayer'];
      const fen = 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1';
      final app = TestModel();
      final live = app.live = LiveTournament(names);
      for (var game = 1; game <= 2; ++game) {
        live.apply(
          GameStarted(
            game: game,
            round: '$game',
            white: names[game - 1],
            black: names[2 - game],
            fen: fen,
            whiteTc: '60+1',
            blackTc: '60+1',
            whiteClockMs: 60000,
            blackClockMs: 60000,
          ),
        );
      }
      await tester.pumpWidget(AppProviders(app, home: const LiveView()));
      await tester.pump(const Duration(milliseconds: 100));
      expect(tester.takeException(), isNull);
      final shown = find.text(names[0]);
      expect(shown, findsAtLeastNWidgets(4), reason: 'clocks, standings, Elo, games');
      for (final element in shown.evaluate()) {
        final paragraph = element.renderObject! as RenderParagraph;
        // the size on the screen, whatever scales the text
        final scale = paragraph.getTransformTo(null).entry(0, 0);
        expect(paragraph.text.style!.fontSize! * scale, greaterThanOrEqualTo(11));
        expect(paragraph.didExceedMaxLines, isFalse);
      }
      // the Elo has its own table, under the standings
      expect(tester.getTopLeft(find.text('±')).dy, greaterThan(tester.getBottomLeft(find.text('W-D-L')).dy));
    });
  }

  testWidgets('a move changes only the colour of the names over the clocks', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    const names = ['Maharajah (level 4, no NNUE)', 'KingSlayer'];
    final app = TestModel();
    final live = app.live = LiveTournament(names);
    live.apply(
      GameStarted(
        game: 1,
        round: '1',
        white: names[0],
        black: names[1],
        fen: 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1',
        whiteTc: '60+1',
        blackTc: '60+1',
        whiteClockMs: 60000,
        blackClockMs: 60000,
      ),
    );
    await tester.pumpWidget(AppProviders(app, home: const LiveView()));
    await tester.pump(const Duration(milliseconds: 300));
    final clocks = find.byWidgetPredicate((w) => '${w.runtimeType}' == '_Clocks');
    List<(Rect, TextStyle)> look() => [
      for (final name in names)
        () {
          final text = find.descendant(of: clocks, matching: find.text(name));
          return (tester.getRect(text), tester.renderObject<RenderParagraph>(text).text.style!);
        }(),
    ];
    // the frames of the name slots and the clocks
    List<Color> frames() => [
      for (final box in tester.widgetList<DecoratedBox>(find.descendant(of: clocks, matching: find.byType(DecoratedBox))))
        if (box.decoration case BoxDecoration(border: final Border border, borderRadius: BorderRadius())) border.top.color,
    ];
    final framesBefore = frames();
    final before = look();
    live.apply(
      const MovePlayed(
        game: 1,
        ply: 1,
        uci: 'e2e4',
        san: 'e4',
        fen: 'rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq e3 0 1 -',
        score: null,
        timeMs: 812,
        whiteClockMs: 60188,
        blackClockMs: 60000,
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    final after = look();
    for (var side = 0; side < 2; ++side) {
      expect(after[side].$1, before[side].$1, reason: 'the name stays in place');
      expect(after[side].$2.fontWeight, before[side].$2.fontWeight);
      expect(after[side].$2.fontSize, before[side].$2.fontSize);
      expect(after[side].$2.color, isNot(before[side].$2.color));
    }
    // the colours swap with the side to move
    // each side's name slot and clock: [white's, white's, black's, black's]
    expect(framesBefore, hasLength(4));
    expect(framesBefore[1].withValues(alpha: 1), before[0].$2.color, reason: 'the running clock is framed in the colour of the name');
    expect(framesBefore[3], isNot(framesBefore[1]));
    expect(framesBefore[2], isNot(framesBefore[0]));
    expect(frames(), [...framesBefore.skip(2), ...framesBefore.take(2)]);
    expect(after[0].$2.color, before[1].$2.color);
    expect(after[1].$2.color, before[0].$2.color);
  });

  testWidgets('live page renders games of the 17-piece base', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1500, 900);
    tester.view.devicePixelRatio = 1;
    final app = TestModel();
    final live = LiveTournament(['Fairy-Stockfish', 'Maharajah (no NNUE)', 'Other']);
    app.live = live;
    const start = GameStarted(
      game: 1,
      round: '1',
      white: 'Fairy-Stockfish',
      black: 'Maharajah (no NNUE)',
      fen: 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1',
      whiteTc: '60+1',
      blackTc: '60+1',
      whiteClockMs: 60000,
      blackClockMs: 60000,
    );
    live.apply(start);
    live.apply(
      const MovePlayed(
        game: 1,
        ply: 1,
        uci: 'e2e4',
        san: 'e4',
        fen: 'rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq e3 0 1 -',
        score: Score(cp: 31),
        timeMs: 812,
        whiteClockMs: 60188,
        blackClockMs: 60000,
      ),
    );
    live.apply(
      const GameStarted(
        game: 2,
        round: '1',
        white: 'Other',
        black: 'Fairy-Stockfish',
        fen: 'tmackzgh/xyuwfpnb/8/8/8/8/XYUWFPNB/TMACKZGH w - - 0 1 Vv',
        whiteTc: '60+1',
        blackTc: '60+1',
        whiteClockMs: 60000,
        blackClockMs: 60000,
      ),
    );
    await tester.pumpWidget(AppProviders(app, home: const LiveView()));
    await settle(tester);
    expect(tester.takeException(), isNull);
    expect(find.text('Game 1 · round 1'), findsOneWidget);
    // the header's back button, and the move list with the board on e4
    expect(find.byIcon(CupertinoIcons.back), findsOneWidget);
    expect(find.text('1.'), findsOneWidget);
    expect(find.text('e4'), findsOneWidget);
    // beside the move its evaluation from White's side, no caption over the
    // list; under the clocks the evaluation as a graph, no text
    expect(find.text('+0.31'), findsOneWidget);
    expect(find.textContaining('Under each move'), findsNothing);
    expect(find.text('White is better'), findsNothing);
    final graph = find.byType(EvalGraph);
    expect(graph, findsOneWidget);
    final shares = tester.widget<EvalGraph>(graph).whiteShares;
    expect(shares.first, 0.5);
    expect(shares.last, greaterThan(0.5));
    FenBoard board() => tester.widget<FenBoard>(find.byType(FenBoard));
    expect(board().lastMove, 'e2e4');
    // a move back: the start, nothing marked; pause shows play
    final tiles = find.byType(PlaybackTile);
    expect(tiles, findsNWidgets(5));
    await tester.tap(tiles.at(1));
    await settle(tester);
    expect(board().fen, startsWith('rnbqkbnr/pppppppp/8/8/8/'));
    expect(board().lastMove, isNull);
    expect(tester.widget<PlaybackTile>(tiles.at(2)).pulse, isTrue);
    // a new move while paused: the board stays put; the last tile follows again
    live.apply(
      const MovePlayed(
        game: 1,
        ply: 2,
        uci: 'e7e5',
        san: 'e5',
        fen: 'rnbqkbnr/pppp1ppp/8/4p3/4P3/8/PPPP1PPP/RNBQKBNR w KQkq e6 0 2 -',
        score: null,
        timeMs: 700,
        whiteClockMs: 60188,
        blackClockMs: 60300,
      ),
    );
    await settle(tester);
    expect(board().lastMove, isNull);
    await tester.tap(tiles.at(4));
    await settle(tester);
    expect(board().lastMove, 'e7e5');
    // a tap on a move shows the position after it
    await tester.tap(find.text('e4'));
    await settle(tester);
    expect(board().lastMove, 'e2e4');
    await tester.tap(tiles.at(4));
    await settle(tester);
    expect(find.text('#2'), findsOneWidget);
    await tester.tap(find.text('#2'));
    await settle(tester);
    expect(find.text('Game 2 · round 1'), findsOneWidget);
  });

  testWidgets('a finished game opens on the board; arrows step through it', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1920, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final app = TestModel();
    app.live = runningTournament();
    await tester.pumpWidget(AppProviders(app, home: const LiveView()));
    await settle(tester);
    FenBoard board() => tester.widget<FenBoard>(find.byType(FenBoard));
    expect(find.text('Game 1 · round 1'), findsOneWidget);
    await tester.tap(find.text('#3'));
    await settle(tester);
    expect(find.text('Game 3 · round 2'), findsOneWidget);
    expect(find.text('1-0 · resign: score 900 for 3 moves'), findsOneWidget);
    // a running game's tab brings the board back to it; arrows step through it
    await tester.tap(find.text('#1'));
    await settle(tester);
    expect(find.text('Game 1 · round 1'), findsOneWidget);
    final now = board().fen;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await settle(tester);
    expect(board().fen, isNot(now));
    await tester.sendKeyEvent(LogicalKeyboardKey.end);
    await settle(tester);
    expect(board().fen, now);
    expect(tester.takeException(), isNull);
  });

  for (final size in const [Size(1500, 900), Size(1024, 800)]) {
    testWidgets('an engine that keeps failing: the live page says why and asks ($size)', (tester) async {
      await tester.runAsync(loadFonts);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final app = _HeldModel();
      final live = app.live = LiveTournament(['Fish', 'Shark']);
      for (var game = 1; game <= 2; ++game) {
        live
          ..apply(GameStarted(
            game: game,
            round: '1',
            white: game == 1 ? 'Fish' : 'Shark',
            black: game == 1 ? 'Shark' : 'Fish',
            fen: startFen,
            whiteTc: '10+0.1',
            blackTc: '10+0.1',
            whiteClockMs: 10000,
            blackClockMs: 10000,
          ))
          ..apply(GameFinished(
            game: game,
            result: game == 1 ? '0-1' : '1-0',
            termination: 'illegal_move',
            reason: 'illegal move',
            detail: 'e8a8',
            pgn: '',
          ));
      }
      live.apply(const EngineWarning(EngineWarningKind.repeatedFailures, 'Fish', held: true));
      await tester.pumpWidget(AppProviders(app, home: const LiveView()));
      await settle(tester);
      expect(find.textContaining('Second failure running: Fish made an illegal move: e8a8'), findsOneWidget);
      expect(find.textContaining('it probably does not know this game'), findsAtLeastNWidgets(1));
      final question = find.text('Go on, or stop the tournament?');
      expect(tester.getBottomLeft(question).dy, lessThan(tester.getTopLeft(find.text('Resume')).dy));
      expect(find.textContaining('Fish made an illegal move: e8a8'), findsAtLeastNWidgets(2));
      expect(find.textContaining('illegal move: illegal'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  for (final (name, screen) in <(String, Widget)>[
    ('main_menu', const MainMenuView()),
    ('settings', const SettingsView()),
    ('engines', const EnginesView()),
    ('tournament', const TournamentView()),
    ('tournament_game', const TournamentGameView()),
    ('onboarding', const OnboardingView()),
    ('about', const AboutView()),
  ]) {
    testWidgets('$name renders', (tester) async {
      await tester.runAsync(loadFonts);
      tester.view.physicalSize = const Size(1500, 900);
      tester.view.devicePixelRatio = 1;
      final app = TestModel();
      app.settings.engines.addAll([
        EngineEntry(name: 'Fairy-Stockfish', command: '/opt/fsf/stockfish', tc: '60+1'),
        EngineEntry(name: 'Maharajah', command: '/opt/maharajah/maharajah', options: {'Use NNUE': 'false'}),
      ]);
      app.settings.tournament.selected = ['Fairy-Stockfish'];
      await tester.pumpWidget(AppProviders(app, home: screen));
      await settle(tester);
      if (name == 'engines') {
        await tester.tap(find.text('Fairy-Stockfish'));
        await settle(tester);
      }
      if (name == 'settings') {
        // the Pieces tab: turning the wheel changes the set, the preview with it
        await tester.tap(find.text('Pieces'));
        await settle(tester);
        tester.widget<CupertinoPicker>(find.byType(CupertinoPicker)).scrollController!.jumpToItem(3);
        await settle(tester);
        expect(app.pieceTheme, 'Noto');
        expect(tester.widget<FenPieceImage>(find.byType(FenPieceImage).first).pieceTheme, 'Noto');
      }
      if (name == 'main_menu') {
        // About, in the left column under Live games
        await tester.tap(find.text('About'));
        await settle(tester);
        expect(find.byType(AboutView), findsOneWidget);
      }
      if (name == 'about') {
        expect(find.byKey(AboutView.contributorsKey), findsOneWidget);
        expect(find.text('H.G. Muller'), findsOneWidget);
        await tester.tap(find.byKey(AboutView.licensesButtonKey));
        await settle(tester);
        expect(find.byType(LicensePage), findsOneWidget);
      }
      if (name == 'tournament') {
        // the gear on Maharajah, then its copy, which plays and opens beside the list
        await tester.tap(find.byType(CardActionButton).at(2));
        await settle(tester);
        expect(find.text('Maharajah (no NNUE)'), findsWidgets);
        await tester.tap(find.byType(CardActionButton).at(3));
        await settle(tester);
        expect(app.settings.tournament.selected, ['Fairy-Stockfish', 'Maharajah 2']);
        expect(app.settings.engines.map((e) => e.name), ['Fairy-Stockfish', 'Maharajah', 'Maharajah 2']);
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('the first run opens the docs; Back once every page was seen leads to the main menu', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1500, 900);
    tester.view.devicePixelRatio = 1;
    final app = TestModel();
    expect(app.hasSeenOnboarding, isFalse);
    await tester.pumpWidget(AppProviders(app));
    await settle(tester);
    expect(find.byType(OnboardingView), findsOneWidget);
    expect(find.byIcon(CupertinoIcons.back), findsNothing);
    expect(find.text('Skip'), findsOneWidget);
    for (var i = 1; i < 7; i++) {
      await tester.tap(find.byKey(ValueKey('onboarding-side-nav-$i')));
      await settle(tester);
      expect(tester.takeException(), isNull);
    }
    expect(find.text('Skip'), findsNothing);
    await tester.tap(find.byIcon(CupertinoIcons.back));
    await settle(tester);
    expect(app.hasSeenOnboarding, isTrue);
    expect(find.byType(MainMenuView), findsOneWidget);
    // the header's Docs opens them again, now with Back from the start
    await tester.tap(find.byKey(const ValueKey('desktop-top-docs-action')));
    await settle(tester);
    expect(find.byType(OnboardingView), findsOneWidget);
    await tester.tap(find.byIcon(CupertinoIcons.back));
    await settle(tester);
    await tester.pump(const Duration(seconds: 1)); // the route's way out
    expect(find.byType(OnboardingView), findsNothing);
  });

  testWidgets('Skip enters the app but the docs open again next time', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1500, 900);
    tester.view.devicePixelRatio = 1;
    final app = TestModel();
    await tester.pumpWidget(AppProviders(app));
    await settle(tester);
    await tester.tap(find.text('Skip'));
    await settle(tester);
    expect(find.byType(MainMenuView), findsOneWidget);
    expect(app.hasSeenOnboarding, isFalse);
  });

  testWidgets('the Pieces page shows each of the 17', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1500, 900);
    tester.view.devicePixelRatio = 1;
    await tester.pumpWidget(AppProviders(TestModel(), home: const OnboardingView()));
    await settle(tester);
    await tester.tap(find.byKey(const ValueKey('onboarding-side-nav-1')));
    await settle(tester);
    for (final piece in basePieces) {
      await tester.tap(find.byKey(ValueKey('onboarding-piece-${piece.betza}')));
      await tester.pump();
      expect(find.textContaining('FEN letter ${piece.letter}'), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('the narrow live page builds only the games in sight', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(430, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final app = TestModel();
    final live = app.live = LiveTournament(['Fish', 'Shark']);
    for (var game = 1; game <= 3000; ++game) {
      live
        ..apply(GameStarted(
          game: game,
          round: '1',
          white: 'Fish',
          black: 'Shark',
          fen: startFen,
          whiteTc: 'nodes=5000',
          blackTc: '10+0.1',
          whiteClockMs: 0,
          blackClockMs: 10000,
        ))
        ..apply(GameFinished(
          game: game, result: '1-0', termination: 'checkmate', reason: '', detail: '', pgn: '',
        ));
    }
    live.apply(const EngineWarning(EngineWarningKind.pgnIncomplete, '', value: '/full/games.pgn'));
    await tester.pumpWidget(AppProviders(app, home: const LiveView()));
    await settle(tester);
    expect(find.text('5000 nodes per move'), findsOneWidget, reason: 'instead of a clock');
    expect(find.textContaining('/full/games.pgn is incomplete'), findsOneWidget);
    final rows = find.text('Fish – Shark', skipOffstage: false);
    expect(rows.evaluate().length, inInclusiveRange(5, 60));
    expect(find.text('#3000', skipOffstage: false), findsAtLeastNWidgets(1), reason: 'the newest first');
    // the rest is there, inside the card
    await tester.ensureVisible(rows.first);
    await settle(tester);
    await tester.drag(rows.first, const Offset(0, -2000));
    await settle(tester);
    expect(find.text('#3000'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('nodes per move instead of a clock, and back', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1500, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final app = TestModel();
    app.settings.engines.addAll([for (final n in ['A', 'B']) EngineEntry(name: n, command: 'x')]);
    app.settings.tournament.selected = ['A', 'B'];
    final t = app.settings.tournament..tc = '3+0.5';
    await tester.pumpWidget(AppProviders(app, home: const TournamentGameView()));
    await settle(tester);
    await tester.tap(find.text('Nodes per move'));
    await settle(tester);
    expect(t.tc, 'nodes=100000');
    expect(find.textContaining('do not depend on how busy'), findsOneWidget);
    expect(find.textContaining('about'), findsNothing, reason: 'nobody knows how long it takes');
    expect(find.textContaining(RegExp(r'^Games: ')), findsOneWidget);
    await tester.tap(find.text('Clock'));
    await settle(tester);
    expect(t.tc, '3+0.5');
    expect(tester.takeException(), isNull);
  });

  testWidgets('the menu offers Try it until the user has an engine', (tester) async {
    await tester.runAsync(loadFonts);
    final app = TestModel(AppSettings(engines: sparringEngines()));
    await tester.pumpWidget(AppProviders(app, home: const MainMenuView()));
    await settle(tester);
    expect(find.text('Try it'), findsOneWidget);
    expect(tester.takeException(), isNull);
    app.settings.engines.add(EngineEntry(name: 'Mine', command: '/mine'));
    await tester.runAsync(app.save);
    await settle(tester);
    expect(find.text('Try it'), findsNothing);
  });

  testWidgets('Add engine asks for the program and opens its settings', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1500, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final picker = _Picker();
    final platform = FileSelectorPlatform.instance;
    FileSelectorPlatform.instance = picker;
    addTearDown(() => FileSelectorPlatform.instance = platform);
    final app = _ReadingModel();
    await tester.pumpWidget(AppProviders(app, home: const EnginesView()));
    await settle(tester);
    await tester.tap(find.text('Add engine'));
    await settle(tester);
    expect(app.settings.engines, isEmpty, reason: 'nothing was picked');
    picker.path = '/opt/fish/fish';
    await tester.tap(find.text('Add engine'));
    await settle(tester);
    expect(app.settings.engines.single.name, 'Big Fish 3');
    expect(find.text('Big Fish 3'), findsAtLeastNWidgets(2), reason: 'the list and the editor');
    expect(find.text('Ponder'), findsOneWidget);
  });

  testWidgets('the engine editor has no UCI_Chess960 switch: akhara sets it by the game', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1500, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final app = TestModel();
    app.settings.engines = [
      EngineEntry(
        name: 'Fish',
        command: '/opt/fish',
        advertised: const [
          EngineOption(name: 'UCI_Chess960', type: 'check', defaultValue: 'false'),
          EngineOption(name: 'Ponder', type: 'check', defaultValue: 'false'),
        ],
      ),
    ];
    await tester.pumpWidget(AppProviders(app, home: const EnginesView()));
    await settle(tester);
    await tester.tap(find.text('Fish'));
    await settle(tester);
    expect(find.text('Ponder'), findsOneWidget);
    expect(find.textContaining('UCI_Chess960'), findsNothing);
  });

  testWidgets('a wrong time control is marked at its field; a right one gives the estimate', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1500, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final app = TestModel();
    app.settings.engines
      ..clear()
      ..addAll([for (final n in ['A', 'B']) EngineEntry(name: n, command: 'x')]);
    final t = app.settings.tournament
      ..selected = ['A', 'B']
      ..mode = TournamentMode.exact
      ..concurrency = 1;
    await tester.pumpWidget(AppProviders(app, home: const TournamentGameView()));
    await settle(tester);
    // 200 games of 2 * 0.85 * 16 s
    expect(find.text('Games: 200 · about 1 h 30 min'), findsOneWidget);
    final error = find.descendant(
      of: find.widgetWithText(TextFieldRow, 'Time control'),
      matching: find.text('Time control: write seconds + increment, with a point, e.g. 10+0.1.'),
    );
    expect(error, findsNothing);
    final field = find.descendant(
      of: find.widgetWithText(TextFieldRow, 'Time control'),
      matching: find.byType(EditableText),
    );
    await tester.enterText(field, '10,5');
    await settle(tester);
    expect(error, findsOneWidget);
    expect(find.textContaining('Games: '), findsNothing);
    await tester.enterText(field, '60+1');
    await tester.tap(find.text('New version'));
    t.concurrency = 1;
    app.save();
    await settle(tester);
    expect(error, findsNothing);
    expect(find.text('Games: up to 10000 · at most about 24 d'), findsOneWidget);
    // refused SPRT bounds are in sight though Advanced is off
    t.sprtElo0 = 9;
    app.save();
    await settle(tester);
    expect(find.text('alpha'), findsOneWidget);
    expect(find.textContaining('elo0 must be less'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a mode sets the games; the rest is under Advanced', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1500, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final app = TestModel();
    final t = app.settings.tournament;
    await tester.pumpWidget(AppProviders(app, home: const TournamentGameView()));
    await settle(tester);
    expect(find.text('Your own settings. A mode replaces the rounds, adjudication and SPRT.'), findsOneWidget);
    expect(find.text('alpha'), findsNothing);
    await tester.tap(find.text('New version'));
    await settle(tester);
    expect((t.mode, t.rounds, t.sprt), (TournamentMode.newVersion, 5000, true));
    // which of the two questions, without opening Advanced
    await tester.tap(find.text('No regression'));
    await settle(tester);
    expect((t.mode, t.sprtPreset), (TournamentMode.newVersion, SprtPreset.noRegression));
    await tester.ensureVisible(find.byType(CupertinoSwitch).last);
    await settle(tester);
    await tester.tap(find.byType(CupertinoSwitch).last);
    await settle(tester);
    expect(t.advanced, isTrue);
    expect(find.text('alpha'), findsOneWidget);
    expect(find.text('No regression'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the SPRT buttons set the bounds; own bounds can be typed', (tester) async {
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1500, 1800);
    tester.view.devicePixelRatio = 1;
    final app = TestModel();
    final t = app.settings.tournament
      ..advanced = true
      ..sprt = true
      ..sprtAlpha = 0.1;
    await tester.pumpWidget(AppProviders(app, home: const TournamentGameView()));
    await settle(tester);
    // the page's last five fields: these four and the PGN file
    const labels = ['elo0', 'elo1', 'alpha', 'beta'];
    Finder field(String label) {
      final all = find.byType(EditableText);
      return all.at(all.evaluate().length - 5 + labels.indexOf(label));
    }

    String shown(String label) => tester.widget<EditableText>(field(label)).controller.text;

    expect(t.sprtPreset, SprtPreset.gain);
    await tester.ensureVisible(find.text('No regression'));
    await settle(tester);
    await tester.tap(find.text('No regression'));
    await settle(tester);
    expect((t.sprtElo0, t.sprtElo1, t.sprtAlpha), (-5, 0, 0.1));
    expect((shown('elo0'), shown('elo1')), ('-5', '0'));
    expect(find.textContaining('no weaker'), findsOneWidget);
    await tester.tap(find.text('Gain'));
    await settle(tester);
    expect((t.sprtElo0, t.sprtElo1), (0, 5));
    expect((shown('elo0'), shown('elo1')), ('0', '5'));

    // key by key, as a person types: the text on the way is not rewritten
    for (final (label, text) in [('elo1', '2.5'), ('alpha', '0.05')]) {
      await tester.enterText(field(label), '');
      for (final key in text.split('')) {
        await tester.enterText(field(label), shown(label) + key);
        await settle(tester);
      }
      expect(shown(label), text);
    }
    expect((t.sprtElo1, t.sprtAlpha), (2.5, 0.05));
    expect(t.sprtPreset, isNull);
    expect(find.textContaining('stronger than the second'), findsNothing);
  });

  for (final (layout, size, tab) in [
    ('wide', const Size(1500, 900), 'onboarding-side-nav-6'),
    ('phone', const Size(400, 800), 'onboarding-phone-tab-6'),
  ]) {
    testWidgets('the Terms page names each term, $layout', (tester) async {
      await tester.runAsync(loadFonts);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(AppProviders(TestModel(), home: const OnboardingView()));
      await settle(tester);
      await tester.ensureVisible(find.byKey(ValueKey(tab)));
      await settle(tester);
      await tester.tap(find.byKey(ValueKey(tab)));
      await settle(tester);
      for (final term in ['SPRT', 'LLR', 'Elo', 'Stalemate']) {
        expect(find.textContaining('$term — ', findRichText: true), findsWidgets);
      }
      expect(tester.takeException(), isNull);
    });
  }

  test('a piece reaches what its three parts give', () {
    int count(String betza) {
      final m = pieceMoves(basePieces.firstWhere((p) => p.betza == betza), 3, 4);
      return m.lines.length + m.leaps.length;
    }

    // from e5 on an empty board
    expect(count('K'), 8);
    expect(count('N'), 8);
    expect(count('R'), 14);
    expect(count('B'), 13);
    expect(count('Q'), 27);
    expect(count('W'), 4);
    expect(count('F'), 4);
    expect(count('BW'), 13 + 4);
    expect(count('RF'), 14 + 4);
    expect(count('RFN'), 14 + 4 + 8);
    expect(count('QN'), 27 + 8);
    expect(basePieces.map((p) => p.letter).toSet(), hasLength(17));
  });
}
