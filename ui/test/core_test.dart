import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:akhara_ui/core/akhara_process.dart';
import 'package:akhara_ui/core/app_controller.dart';
import 'package:akhara_ui/core/history.dart';
import 'package:akhara_ui/core/live_tournament.dart';
import 'package:akhara_ui/core/protocol.dart';
import 'package:akhara_ui/core/settings.dart';
import 'package:akhara_ui/model/app_model.dart';
import 'package:akhara_ui/views/components/board/fen_board.dart';
import 'package:akhara_ui/views/components/live_view/ticking.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/board_themes.dart';
import 'package:maharajah_shared_ui/model/piece_themes.dart';

void main() {
  group('protocol', () {
    test('parses every event the core writes', () {
      final engine = AkharaEvent.parse(
        '{"event":"engine","name":"FSF","author":"F","options":[{"name":"Hash","type":"spin","default":"16","min":1,"max":1024},'
        '{"name":"Style","type":"combo","default":"Normal","vars":["Solid","Normal"]}]}',
      ) as EngineInfo;
      expect(engine.options[0].max, 1024);
      expect(engine.options[1].vars, ['Solid', 'Normal']);

      final move = AkharaEvent.parse(
        '{"event":"move","game":3,"ply":1,"uci":"e2e4","san":"e4","fen":"x b - - 0 1 -","score":{"mate":-2},'
        '"time_ms":12,"white_clock_ms":900,"black_clock_ms":1000}',
      ) as MovePlayed;
      expect(move.game, 3);
      expect(move.score!.format(), '#-2');
      expect(const Score(cp: 25).format(), '+0.25');
      expect(const Score(cp: -140).format(), '-1.40');

      final standings = AkharaEvent.parse(
        '{"event":"standings","after_game":1,"standings":[{"name":"A","wins":1,"draws":0,"losses":0,'
        '"points":1.00,"elo":null,"margin":null,"los":0.84}]}',
      ) as StandingsUpdated;
      expect(standings.standings.single.elo, isNull);
      expect(standings.standings.single.games, 1);

      expect(
        AkharaEvent.parse('{"event":"sprt","llr":0.5,"lower":-2.94,"upper":2.94,"decision":null}'),
        isA<SprtUpdated>(),
      );
      expect((AkharaEvent.parse('{"event":"game_paused","game":2}') as GamePaused).game, 2);
      expect((AkharaEvent.parse('{"event":"game_resumed","game":2}') as GameResumed).game, 2);
      expect(AkharaEvent.parse('{"event":"something_new"}'), isA<UnknownEvent>());
      expect(AkharaEvent.parse('not json'), isNull);
      expect(AkharaEvent.parse('[1]'), isNull);
    });
  });

  group('settings', () {
    test('an engine counting the ranks from 0 keeps it and tells akhara ranks=0', () {
      final e = EngineEntry(name: 'Pikafish', command: 'pikafish', ranks: 0);
      expect(e.engineFields(), ['name=Pikafish', 'cmd=pikafish', 'ranks=0']);
      expect(EngineEntry.fromJson(e.toJson()).ranks, 0);
      expect(EngineEntry.fromJson({'name': 'A', 'command': 'a'}).ranks, 1);
      expect(EngineEntry(name: 'A', command: 'a').engineFields(), isNot(contains('ranks=0')));
    });

    test('engine fields and the NNUE name', () {
      final e = EngineEntry(
        name: 'FSF',
        command: '"/opt/my fsf/stockfish"',
        directory: '/opt',
        options: {'Use NNUE': 'false', 'VariantPath': '/a b/akhara17.ini'},
        tc: '5+0.05',
      );
      expect(e.displayName, 'FSF (no NNUE)');
      expect(e.engineFields(), [
        'name=FSF (no NNUE)',
        'cmd="/opt/my fsf/stockfish"',
        'dir=/opt',
        'option.Use NNUE=false',
        'option.VariantPath=/a b/akhara17.ini',
        'tc=5+0.05',
      ]);
      expect(quoteCommandWord('/usr/bin/fsf'), '/usr/bin/fsf');
      expect(quoteCommandWord(r'C:\Engines\my fsf.exe'), r'"C:\\Engines\\my fsf.exe"');
    });

    test('tournament arguments', () {
      final t = TournamentSetup(
        format: TournamentFormat.gauntlet,
        rounds: 4,
        concurrency: 2,
        openingsPath: 'a.epd',
        randomOpenings: true,
        seed: '7',
        drawMoveNumber: 40,
        drawMoveCount: 8,
        drawScore: 10,
        sprt: true,
      );
      final args = t.arguments([EngineEntry(name: 'A', command: 'a'), EngineEntry(name: 'B', command: 'b')]);
      expect(
        args.join(' '),
        '--json --hold-on-trouble --engine name=A cmd=a --engine name=B cmd=b --tournament gauntlet --rounds 4 --tc 10+0.1 '
        '--concurrency 2 --openings a.epd order=random --seed 7 --event Akhara '
        '--draw movenumber=40 movecount=8 score=10 --sprt elo0=0 elo1=5 alpha=0.05 beta=0.05',
      );
    });

    test('a mode sets the games; what it leaves free does not change it', () {
      final t = TournamentSetup();
      expect(t.mode, isNull);
      for (final m in TournamentMode.values) {
        t.mode = m;
        expect(t.mode, m);
        expect((t.openings, t.randomOpenings), (OpeningsChoice.book, true));
        expect(TournamentSetup.fromJson(t.toJson()).mode, m);
        expect(TournamentSetup.fromJson(t.toJson()).advanced, isFalse);
      }
      expect(t.sprtPreset, SprtPreset.gain);
      t
        ..tc = '60+1'
        ..concurrency = 3
        ..sprtPreset = SprtPreset.noRegression
        ..openings = OpeningsChoice.pieces17;
      expect(t.mode, TournamentMode.newVersion);
      t.mode = TournamentMode.quick;
      expect((t.openings, t.sprt, t.concurrency), (OpeningsChoice.pieces17, false, 1));
      t.maxMoves = 80;
      expect(t.mode, isNull);
      // settings from before the modes keep what was set in sight
      final old = t.toJson()..remove('advanced')..remove('openings');
      expect(TournamentSetup.fromJson(old).advanced, isTrue);
      expect(TournamentSetup.fromJson(old).openings, OpeningsChoice.start);
      expect(TournamentSetup.fromJson({...old, 'openingsPath': 'a.epd'}).openings, OpeningsChoice.file);
    });

    test('the built-in openings follow the game', () {
      final t = TournamentSetup(openings: OpeningsChoice.book);
      String? of(String variant) => (t..variant = variant).openingsArgument;
      expect(of(''), 'builtin:chess');
      expect(of('chess'), 'builtin:chess');
      expect(of('fischerandom'), 'builtin:chess960');
      expect(of('xiangqi'), isNull);
      expect(t.arguments([]), isNot(contains('--openings')));
      t.openings = OpeningsChoice.pieces17;
      expect(of('xiangqi'), isNull);
      expect(of(''), 'builtin:base17');
      expect(t.arguments([]).join(' '), contains('--openings builtin:base17'));
    });

    test('round trip through JSON', () async {
      final dir = await Directory.systemTemp.createTemp('akhara_ui_test');
      final file = File('${dir.path}/settings.json');
      final s = AppSettings(
        boardTheme: 'Wood',
        pieceTheme: 'Noto',
        themeName: 'Walnut',
        languageCode: 'uk',
        engines: [
          EngineEntry(name: 'A', command: 'a', options: {'Hash': '64'}),
        ],
      );
      s.tournament.selected = ['A'];
      await s.save(file);
      final back = await AppSettings.load(file);
      expect(back.boardTheme, 'Wood');
      expect(back.pieceTheme, 'Noto');
      expect(back.themeName, 'Walnut');
      expect(back.languageCode, 'uk');
      expect(back.engines.single.options, {'Hash': '64'});
      expect(back.selectedEngines().single.name, 'A');
      await file.writeAsString('{broken');
      expect((await AppSettings.load(file)).engines, isEmpty);
      await dir.delete(recursive: true);
    });
  });

  group('board', () {
    test('FEN squares and move squares', () {
      final squares = parseFenBoard('rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq e3 0 1 -');
      expect(squares[0], 'r');
      expect(squares[squareIndex('e4')!], 'P');
      expect(squares[squareIndex('e2')!], isNull);
      expect(parseFenBoard('8/8/8/8/8/8/8/W6t w - - 0 1 -')[56], 'W');
      expect(pieceAsset('K', 'Classic'), 'packages/maharajah_shared_ui/assets/images/pieces/classic/king_white.svg');
      expect(pieceAsset('f', 'Classic'), 'assets/pieces/classic/ferz_black.svg');
      expect(pieceAsset('M', 'Classic'), 'packages/maharajah_shared_ui/assets/images/pieces/classic/amazon_white.svg');
      expect(pieceAsset('u', 'Classic'), 'assets/pieces/classic/bwn_black.svg');
      expect(pieceAsset('D', 'Classic'), isNull);
      expect(kingToMoveSquare('4k3/8/8/8/8/8/8/4K3 b - - 0 1'), squareIndex('e8'));
      expect(kingToMoveSquare('4k3/8/8/8/8/8/8/4K3 w - - 0 1'), squareIndex('e1'));
      // Maharajah_ui's walnut board: the last move turned blue-violet, about 0.36 opaque
      final walnut = BoardOverlayColors.of(boardThemeList.first);
      expect(walnut.latestMove.a, closeTo(0.36, 0.01));
      expect(HSLColor.fromColor(walnut.latestMove).hue, inInclusiveRange(200, 280));
      expect(formatClock(65300), '1:05.3');
      expect(formatClock(-5), '0:00.0');
      expect(formatClock(59970), '0:59.9', reason: 'never 0:60.0');
      expect(formatClock(60000), '1:00.0');
    });
  });

  for (final theme in pieceThemes) {
    test('every piece of the referee has an image filling its square: $theme', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      for (final letter in 'PNBRQACMKWFXYZHGUT'.split('')) {
        for (final l in [letter, letter.toLowerCase()]) {
          final path = pieceAsset(l, theme)!;
          final info = await vg.loadPicture(SvgStringLoader(await rootBundle.loadString(path)), null);
          expect(info.size, const Size(72, 72), reason: path);
          final image = await info.picture.toImage(72, 72);
          final data = (await image.toByteData())!;
          final rows = [
            for (var y = 0; y < 72; y++)
              if ([for (var x = 0; x < 72; x++) data.getUint8((y * 72 + x) * 4 + 3)].any((a) => a > 25)) y,
          ];
          image.dispose();
          info.picture.dispose();
          // the sets' own pieces are tested in maharajah_shared_ui
          if (path.startsWith('assets/')) {
            expect(rows.last - rows.first + 1, greaterThanOrEqualTo(69), reason: path);
          }
        }
      }
    });
  }

  group('variants', () {
    test('game and variants events', () {
      final game = AkharaEvent.parse(
        '{"event":"game","variant":"xiangqi","files":9,"ranks":10,"hands":false,"start_fen":"x",'
        '"pieces":[{"letter":"R","name":"rook","betza":"R"},{"letter":"A","name":"fers","betza":"F"},'
        '{"letter":"N","name":"horse","betza":"nN"}]}',
      ) as GameInfo;
      expect((game.files, game.ranks, game.hands), (9, 10, false));
      expect((game.boardStyle, game.onPoints), ('', false));
      final styled = AkharaEvent.parse('{"event":"game","variant":"janggi","board_style":"janggi"}') as GameInfo;
      expect((styled.boardStyle, styled.onPoints), ('janggi', true));
      expect(game.pieces[1].name, 'fers');
      final list = AkharaEvent.parse('{"event":"variants","variants":["chess","shogi"],"file":["maharajah"]}') as VariantsList;
      expect(list.variants, ['chess', 'shogi']);
      expect(list.file, ['maharajah']);

      final live = LiveTournament(['A', 'B']);
      expect(live.game.variant, '');
      live.apply(game);
      expect(live.game.variant, 'xiangqi');
    });

    test('pieces of a variant by what they are', () {
      const xiangqi = GameInfo(variant: 'xiangqi', files: 9, ranks: 10, pieces: [
        PieceInfo('R', 'rook', 'R'),
        PieceInfo('A', 'fers', 'F'),
        PieceInfo('N', 'horse', 'nN'),
        PieceInfo('Z', 'customPiece1', 'NB'),
      ]);
      expect(pieceAsset('r', 'Classic', xiangqi), 'packages/maharajah_shared_ui/assets/images/pieces/classic/rook_black.svg');
      expect(pieceAsset('A', 'Classic', xiangqi), 'assets/pieces/classic/ferz_white.svg');
      // a horse is not a knight, a letter Akhara knows is not the variant's
      expect(pieceAsset('N', 'Classic', xiangqi), isNull);
      expect(pieceAsset('M', 'Classic', xiangqi), isNull);
      expect(pieceAsset('z', 'Classic', xiangqi), 'packages/maharajah_shared_ui/assets/images/pieces/classic/archbishop_black.svg');
      expect(pieceAsset('+P', 'Classic', xiangqi), isNull);
      // Akhara's own game keeps its letters
      expect(pieceAsset('A', 'Classic'), 'packages/maharajah_shared_ui/assets/images/pieces/classic/archbishop_white.svg');
    });

    test('an unmoved pawn (D) looks like any pawn', () {
      const game = GameInfo(variant: 'maharajahd', boardStyle: 'fairy', pieces: [
        PieceInfo('P', 'pawn', 'fmWfceF'),
        PieceInfo('D', 'pawn', 'fmWfceF'),
      ]);
      expect(pieceAsset('D', 'Classic', game), pieceAsset('P', 'Classic', game));
      expect(pieceAsset('d', 'Classic', game), 'packages/maharajah_shared_ui/assets/images/pieces/classic/pawn_black.svg');
    });

    test('xiangqi pieces are discs, shogi pieces images', () {
      const xiangqi = GameInfo(variant: 'xiangqi', boardStyle: 'xiangqi', pieces: [PieceInfo('R', 'rook', 'R')]);
      expect(pieceAsset('R', 'Classic', xiangqi), isNull);
      expect(shogiAsset('R', xiangqi), isNull);
      const shogi = GameInfo(variant: 'shogi', boardStyle: 'shogi', pieces: [
        PieceInfo('P', 'shogiPawn', 'fW'),
        PieceInfo('R', 'rook', 'R'),
        PieceInfo('D', 'bers', 'RF'),
        PieceInfo('K', 'king', 'K'),
        PieceInfo('X', 'customPiece1', 'W'),
      ]);
      expect(shogiAsset('p', shogi), 'assets/pieces/shogi/fuhyo.svg');
      expect(shogiAsset('+P', shogi), 'assets/pieces/shogi/tokin.svg');
      expect(shogiAsset('+r', shogi), 'assets/pieces/shogi/ryuou.svg');
      expect(shogiAsset('D', shogi), 'assets/pieces/shogi/ryuou.svg');
      expect(shogiAsset('K', shogi), 'assets/pieces/shogi/gyokusho.svg');
      expect(shogiAsset('k', shogi), 'assets/pieces/shogi/ousho.svg');
      expect(shogiAsset('X', shogi), isNull);
      // every shogi image the map names is in the assets
      for (final name in ['fuhyo', 'kyosha', 'keima', 'ginsho', 'kinsho', 'kakugyo', 'hisha', 'gyokusho', 'ousho',
          'tokin', 'narikyo', 'narikei', 'narigin', 'ryuma', 'ryuou']) {
        expect(File('assets/pieces/shogi/$name.svg').existsSync(), isTrue, reason: name);
      }
    });

    test('boards up to 12 x 10, hands, drops', () {
      final xiangqi = parseFenPosition(
        'rnbakabnr/9/1c5c1/p1p1p1p1p/9/9/P1P1P1P1P/1C5C1/9/RNBAKABNR w - - 0 1',
        files: 9,
        ranks: 10,
      );
      expect(xiangqi.squares.length, 90);
      expect(xiangqi.squares[squareIndex('e10', files: 9, ranks: 10)!], 'k');
      expect(xiangqi.squares[squareIndex('b3', files: 9, ranks: 10)!], 'C');
      final capablanca = parseFenPosition('rnabqkbcnr/pppppppppp/10/10/10/10/PPPPPPPPPP/RNABQKBCNR w KQkq - 0 1', files: 10);
      expect(capablanca.squares[squareIndex('j1', files: 10)!], 'R');
      expect(capablanca.squares[squareIndex('i8', files: 10)!], 'n');
      final shogi = parseFenPosition('lnsgk2nl/1r4g2/p1ppp+B1pp/9/9/9/PPPPPPPPP/7R1/LNSGKGSNL[Bp] b 0 1', files: 9, ranks: 9);
      expect(shogi.squares[squareIndex('f7', files: 9, ranks: 9)!], '+B');
      expect(shogi.hand, ['B', 'p']);
      expect(parseFenPosition('8/8/8/8/8/8/8/8[] w - - 0 1').hand, isEmpty);
      expect(moveSquares('a10a9', files: 9, ranks: 10), [squareIndex('a10', files: 9, ranks: 10), squareIndex('a9', files: 9, ranks: 10)]);
      expect(moveSquares('P@e5', files: 9, ranks: 9), [squareIndex('e5', files: 9, ranks: 9)]);
      expect(moveSquares('e7e8q'), [squareIndex('e7'), squareIndex('e8')]);
    });

    test('engines are told the variant', () {
      final t = TournamentSetup(variant: 'maharajah', variantFile: '/v/maharajah.ini');
      final uci = EngineEntry(name: 'A', command: 'a', options: {'Hash': '64'}, tc: '5+0.1');
      expect(t.engineFields(uci), [
        'name=A',
        'cmd=a',
        'option.VariantPath=/v/maharajah.ini',
        'option.Hash=64',
        'tc=5+0.1',
        'option.UCI_Variant=maharajah',
      ]);
      final own = EngineEntry(name: 'B', command: 'b', options: {'UCI_Variant': 'x', 'VariantPath': 'y'});
      expect(t.engineFields(own), ['name=B', 'cmd=b', 'option.UCI_Variant=x', 'option.VariantPath=y']);
      final xboard = EngineEntry(name: 'C', command: 'c', protocol: 'xboard');
      expect(t.engineFields(xboard).last, 'variant=maharajah');
      final args = t.arguments([uci, own]);
      expect(args.sublist(args.indexOf('--variant'), args.indexOf('--variant') + 4), [
        '--variant',
        'maharajah',
        '--variant-file',
        '/v/maharajah.ini',
      ]);
      // Akhara's own game: nothing added
      expect(TournamentSetup().engineFields(uci), uci.engineFields());
      expect(TournamentSetup().arguments([uci, own]), isNot(contains('--variant')));
      final saved = TournamentSetup.fromJson(t.toJson());
      expect((saved.variant, saved.variantFile), ('maharajah', '/v/maharajah.ini'));
    });
  });

  group('app model', () {
    test('themes, board themes and language as Maharajah_ui keeps them', () async {
      final dir = await Directory.systemTemp.createTemp('akhara_ui_test');
      final model = AppModel(File('${dir.path}/settings.json'), AppSettings());
      expect(model.theme.name, 'Ocean');
      expect(model.boardTheme.name, 'Mahogany');
      expect(model.locale, isNull);
      expect(model.pieceTheme, 'Classic Gradient');
      model.settings.pieceTheme = 'nope';
      model.settings.boardTheme = 'nope';
      model.settings.themeName = 'nope';
      expect(model.boardThemeIndex, 0);
      expect(model.pieceThemeIndex, 0);
      expect(model.themeIndex, 0);
      await model.setLanguageCode('uk');
      expect(model.locale?.languageCode, 'uk');
      await model.setLanguageCode('xx'); // a language this build does not offer
      expect(model.locale, isNull);
      model.setBoardTheme(1);
      model.setPieceTheme(3);
      expect(model.pieceTheme, 'Noto');
      await model.resetSettingsToDefaults();
      expect(model.boardTheme.name, 'Mahogany');
      expect(model.pieceTheme, 'Classic Gradient');
      expect(model.languageCode, '');
      await dir.delete(recursive: true);
    });

    test('setup problems', () {
      final model = AppModel(File('/nonexistent/settings.json'), AppSettings());
      // akhara is found when referee/build exists; then the engines are missing
      expect(model.checkSetup(), findAkhara('') == null ? SetupProblem.noAkhara : SetupProblem.tooFewEngines);
      model.settings.engines.addAll([EngineEntry(name: 'A', command: 'a'), EngineEntry(name: 'B', command: 'b')]);
      model.settings.tournament.selected = ['A', 'B'];
      model.settings.tournament.sprt = true;
      if (findAkhara('') != null) expect(model.checkSetup(), isNull);
    });

    test('settings akhara would refuse are found before the start', () {
      final model = AppModel(File('/nonexistent/settings.json'), AppSettings());
      final a = EngineEntry(name: 'A', command: 'a'), b = EngineEntry(name: 'B', command: 'b');
      model.settings.engines.addAll([a, b]);
      final t = model.settings.tournament..selected = ['A', 'B'];
      a.tc = '10,5';
      expect(model.checkEngines(), SetupProblem.engineTimeControl);
      a.tc = '10.5';
      expect(model.checkEngines(), isNull);
      if (findAkhara('') == null) return;
      expect(model.checkSetup(), isNull);
      t.tc = '10 + 0.1';
      expect(model.checkSetup(), SetupProblem.timeControl);
      t
        ..tc = '10+0.1'
        ..openings = OpeningsChoice.file;
      expect(model.checkSetup(), SetupProblem.openingsFile);
      t.openingsPath = '/no/such/file.epd';
      expect(model.checkSetup(), SetupProblem.openingsFile);
      t.openingsPath = Platform.resolvedExecutable;
      expect(model.checkSetup(), isNull);
      t.seed = '-5';
      expect(model.checkSetup(), isNull); // not used in file order
      t.randomOpenings = true;
      expect(model.checkSetup(), SetupProblem.seed);
      t.seed = '9999999999999999999';
      expect(model.checkSetup(), isNull);
      t
        ..sprt = true
        ..sprtElo0 = 5;
      expect(model.checkSetup(), SetupProblem.sprtBounds);
      t
        ..sprtElo0 = 0
        ..sprtAlpha = 0.5;
      expect(model.checkSetup(), SetupProblem.sprtBounds);
      t.sprt = false;
      expect(model.checkSetup(), isNull);
    });

    test('the estimate counts the games and their time', () {
      final e = [for (final n in ['A', 'B', 'C']) EngineEntry(name: n, command: 'x')];
      final t = TournamentSetup(rounds: 10, tc: '4+0.1', concurrency: 1);
      expect(t.estimate(e.sublist(0, 1)), isNull);
      // 0.85 * (4 + 60 * 0.1) = 8.5 s an engine, 17 s a game
      expect(t.estimate(e.sublist(0, 2)), (games: 20, time: const Duration(seconds: 340)));
      expect(t.estimate(e), (games: 60, time: const Duration(seconds: 1020)));
      t.format = TournamentFormat.gauntlet;
      expect(t.estimate(e), (games: 40, time: const Duration(seconds: 680)));
      t.concurrency = 1000;
      expect(t.estimate(e)!.time, const Duration(seconds: 17)); // one game at least
      t.concurrency = 4;
      e[0].tc = '14+0.1';
      expect(t.estimate(e)!.time, const Duration(milliseconds: 255000));
      e[0].tc = 'x';
      expect(t.estimate(e), isNull);
    });

    test('engines of one tournament speak one protocol', () async {
      final model = AppModel(File('/nonexistent/settings.json'), AppSettings());
      final a = EngineEntry(name: 'A', command: 'a');
      final b = EngineEntry(name: 'B', command: 'b', protocol: 'xboard');
      final c = EngineEntry(name: 'C', command: 'c', protocol: 'xboard');
      model.settings.engines.addAll([a, b, c]);
      model.settings.tournament.selected = ['A', 'B'];
      expect(model.checkEngines(), SetupProblem.mixedProtocols);
      if (findAkhara('') != null) {
        expect(model.checkSetup(), SetupProblem.mixedProtocols);
        await expectLater(model.start(), throwsA(isA<AkharaException>()));
        expect(model.running, isFalse);
      }
      // all xboard, or all UCI: fine
      model.settings.tournament.selected = ['B', 'C'];
      expect(model.checkEngines(), isNull);
      b.protocol = 'uci';
      c.protocol = 'uci';
      expect(model.checkEngines(), isNull);
      // an engine left out of the tournament does not count
      c.protocol = 'xboard';
      model.settings.tournament.selected = ['A', 'B'];
      expect(model.checkEngines(), isNull);
    });

    test('the app itself is never taken for akhara', () {
      // Akhara.app/Contents/MacOS/akhara is the app (Akhara) on a case-insensitive disk
      final dir = Directory.systemTemp.createTempSync('akhara_self_');
      addTearDown(() => dir.deleteSync(recursive: true));
      final app = File('${dir.path}/Akhara')..writeAsStringSync('app');
      final other = File('${dir.path}/referee')..writeAsStringSync('referee');
      final caseInsensitive = File('${dir.path}/akhara').existsSync();
      expect(isAppItself(app.path, executable: app.path), isTrue);
      expect(isAppItself('${dir.path}/akhara', executable: app.path), caseInsensitive);
      expect(isAppItself(other.path, executable: app.path), isFalse);
      expect(isAppItself('${dir.path}/missing', executable: app.path), isFalse);
      final found = findAkhara('');
      if (found != null) expect(isAppItself(found), isFalse);
    });
  });

  group('l10n', () {
    test('every language has every key of English', () {
      final en = (jsonDecode(File('l10n/app_en.arb').readAsStringSync()) as Map).keys
          .where((k) => !k.startsWith('@'))
          .toSet();
      for (final code in ['ar', 'bn', 'de', 'es', 'fr', 'hi', 'id', 'ja', 'ko', 'pl', 'pt', 'ru', 'tr', 'uk', 'ur']) {
        final arb = (jsonDecode(File('l10n/app_$code.arb').readAsStringSync()) as Map).keys.toSet();
        expect(en.difference(arb), isEmpty, reason: code);
      }
    });
  });

  group('live tournament', () {
    test(
      "the graph's shares: the mean of both engines' views, a mate at once",
      () {
        final game = LiveGame(
          const GameStarted(
            game: 1,
            round: '1',
            white: 'A',
            black: 'B',
            fen: 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1',
            whiteTc: '10+0',
            blackTc: '10+0',
            whiteClockMs: 10000,
            blackClockMs: 10000,
          ),
          DateTime(2026),
        );
        expect(game.whiteShares, isEmpty);
        // each engine's own score: White's says +200, Black's says the game is even
        for (final score in const [
          Score(cp: 200),
          Score(cp: 0),
          Score(cp: 200),
          null,
          Score(cp: 200),
          Score(mate: -3),
        ]) {
          game.moves.add(LiveMove('', '', '', score, 0));
        }
        final shares = game.whiteShares;
        final alone = shares[1]!; // the first move has none before it
        expect(alone, closeTo(0.679, 0.001));
        expect(shares[0], 0.5);
        expect(shares[2], closeTo((alone + 0.5) / 2, 1e-9));
        expect(shares[3], shares[2]); // no teeth between the two engines
        expect(shares[4], shares[3]); // no score: the last share stays
        expect(shares[5], alone); // after a move without one it stands alone
        expect(shares[6], 1.0); // Black is mated: White's win, not a mean
      },
    );

    // Regression: against MicroChess, which prints no scores, every second share
    // was null, and the graph, which joins neighbours only, drew nothing.
    test("the graph's shares when one engine, or both, give no score", () {
      LiveGame play(List<Score?> scores) {
        final game = LiveGame(
          const GameStarted(
            game: 1,
            round: '1',
            white: 'MicroChess',
            black: 'B',
            fen: 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1',
            whiteTc: '10+0',
            blackTc: '10+0',
            whiteClockMs: 10000,
            blackClockMs: 10000,
          ),
          DateTime(2026),
        );
        for (final score in scores) {
          game.moves.add(LiveMove('', '', '', score, 0));
        }
        return game;
      }

      final shares = play(const [
        null,
        Score(cp: 0),
        null,
        Score(cp: -200),
        null,
      ]).whiteShares;
      expect(shares.take(4), [0.5, null, 0.5, 0.5]);
      expect(shares[4], closeTo(0.679, 0.001)); // Black's -200 is White's +200
      expect(shares[5], shares[4]);
      expect(play(const [null, null, null]).whiteShares, [
        0.5,
        null,
        null,
        null,
      ]);
    });

    test('events build games, standings and clocks', () {
      var now = DateTime(2026, 12, 1, 12);
      final live = LiveTournament(['A', 'B'], clock: () => now);
      live.apply(
        const GameStarted(
          game: 1,
          round: '1',
          white: 'A',
          black: 'B',
          fen: 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1',
          whiteTc: '10+0',
          blackTc: '10+0',
          whiteClockMs: 10000,
          blackClockMs: 10000,
        ),
      );
      now = now.add(const Duration(seconds: 2));
      expect(live.running[1]!.clocksAt(now), (8000, 10000));
      live.apply(
        const MovePlayed(
          game: 1,
          ply: 1,
          uci: 'e2e4',
          san: 'e4',
          fen: 'rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq e3 0 1 -',
          score: Score(cp: 30),
          timeMs: 2000,
          whiteClockMs: 8000,
          blackClockMs: 10000,
        ),
      );
      now = now.add(const Duration(seconds: 1));
      expect(live.running[1]!.clocksAt(now), (8000, 9000));
      // every position of the game stays, for stepping back through it
      expect(live.running[1]!.fenAt(0), startsWith('rnbqkbnr/pppppppp/8/8/8/'));
      expect(live.running[1]!.fenAt(1), startsWith('rnbqkbnr/pppppppp/8/8/4P3/'));
      expect(live.running[1]!.moves.single.givesCheck, isFalse);
      expect(const LiveMove('Qxf7#', 'h5f7', '', null, 0).givesCheck, isTrue);
      expect(live.running[1]!.lastMoveOf(white: true), 0);
      expect(live.running[1]!.lastMoveOf(white: false), isNull);
      expect(live.running[1]!.whiteScore(0)!.cp, 30);
      // Black's own score reads from White's side the other way round
      expect(const Score(cp: 30, depth: 9).flipped.cp, -30);
      expect(const Score(mate: 2).flipped.mate, -2);
      expect(Score.fromJson({'cp': 34, 'depth': 18})!.depth, 18);
      expect(const Score(cp: 25).sign, 0);
      expect(const Score(cp: -140).sign, -1);
      // a paused game's clocks stand still, and run on from the resume
      live.apply(
        const MovePlayed(
          game: 1,
          ply: 2,
          uci: 'e7e5',
          san: 'e5',
          fen: 'rnbqkbnr/pppp1ppp/8/4p3/4P3/8/PPPP1PPP/RNBQKBNR w KQkq e6 0 2 -',
          score: null,
          timeMs: 1000,
          whiteClockMs: 8000,
          blackClockMs: 9000,
        ),
      );
      live.apply(const GamePaused(1));
      now = now.add(const Duration(seconds: 30));
      expect(live.running[1]!.clocksAt(now), (8000, 9000));
      live.apply(const GameResumed(1));
      now = now.add(const Duration(seconds: 1));
      expect(live.running[1]!.clocksAt(now), (7000, 9000));
      live.apply(
        const GameFinished(
          game: 1,
          result: '1-0',
          termination: 'checkmate',
          reason: 'checkmate',
          detail: '',
          pgn: 'P1\n',
        ),
      );
      expect(live.running, isEmpty);
      expect(live.pgn, 'P1\n');
      live.apply(
        const StandingsUpdated(1, [
          Standing(name: 'A', wins: 0, draws: 0, losses: 1, points: 0),
          Standing(name: 'B', wins: 1, draws: 0, losses: 0, points: 1),
        ]),
      );
      expect(live.ranked.first.name, 'B');
      live.apply(const TournamentFinished(true, []));
      expect(live.done && live.cancelled, isTrue);
    });
  });

  test('a finished game is packed, and nothing of it is lost', () {
    final live = LiveTournament(['A', 'B']);
    const startFen = 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1';
    const fen = 'r1bqkbnr/pppp1ppp/2n5/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq - 2 3';
    void play(int game) {
      live.apply(GameStarted(
        game: game, round: '1', white: 'A', black: 'B', fen: startFen,
        whiteTc: '1', blackTc: '1', whiteClockMs: 1000, blackClockMs: 1000,
      ));
      for (var ply = 1; ply <= 120; ++ply) {
        live.apply(MovePlayed(
          game: game, ply: ply, uci: 'g1f3', san: 'Nf3', fen: '$fen $game $ply',
          score: switch (ply % 3) { 0 => null, 1 => Score(cp: ply, depth: 9), _ => const Score(mate: -2) },
          timeMs: ply, whiteClockMs: 900, blackClockMs: 800,
        ));
      }
      live.apply(GameFinished(
        game: game, result: '1-0', termination: 'checkmate', reason: 'mate', detail: 'd', pgn: '[Game "$game"] ü\n\n',
      ));
    }

    play(1);
    play(2);
    // one, the other and back: only the last one looked at stays open
    for (final n in [1, 2, 1]) {
      final game = live.finished[n - 1];
      expect(game.moves.length, 120);
      expect((game.moves[0].score!.cp, game.moves[0].score!.depth), (1, 9));
      expect((game.moves[1].score!.mate, game.moves[2].score), (-2, null));
      expect((game.moves[5].uci, game.moves[5].san, game.moves[5].timeMs), ('g1f3', 'Nf3', 6));
      expect((game.fenAt(0), game.fenAt(120), game.fen), (startFen, '$fen $n 120', '$fen $n 120'));
      expect((game.pgn, game.finished!.termination, game.finished!.detail), ('[Game "$n"] ü\n\n', 'checkmate', 'd'));
      // the FENs alone are over 8000 characters
      expect(game.packedBytes, inInclusiveRange(1, 2000));
    }
    expect(live.pgn, '[Game "1"] ü\n\n[Game "2"] ü\n\n');
  });

  test('the standings rank as akhara does: by score percentage', () {
    Standing s(String name, int w, int l) => Standing(name: name, wins: w, draws: 0, losses: l, points: w.toDouble());
    // core_tournament.standings_rank_by_score_percentage has the same table
    final table = [s('Hero', 4, 8), s('Best', 3, 1), s('Idle', 0, 0), s('Same', 2, 4), s('Worst', 1, 3)];
    expect(Standing.ranked(table).map((s) => s.name), ['Best', 'Hero', 'Same', 'Worst', 'Idle']);
  });

  test('nodes per move: read, estimated without a time, not for xboard', () {
    expect(parseTimeControl('nodes=100000')?.nodes, 100000);
    for (final bad in ['nodes=', 'nodes=0', 'nodes=-1', 'nodes=1.5', 'nodes=1000000000000', 'nodes']) {
      expect(parseTimeControl(bad), isNull, reason: bad);
    }
    final uci = [EngineEntry(name: 'A', command: 'a'), EngineEntry(name: 'B', command: 'b')];
    final t = TournamentSetup(tc: 'nodes=5000', rounds: 3);
    expect(t.estimate(uci), (games: 6, time: null));
    expect(t.arguments(uci), containsAllInOrder(['--tc', 'nodes=5000']));
    expect(t.nodesNeedUci(uci), isFalse);
    final xboard = EngineEntry(name: 'X', command: 'x', protocol: 'xboard');
    expect(t.nodesNeedUci([xboard]), isTrue);
    expect(t.nodesNeedUci([xboard.copy()..tc = '10+0.1']), isFalse);
  });

  test('a PGN file that cannot be written is a warning of its own', () {
    final event = AkharaEvent.parse(
      '{"event":"warning","kind":"pgn_unwritten","engine":"","game":"","value":"/full/games.pgn","held":true}',
    ) as EngineWarning;
    expect((event.kind, event.value, event.held), (EngineWarningKind.pgnUnwritten, '/full/games.pgn', true));
  });

  // akhara that has to be killed: still the user's stop, not an error
  test('no error after the user\'s stop, however akhara ends', () async {
    final dir = Directory.systemTemp.createTempSync('akhara_ui_test');
    addTearDown(() => dir.deleteSync(recursive: true));
    for (final (name, lines) in [
      ('deaf', "trap '' TERM\nwhile :; do sleep 0.1; done"),
      ('failing', 'read line\necho \'{"event":"error","message":"late"}\'\necho late >&2\nexit 1'),
    ]) {
      final script = File('${dir.path}/$name')..writeAsStringSync('#!/bin/sh\necho \'{"event":"seed","seed":7}\'\n$lines\n');
      await Process.run('chmod', ['+x', script.path]);
      final run = await TournamentRun.start(script.path, []);
      final live = LiveTournament(['A', 'B']);
      final started = Completer<void>();
      final done = run.events.forEach((e) {
        live.apply(e);
        if (!started.isCompleted) started.complete();
      });
      await started.future;
      await run.stop(grace: const Duration(milliseconds: 300));
      await done.timeout(const Duration(seconds: 10));
      live.ended(stopped: run.stopRequested);
      expect((live.done, live.cancelled, live.error), (true, true, null), reason: name);
    }
  }, skip: Platform.isWindows ? 'shell scripts' : null);

  // The real binary and the fake engine, when referee/build has them.
  final akhara = findAkhara('');
  final fake = File('../referee/build/akhara_fake_engine${Platform.isWindows ? '.exe' : ''}');
  group('akhara binary', skip: akhara == null || !fake.existsSync() ? 'referee/build not built' : null, () {
    test('probe reads the options', () async {
      final info = await probeEngine(akhara!, EngineEntry(name: 'X', command: '${quoteCommandWord(fake.absolute.path)} --name Fake'));
      expect(info.name, 'Fake');
      expect(info.options.map((o) => o.name), contains('Use NNUE'));
      await expectLater(
        probeEngine(akhara, EngineEntry(name: 'X', command: '/no/such/engine')),
        throwsA(isA<AkharaException>()),
      );
    });

    test('lists the variants, a variants file\'s too', () async {
      final list = await listVariants(akhara!, variantFile: File('../referee/fsf/maharajah.ini').absolute.path);
      expect(list.variants, containsAll(['chess', 'shogi', 'xiangqi', 'maharajah']));
      expect(list.file, ['maharajah', 'maharajahd']);
      await expectLater(listVariants(akhara, variantFile: '/no/such.ini'), throwsA(isA<AkharaException>()));
    });

    test('a variant tournament sends its game first', () async {
      final engines = [
        for (final n in ['A', 'B']) EngineEntry(name: n, command: quoteCommandWord(fake.absolute.path)),
      ];
      final run = await TournamentRun.start(
        akhara!,
        TournamentSetup(rounds: 1, maxMoves: 2, variant: 'capablanca').arguments(engines),
      );
      final events = await run.events.toList();
      final game = events.whereType<GameInfo>().single;
      expect((game.variant, game.files, game.ranks), ('capablanca', 10, 8));
      expect(events.first, isA<GameInfo>());
    });

    test('a tournament runs, and stop cancels it', () async {
      final engines = [
        EngineEntry(name: 'A', command: '${quoteCommandWord(fake.absolute.path)} --mode random --sleep 10'),
        EngineEntry(name: 'B', command: '${quoteCommandWord(fake.absolute.path)} --mode random --seed 5 --sleep 10'),
      ];
      final run = await TournamentRun.start(akhara!, TournamentSetup(rounds: 20, maxMoves: 10).arguments(engines));
      final live = LiveTournament(['A', 'B']);
      final done = run.events.forEach((e) {
        live.apply(e);
        if (e is GameFinished && live.finished.length == 2) run.stop();
      });
      await done.timeout(const Duration(seconds: 30));
      expect(await run.exitCode, 0);
      expect(live.done && live.cancelled, isTrue);
      expect(live.finished.length, inInclusiveRange(2, 3));
      expect(live.standings.fold<int>(0, (n, s) => n + s.games), live.finished.length * 2);
      expect(live.error, isNull);
    });

    test('pause holds the games until resume', () async {
      final engines = [
        EngineEntry(name: 'A', command: '${quoteCommandWord(fake.absolute.path)} --mode random --sleep 20'),
        EngineEntry(name: 'B', command: '${quoteCommandWord(fake.absolute.path)} --mode random --seed 5 --sleep 20'),
      ];
      final run = await TournamentRun.start(akhara!, TournamentSetup(rounds: 1, maxMoves: 10).arguments(engines));
      final live = LiveTournament(['A', 'B']);
      var pausedAt = DateTime(0), resumedAt = DateTime(0), movesOnHold = 0;
      final events = run.events.listen((e) {
        live.apply(e);
        if (e is MovePlayed && e.ply == 3 && live.finished.isEmpty) run.pause();
        if (e is MovePlayed && live.running[e.game]!.paused) ++movesOnHold;
        if (e is GamePaused) {
          pausedAt = DateTime.now();
          Future<void>.delayed(const Duration(milliseconds: 300), run.resume);
        }
        if (e is GameResumed) resumedAt = DateTime.now();
      });
      await events.asFuture<void>().timeout(const Duration(seconds: 30));
      expect(await run.exitCode, 0);
      expect(resumedAt.difference(pausedAt).inMilliseconds, greaterThanOrEqualTo(250));
      expect(movesOnHold, 0);
      expect(live.done && !live.cancelled, isTrue);
      expect(live.finished.length, 2);
    });

    test('an engine that writes Latin-1 is read, and its tournament ends', () async {
      final command = '${quoteCommandWord(fake.absolute.path)} --latin1';
      final info = await probeEngine(akhara!, EngineEntry(name: 'X', command: command));
      expect(info.author, 'J\uFFFDrg');
      final engines = [
        for (final n in ['A', 'B']) EngineEntry(name: n, command: command),
      ];
      final run = await TournamentRun.start(akhara, TournamentSetup(rounds: 1, maxMoves: 2).arguments(engines));
      final events = await run.events.toList().timeout(const Duration(seconds: 20));
      expect(events.last, isA<TournamentFinished>());
      expect(events.whereType<ErrorEvent>(), isEmpty);
    });

    AppController controller([AppSettings? settings]) {
      final dir = Directory.systemTemp.createTempSync('akhara_ui_test');
      return AppController(File('${dir.path}/settings.json'), (settings ?? AppSettings())..akharaPath = akhara!);
    }

    test('stop does not wait for the move being thought about', () async {
      final app = controller(AppSettings(
        engines: [
          // two moves in the first game; thinks at its first of the second until told to move
          EngineEntry(name: 'A', command: '${quoteCommandWord(fake.absolute.path)} --think-at 3'),
          EngineEntry(name: 'B', command: quoteCommandWord(fake.absolute.path)),
        ],
        tournament: TournamentSetup(rounds: 1, tc: '3600+0', maxMoves: 2, selected: ['A', 'B']),
      ));
      await app.start();
      final live = app.live!;
      for (var i = 0; i < 500 && (live.finished.isEmpty || live.running.isEmpty); ++i) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      expect((live.finished.length, live.running.length), (1, 1));
      await Future<void>.delayed(const Duration(milliseconds: 300));
      final clock = Stopwatch()..start();
      await app.stop();
      while (app.running || app.history.records.firstOrNull?.status == TournamentStatus.running) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      expect((live.error, live.cancelled, live.finished.length), (null, true, 1));
      expect(app.history.records.single.status, TournamentStatus.stopped);
      expect(app.history.records.single.error, '');
      expect(clock.elapsed.inSeconds, lessThan(5));
    });

    test('an added engine tells its protocol, name and options', () async {
      final app = controller();
      final uci = app.addEngine(fake.absolute.path);
      expect((uci.name, uci.directory), ('akhara_fake_engine', fake.absolute.parent.path));
      final reading = app.readEngine(uci, identify: true, placeholder: uci.name);
      expect(app.isReading(uci), isTrue);
      await reading;
      expect(app.isReading(uci), isFalse);
      expect((uci.name, uci.protocol), ('FakeEngine', 'uci'));
      expect(uci.advertised.map((o) => o.name), contains('Hash'));

      // silent over UCI: xboard, long before the UCI timeout of 10 s
      final xboard = app.addEngine(fake.absolute.path)..command += ' --no-uciok --name Winner';
      final clock = Stopwatch()..start();
      await app.readEngine(xboard, identify: true, placeholder: xboard.name);
      expect((xboard.name, xboard.protocol), ('Winner', 'xboard'));
      expect(clock.elapsed.inSeconds, lessThan(8));

      // a program that is no engine stays in the list under its file's name
      final none = app.addEngine('/no/such/engine.exe');
      await expectLater(
        app.readEngine(none, identify: true, placeholder: none.name),
        throwsA(isA<AkharaException>()),
      );
      expect((none.name, app.isReading(none), app.settings.engines.length), ('engine', false, 3));
    });

    test('the first run can start at once; Try it leaves the setup alone', () async {
      final dir = Directory.systemTemp.createTempSync('akhara_ui_test');
      final app = await AppController.load(File('${dir.path}/settings.json'));
      app.settings.akharaPath = akhara!;
      expect(app.checkSetup(), isNull);
      expect(app.onlyBuiltIn, isTrue);
      await app.probe(app.settings.engines.first);
      final before = app.settings.toJson().toString();
      // two taps: one tournament
      await Future.wait([app.startTrial(), app.startTrial()]);
      final live = app.live!;
      for (var i = 0; i < 500 && live.running.values.every((g) => g.moves.length < 4); ++i) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      expect(live.running.values.single.moves.length, greaterThanOrEqualTo(4));
      expect(live.engineNames, ['Akhara Sparring', 'Akhara Sparring (depth 4)']);
      await app.stop();
      expect((live.error, live.warnings.length), (null, 0));
      expect(app.settings.toJson().toString(), before);
      app.settings.engines.add(EngineEntry(name: 'Mine', command: '/mine'));
      expect(app.onlyBuiltIn, isFalse);
    }, skip: findSparring(akhara) == null ? 'no akhara_sparring' : null);

    for (final (openings, variant) in [
      (OpeningsChoice.book, ''),
      (OpeningsChoice.pieces17, ''),
      (OpeningsChoice.book, 'fischerandom'),
    ]) {
      test('akhara plays its ${openings.name} openings ($variant)', () async {
        final engines = [
          for (final name in ['A', 'B']) EngineEntry(name: name, command: quoteCommandWord(fake.absolute.path)),
        ];
        final t = TournamentSetup(rounds: 3, openings: openings, variant: variant);
        // the schedule alone: the fake engine does not know every game
        final run = await TournamentRun.start(akhara!, t.arguments(engines)..remove('--hold-on-trouble'));
        final schedule = (await run.events.firstWhere((e) => e is TournamentStarted) as TournamentStarted).schedule;
        await run.stop();
        expect(schedule.map((g) => g.fen).toSet().length, 3);
        expect(schedule[0].fen, schedule[1].fen);
      });
    }

    test('the app and akhara agree on what a time control is', () async {
      for (final (tc, good) in const [
        ('nodes=1', true), ('nodes=0', false), ('nodes=1e3', false), ('nodes=1000000000000', false),
        ('10+0.1', true), ('10', true), ('.5+0', true), ('10.', true), ('1000000', true),
        ('', false), ('10,5', false), ('10 + 1', false), ('0+1', false), ('0.0004', false), ('10+', false),
        ('+1', false), ('-1', false), ('1000001', false), ('10+0.1+1', false), ('a', false),
      ]) {
        expect(parseTimeControl(tc) != null, good, reason: "'$tc'");
        // no such engine: the run ends there when the time control passed
        final run = await Process.run(akhara!, [
          for (final n in ['A', 'B']) ...['--engine', 'name=$n', 'cmd=/no/such/engine'], '--tc', tc,
        ]);
        expect('${run.stderr}'.contains(RegExp('time control|bad limit')), !good, reason: "'$tc': ${run.stderr}");
      }
    });

    test('an engine that keeps failing holds the tournament until the answer', () async {
      final dir = await Directory.systemTemp.createTemp('akhara_ui_test');
      final fish = quoteCommandWord(fake.absolute.path);
      final app = AppController(
        File('${dir.path}/settings.json'),
        AppSettings(
          akharaPath: akhara!,
          engines: [
            EngineEntry(name: 'A', command: fish),
            EngineEntry(name: 'B', command: '$fish --illegal-at 1'),
          ],
          tournament: TournamentSetup(rounds: 2, maxMoves: 2, selected: ['A', 'B']),
        ),
      );
      await app.start();
      final live = app.live!;
      Future<void> until(bool Function() ready) async {
        for (var i = 0; i < 500 && !ready(); ++i) {
          await Future<void>.delayed(const Duration(milliseconds: 20));
        }
        expect(ready(), isTrue);
      }

      await until(() => app.paused);
      expect((live.warnings.single.engine, live.warnings.single.kind), ('B', EngineWarningKind.repeatedFailures));
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(live.finished.length, 2, reason: 'no game starts before the answer');
      await app.resume();
      expect(live.warnings, isEmpty);
      await until(() => !app.running);
      expect((live.finished.length, live.cancelled, live.error), (4, false, null));
    });

    test('a bad argument becomes an error event', () async {
      final run = await TournamentRun.start(akhara!, ['--json', '--bogus']);
      final events = await run.events.toList();
      expect(events.whereType<ErrorEvent>().single.message, contains('--bogus'));
      expect(await run.exitCode, 2);
    });
  });
}
