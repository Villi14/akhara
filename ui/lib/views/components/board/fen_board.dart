// A read-only board showing a FEN: Maharajah_ui's MistakePuzzleBoard
// (mistake_puzzles_view/mistake_puzzle_board.dart) with its
// EditorNotationOverlay, fed from a FEN instead of a puzzle session, for any
// board up to 12 x 10 and, in games with drops, the pieces in hand. Piece
// images: Wikimedia Commons (assets/pieces/README.md).

import 'dart:math';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:maharajah_shared_ui/model/app_colors.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/board_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/board_frame_relief.dart';
import 'package:maharajah_shared_ui/views/components/shared/board_tile_image.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/protocol.dart';
import 'piece_bounds.dart';

/// A FEN's board: [files] x [ranks] squares row by row from the top, each a
/// piece (its letter, or "+" and the letter of a promoted piece) or null, and
/// the pieces in hand (letters, both colours; FEN "[...]" after the placement).
class FenPosition {
  final int files, ranks;
  final List<String?> squares;
  final List<String> hand;
  const FenPosition(this.files, this.ranks, this.squares, this.hand);
}

/// The position of [fen] on a board of [files] x [ranks].
FenPosition parseFenPosition(String fen, {int files = 8, int ranks = 8}) {
  final squares = List<String?>.filled(files * ranks, null);
  var placement = fen.split(' ').first;
  final hand = <String>[];
  final open = placement.indexOf('[');
  if (open >= 0) {
    final close = placement.indexOf(']', open);
    for (final ch
        in placement
            .substring(open + 1, close < 0 ? placement.length : close)
            .split('')) {
      if (ch != '-') hand.add(ch);
    }
    placement = placement.substring(0, open);
  }
  var row = 0, col = 0;
  var number = '';
  var promoted = false;
  void flushNumber() {
    if (number.isNotEmpty) col += int.parse(number);
    number = '';
  }

  for (final ch in placement.split('')) {
    if (ch == '/') {
      flushNumber();
      row++;
      col = 0;
    } else if (int.tryParse(ch) != null) {
      number += ch;
    } else if (ch == '+') {
      flushNumber();
      promoted = true;
    } else if (ch == '~') {
      // crazyhouse's mark of a promoted piece: drawn as the piece
    } else {
      flushNumber();
      if (row < ranks && col < files) {
        squares[row * files + col] = promoted ? '+$ch' : ch;
      }
      promoted = false;
      col++;
    }
  }
  return FenPosition(files, ranks, squares, hand);
}

/// The 64 squares a8..h1 (row by row from the top), each a FEN letter or null.
List<String?> parseFenBoard(String fen) => parseFenPosition(fen).squares;

/// Square index (0 = the top left, a8 on a chess board) of "e2" or "a10", or null.
int? squareIndex(String name, {int files = 8, int ranks = 8}) {
  final match = RegExp(r'^([a-z])(\d+)$').firstMatch(name);
  if (match == null) return null;
  final file = match.group(1)!.codeUnitAt(0) - 'a'.codeUnitAt(0);
  final rank = int.parse(match.group(2)!) - 1;
  if (file >= files || rank < 0 || rank >= ranks) return null;
  return (ranks - 1 - rank) * files + file;
}

/// The squares a move touches ("e2e4", "a10a9", "e7e8q"; a drop "P@e5" only its
/// target), as square indices.
List<int> moveSquares(String uci, {int files = 8, int ranks = 8}) {
  final drop = RegExp(r'@([a-z]\d+)').firstMatch(uci);
  if (drop != null) {
    return [?squareIndex(drop.group(1)!, files: files, ranks: ranks)];
  }
  final match = RegExp(r'^([a-z]\d+)([a-z]\d+)').firstMatch(uci);
  if (match == null) return const [];
  return [
    ?squareIndex(match.group(1)!, files: files, ranks: ranks),
    ?squareIndex(match.group(2)!, files: files, ranks: ranks),
  ];
}

/// The image of each FEN letter (uppercase): Wikimedia Commons files, and the
/// six pieces Commons lacks drawn from them (assets/pieces/README.md,
/// tool/compose_pieces.py).
const pieceImages = {
  'K': 'commons/king',
  'Q': 'commons/queen',
  'R': 'commons/rook',
  'B': 'commons/bishop',
  'N': 'commons/knight',
  'P': 'commons/pawn',
  'A': 'derived/archbishop', // BN (CSS inlined)
  'C': 'commons/chancellor', // RN
  'M': 'derived/amazon', // QN (CSS inlined)
  'W': 'commons/wazir',
  'F': 'commons/ferz',
  'Z': 'commons/centaur', // WFN
  'X': 'derived/wn',
  'Y': 'derived/fn',
  'H': 'derived/bw',
  'G': 'derived/rf',
  'U': 'derived/bwn',
  'T': 'derived/rfn',
};

/// A Fairy-Stockfish piece's image by its name, for the pieces whose moves the
/// image shows (a xiangqi horse is no knight: it has none).
const _imageByName = {
  'pawn': 'commons/pawn',
  'king': 'commons/king',
  'queen': 'commons/queen',
  'rook': 'commons/rook',
  'bishop': 'commons/bishop',
  'knight': 'commons/knight',
  'archbishop': 'derived/archbishop',
  'chancellor': 'commons/chancellor',
  'amazon': 'derived/amazon',
  'wazir': 'commons/wazir',
  'fers': 'commons/ferz',
  'centaur': 'commons/centaur',
  'dragonHorse': 'derived/bw',
  'bers': 'derived/rf',
};

/// ... and by its moves (Betza), for the variant files' own pieces.
const _imageByBetza = {
  'Q': 'commons/queen',
  'R': 'commons/rook',
  'B': 'commons/bishop',
  'N': 'commons/knight',
  'BN': 'derived/archbishop',
  'NB': 'derived/archbishop',
  'RN': 'commons/chancellor',
  'NR': 'commons/chancellor',
  'QN': 'derived/amazon',
  'NQ': 'derived/amazon',
  'W': 'commons/wazir',
  'F': 'commons/ferz',
  'WN': 'derived/wn',
  'NW': 'derived/wn',
  'FN': 'derived/fn',
  'NF': 'derived/fn',
  'WFN': 'commons/centaur',
  'FWN': 'commons/centaur',
  'KN': 'commons/centaur',
  'NK': 'commons/centaur',
  'BW': 'derived/bw',
  'WB': 'derived/bw',
  'RF': 'derived/rf',
  'FR': 'derived/rf',
  'BWN': 'derived/bwn',
  'RFN': 'derived/rfn',
};

/// Shogi's pieces (Ryoko set, Wikimedia Commons; assets/pieces/README.md) by the
/// Fairy-Stockfish piece name; a promoted one ("+P") by the piece it was.
const _shogiByName = {
  'shogiPawn': 'fuhyo',
  'lance': 'kyosha',
  'shogiKnight': 'keima',
  'silver': 'ginsho',
  'gold': 'kinsho',
  'bishop': 'kakugyo',
  'rook': 'hisha',
  'bers': 'ryuou', // the dragon, a promoted rook
  'dragonHorse': 'ryuma', // a promoted bishop
};
const _shogiPromoted = {
  'fuhyo': 'tokin',
  'kyosha': 'narikyo',
  'keima': 'narikei',
  'ginsho': 'narigin',
  'kakugyo': 'ryuma',
  'hisha': 'ryuou',
};

/// The shogi image of a piece of a shogi-style [game], or null: the first
/// player's king is the jeweled general (gyokusho), the second's the king (ousho).
/// Both players' pieces are the same image, the second's turned round.
String? shogiAsset(String letter, GameInfo game) {
  if (game.boardStyle != 'shogi') return null;
  final promoted = letter.startsWith('+');
  final bare = promoted ? letter.substring(1) : letter;
  final upper = bare.toUpperCase();
  for (final piece in game.pieces) {
    if (piece.letter.toUpperCase() != upper) continue;
    var image = piece.name == 'king'
        ? (upper == bare ? 'gyokusho' : 'ousho')
        : _shogiByName[piece.name];
    if (image != null && promoted) image = _shogiPromoted[image];
    return image == null ? null : 'assets/pieces/shogi/$image.svg';
  }
  return null;
}

/// The image of a piece of [game] ([letter] as the FEN writes it), or null to
/// draw its letter: Akhara's game by the letters above, a Fairy-Stockfish
/// variant by what its piece is (name, then moves). A promoted piece ("+P")
/// keeps its letter.
String? pieceImageKey(String letter, [GameInfo? game]) {
  if (letter.startsWith('+')) return null;
  final upper = letter.toUpperCase();
  if (game == null || game.variant.isEmpty) return pieceImages[upper];
  // xiangqi's and janggi's pieces are discs: none of them is a chess piece
  if (game.onPoints) return null;
  for (final piece in game.pieces) {
    if (piece.letter.toUpperCase() != upper) continue;
    return _imageByName[piece.name] ?? _imageByBetza[piece.betza];
  }
  return null;
}

/// Asset of a FEN letter's image, or null for a letter drawn as such.
String? pieceAsset(String letter, [GameInfo? game]) {
  final image = pieceImageKey(letter, game);
  if (image == null) return null;
  return 'assets/pieces/${image}_${letter.toUpperCase() == letter ? 'white' : 'black'}.svg';
}

/// The square of the king of the side to move in [fen], or null.
int? kingToMoveSquare(String fen, {int files = 8, int ranks = 8}) {
  final king = fen.split(' ').elementAtOrNull(1) == 'b' ? 'k' : 'K';
  final index = parseFenPosition(
    fen,
    files: files,
    ranks: ranks,
  ).squares.indexOf(king);
  return index < 0 ? null : index;
}

/// The position [fen] the way Maharajah_ui's ChessBoardWidget and its Flame
/// board (logic/chess_game.dart) draw a game: the last move [lastMove]
/// ("e2e4") and, when [inCheck], the king of the side to move marked in the
/// colours that board works out from the theme; each piece in its square less
/// ten pixels. White at the bottom unless [flipped]. [game] gives the board's
/// size and its pieces (default: Akhara's 8 x 8); with hands, Black's pieces in
/// hand are shown above the board and White's below (swapped when flipped).
/// Xiangqi and janggi put the pieces on the points of a grid with the palaces'
/// diagonals (and xiangqi's river); shogi's board is one colour, ruled.
class FenBoard extends StatelessWidget {
  const FenBoard({
    super.key,
    required this.fen,
    required this.theme,
    this.game = GameInfo.akhara,
    this.lastMove,
    this.inCheck = false,
    this.flipped = false,
    this.showNotation = true,
    this.maxWidth = double.infinity,
  });

  final String fen;
  final BoardTheme theme;
  final GameInfo game;
  final String? lastMove;
  final bool inCheck;
  final bool flipped;
  final bool showNotation;
  final double maxWidth;

  /// A hand's row is this many squares high.
  static const double _handRow = 0.8;

  @override
  Widget build(BuildContext context) {
    final files = game.files, ranks = game.ranks;
    final position = parseFenPosition(fen, files: files, ranks: ranks);
    final squares = position.squares;
    final count = files * ranks;
    final marked = <int>{
      if (lastMove case final m?) ...moveSquares(m, files: files, ranks: ranks),
    };
    final checked = inCheck
        ? kingToMoveSquare(fen, files: files, ranks: ranks)
        : null;
    final overlays = BoardOverlayColors.of(theme);
    final handRows = game.hands ? 2 : 0;
    final ruled = game.onPoints || game.boardStyle == 'shogi';

    // A chess board is never mirrored, whatever the locale.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Align(
        alignment: Alignment.topCenter,
        child: LayoutBuilder(
          builder: (context, constraints) {
            const divisor = AppConstants.boardOuterBorderDivisor;
            const innerBorderWidth = AppConstants.boardInnerBorderWidth;
            // the board's width w sets its frame (w / divisor + the inner
            // border), its squares ((w - 2 frame) / files) and so its height:
            // all linear in w, so the height a given space allows solves for w
            final available = min(constraints.maxWidth, maxWidth);
            final tilePerWidth = (1 - 2 / divisor) / files;
            final tileOffset = -2 * innerBorderWidth / files;
            final rows = ranks + handRows * _handRow;
            var boardWidth = available;
            if (constraints.maxHeight.isFinite) {
              final heightPerWidth = tilePerWidth * rows + 2 / divisor;
              final heightOffset = tileOffset * rows + 2 * innerBorderWidth;
              boardWidth = min(
                boardWidth,
                (constraints.maxHeight - heightOffset) / heightPerWidth,
              );
            }
            boardWidth = max(boardWidth, 0.0);
            final outerBorderWidth = boardWidth / divisor;
            final totalFrame = outerBorderWidth + innerBorderWidth;
            final tile = max(0.0, (boardWidth - totalFrame * 2) / files);
            final innerWidth = tile * files, innerHeight = tile * ranks;
            final boardHeight = innerHeight + totalFrame * 2;
            // Maharajah_ui's ChessGame._drawPieces: tileSize - 10.
            // a shogi piece's drawing keeps a margin of its own: the whole square
            final pieceSize = max(
              0.0,
              game.boardStyle == 'shogi' ? tile : tile - 10,
            );

            Widget square(int index) {
              final cell = flipped ? count - 1 - index : index;
              final row = cell ~/ files, col = cell % files;
              // a1 is dark on every board: count from the bottom left
              final light = ((ranks - 1 - row) + col).isOdd;
              final piece = squares[cell];
              // on the points a mark is a disc around the point
              Widget mark(Color color) => game.onPoints
                  ? Padding(
                      padding: EdgeInsets.all(tile * 0.04),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : ColoredBox(color: color);
              return Stack(
                fit: StackFit.expand,
                children: [
                  if (!ruled) ...[
                    ColoredBox(color: light ? theme.lightTile : theme.darkTile),
                    if (theme.usesBoardImage)
                      BoardTileImage(
                        theme: theme,
                        tileNo: (row % 8) * 8 + col % 8,
                      ),
                  ],
                  if (cell == checked) mark(overlays.checkHint),
                  if (marked.contains(cell)) mark(overlays.latestMove),
                  Center(
                    child: FenPieceImage(
                      letter: piece,
                      size: pieceSize,
                      game: game,
                      turned: flipped,
                    ),
                  ),
                ],
              );
            }

            final board = SizedBox(
              width: boardWidth,
              height: boardHeight,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: theme.lightTile,
                      border: Border.all(
                        color: theme.lightTile,
                        width: outerBorderWidth,
                      ),
                      borderRadius: BorderRadius.circular(
                        AppConstants.boardOuterRadius,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: AppConstants.boardShadowBlur,
                          color: AppColors.panelShadow,
                        ),
                      ],
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: theme.border,
                        border: Border.all(
                          color: theme.border,
                          width: innerBorderWidth,
                        ),
                        borderRadius: BorderRadius.circular(
                          AppConstants.boardInnerRadius,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(
                          AppConstants.boardInnerRadius,
                        ),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            if (ruled) ...[
                              ColoredBox(color: theme.lightTile),
                              CustomPaint(
                                painter: BoardLinesPainter(
                                  files: files,
                                  ranks: ranks,
                                  style: game.boardStyle,
                                  color: AppColors.black.withAlpha(190),
                                  width: max(1.0, tile * 0.035),
                                ),
                              ),
                            ],
                            Column(
                              children: [
                                for (var row = 0; row < ranks; row++)
                                  Expanded(
                                    child: Row(
                                      children: [
                                        for (var col = 0; col < files; col++)
                                          Expanded(
                                            child: square(row * files + col),
                                          ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                            if (theme.usesBoardImage && !ruled)
                              IgnorePointer(
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    border: Border.all(color: theme.darkTile),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  BoardFrameRelief(
                    size: boardWidth,
                    height: boardHeight,
                    frameWidth: totalFrame,
                  ),
                  if (showNotation)
                    IgnorePointer(
                      child: SizedBox(
                        width: boardWidth,
                        height: boardHeight,
                        child: EditorNotationOverlay(
                          AppColors.black,
                          isRotated: flipped,
                          innerSize: innerWidth,
                          innerHeight: innerHeight,
                          frameSize: totalFrame,
                          files: files,
                          ranks: ranks,
                        ),
                      ),
                    ),
                ],
              ),
            );
            if (!game.hands) return board;

            Widget handOf(bool white) => SizedBox(
              width: boardWidth,
              height: tile * _handRow,
              child: FenHand(
                pieces: [
                  for (final p in position.hand)
                    if ((p.toUpperCase() == p) == white) p,
                ],
                size: tile * _handRow,
                game: game,
                turned: flipped,
              ),
            );
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [handOf(flipped), board, handOf(!flipped)],
            );
          },
        ),
      ),
    );
  }
}

/// One side's pieces in hand: each kind once, with how many when more than
/// one, from the left.
class FenHand extends StatelessWidget {
  const FenHand({
    super.key,
    required this.pieces,
    required this.size,
    required this.game,
    this.turned = false,
  });

  final List<String> pieces;
  final double size;
  final GameInfo game;
  final bool turned;

  @override
  Widget build(BuildContext context) {
    final counts = <String, int>{};
    for (final p in pieces) {
      counts[p] = (counts[p] ?? 0) + 1;
    }
    final pieceSize = max(0.0, size - 6);
    return Row(
      children: [
        for (final MapEntry(key: letter, value: n) in counts.entries)
          SizedBox(
            width: size * (n > 1 ? 1.5 : 1.1),
            height: size,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                FenPieceImage(
                  letter: letter,
                  size: pieceSize,
                  game: game,
                  turned: turned,
                ),
                if (n > 1)
                  Text(
                    '$n',
                    style: TextStyle(
                      fontSize: max(8.0, size * 0.32),
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// The lines of a ruled board, [files] x [ranks] cells: shogi's between the
/// cells, with the four stars of a board in thirds; xiangqi's and janggi's
/// through the cells' centres (the points), with the palaces' diagonals (three
/// points wide in the middle, three deep on each side) and xiangqi's river (the
/// inner files break between the two halves).
class BoardLinesPainter extends CustomPainter {
  const BoardLinesPainter({
    required this.files,
    required this.ranks,
    required this.style,
    required this.color,
    required this.width,
  });

  final int files, ranks;
  final String style;
  final Color color;
  final double width;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = width
      ..strokeCap = StrokeCap.square;
    final w = size.width / files, h = size.height / ranks;
    if (style == 'shogi') {
      for (var i = 0; i <= files; i++) {
        canvas.drawLine(Offset(i * w, 0), Offset(i * w, size.height), paint);
      }
      for (var i = 0; i <= ranks; i++) {
        canvas.drawLine(Offset(0, i * h), Offset(size.width, i * h), paint);
      }
      if (files % 3 == 0 && ranks % 3 == 0 && files >= 6 && ranks >= 6) {
        for (final x in [files ~/ 3, files * 2 ~/ 3]) {
          for (final y in [ranks ~/ 3, ranks * 2 ~/ 3]) {
            canvas.drawCircle(Offset(x * w, y * h), width * 2.2, paint);
          }
        }
      }
      return;
    }
    Offset point(num col, num row) => Offset((col + 0.5) * w, (row + 0.5) * h);
    for (var row = 0; row < ranks; row++) {
      canvas.drawLine(point(0, row), point(files - 1, row), paint);
    }
    final river = style == 'xiangqi' && ranks.isEven && ranks >= 8;
    for (var col = 0; col < files; col++) {
      if (river && col > 0 && col < files - 1) {
        canvas.drawLine(point(col, 0), point(col, ranks ~/ 2 - 1), paint);
        canvas.drawLine(point(col, ranks ~/ 2), point(col, ranks - 1), paint);
      } else {
        canvas.drawLine(point(col, 0), point(col, ranks - 1), paint);
      }
    }
    if (files >= 3 && files.isOdd && ranks >= 6) {
      final mid = files ~/ 2;
      for (final top in [0, ranks - 3]) {
        canvas.drawLine(point(mid - 1, top), point(mid + 1, top + 2), paint);
        canvas.drawLine(point(mid + 1, top), point(mid - 1, top + 2), paint);
      }
    }
  }

  @override
  bool shouldRepaint(BoardLinesPainter old) =>
      old.files != files ||
      old.ranks != ranks ||
      old.style != style ||
      old.color != color ||
      old.width != width;
}

/// Maharajah_ui's EditorNotationOverlay: files along the bottom of the frame,
/// ranks along the left; any board size ([files] x [ranks]).
class EditorNotationOverlay extends StatelessWidget {
  const EditorNotationOverlay(
    this.color, {
    super.key,
    required this.isRotated,
    required this.innerSize,
    required this.frameSize,
    this.innerHeight,
    this.files = 8,
    this.ranks = 8,
  });

  final Color color;
  final bool isRotated;
  final double innerSize;
  final double? innerHeight;
  final double frameSize;
  final int files, ranks;

  @override
  Widget build(BuildContext context) {
    final cellSize = innerSize / files;
    return Stack(
      children: [
        for (int i = 0; i < files; i++)
          Positioned(
            left: frameSize + (i * cellSize),
            bottom: 0,
            height: frameSize,
            width: cellSize,
            child: Center(
              child: Text(
                String.fromCharCode(
                  'a'.codeUnitAt(0) + (isRotated ? files - 1 - i : i),
                ),
                style: TextStyle(
                  color: color,
                  fontSize: AppConstants.notationFontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        for (int i = 0; i < ranks; i++)
          Positioned(
            top: frameSize + (i * cellSize),
            left: 0,
            width: frameSize,
            height: cellSize,
            child: Center(
              child: Text(
                (isRotated ? i + 1 : ranks - i).toString(),
                style: TextStyle(
                  color: color,
                  fontSize: AppConstants.notationFontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Maharajah_ui's EditorPieceImage for a FEN letter of [game] (default:
/// Akhara's); a piece without an image shows its letter in a disc (xiangqi's
/// and janggi's: red letters for the first player). A shogi piece points away
/// from its owner: the second player's turned round, both when [turned] (the
/// board flipped).
class FenPieceImage extends StatelessWidget {
  const FenPieceImage({
    super.key,
    required this.letter,
    required this.size,
    this.game,
    this.turned = false,
  });

  final String? letter;
  final double size;
  final GameInfo? game;
  final bool turned;

  static const _discFace = Color(0xFFF4DFB5);
  static const _red = Color(0xFFB71C1C);

  /// piece_bounds measures in a 45 x 45 square, the Commons pieces' own.
  static const double _imageUnits = 45;

  @override
  Widget build(BuildContext context) {
    final letter = this.letter;
    if (letter == null) {
      return const SizedBox.shrink();
    }
    final game = this.game;
    final shogi = game == null ? null : shogiAsset(letter, game);
    if (shogi != null) {
      final bare = letter.startsWith('+') ? letter.substring(1) : letter;
      final second = bare.toUpperCase() != bare;
      // the Ryoko king fills 84 % of its image's height: grown so it fills
      // [size] nearly, the smaller pieces in proportion
      return Transform.scale(
        scale: 1.1,
        child: RotatedBox(
          quarterTurns: second != turned ? 2 : 0,
          child: SvgPicture.asset(
            shogi,
            width: size,
            height: size,
            fit: BoxFit.contain,
            placeholderBuilder: (context) =>
                SizedBox(width: size, height: size),
          ),
        ),
      );
    }
    final image = pieceImageKey(letter, game);
    final asset = pieceAsset(letter, game);
    final bounds = pieceBounds[image];
    if (asset != null && bounds != null) {
      // Maharajah_ui's pieces fill their square; a Commons image keeps a
      // margin, so it is grown until its drawing fills [size] (piece_bounds).
      final scale = size / bounds.side;
      final full = _imageUnits * scale;
      return SizedBox(
        width: size,
        height: size,
        child: OverflowBox(
          alignment: Alignment.topLeft,
          minWidth: full,
          maxWidth: full,
          minHeight: full,
          maxHeight: full,
          child: Transform.translate(
            offset: Offset(
              size / 2 - bounds.cx * scale,
              size / 2 - bounds.cy * scale,
            ),
            child: SvgPicture.asset(
              asset,
              width: full,
              height: full,
              fit: BoxFit.contain,
              placeholderBuilder: (context) =>
                  SizedBox(width: full, height: full),
            ),
          ),
        ),
      );
    }
    final white = letter.toUpperCase() == letter;
    final text = letter.toUpperCase();
    if (game != null && game.onPoints) {
      return Container(
        width: size * 0.9,
        height: size * 0.9,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _discFace,
          border: Border.all(
            color: white ? _red : AppColors.black,
            width: size * 0.05,
          ),
          boxShadow: const [
            BoxShadow(blurRadius: 2, color: AppColors.panelShadow),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            fontSize: size * 0.48,
            fontWeight: FontWeight.bold,
            color: white ? _red : AppColors.black,
          ),
        ),
      );
    }
    return Container(
      width: size * 0.82,
      height: size * 0.82,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: white ? AppColors.white : AppColors.black,
        border: Border.all(color: AppColors.black, width: size * 0.04),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          fontSize: size * (text.length > 1 ? 0.34 : 0.45),
          fontWeight: FontWeight.bold,
          color: white ? AppColors.black : AppColors.white,
        ),
      ),
    );
  }
}

/// The last move's and the check's colours as Maharajah_ui's Flame board
/// works them out from a board theme (ChessGame._updatePaints and its
/// helpers, logic/chess_game.dart): turned away from the board's own hue so
/// they stand out on every board, then made a little lighter and denser.
class BoardOverlayColors {
  BoardOverlayColors._(BoardTheme theme) {
    final boardHue = _averageBoardHue(theme.lightTile, theme.darkTile);
    checkHint = _buildContrastingCheckHint(theme.checkHint, boardHue);
    final latestMoveBase = _buildContrastingOverlayBase(
      theme.latestMove,
      boardHue,
      preferredHueOffset: 215,
      minHueDistance: 80,
      minSaturation: 0.68,
      targetLightness: 0.58,
    );
    latestMove = _resolvedOverlayColor(
      latestMoveBase,
      opacityBoost: 0.36,
      lighter: true,
    );
  }

  static final Map<String, BoardOverlayColors> _cache = {};

  static BoardOverlayColors of(BoardTheme theme) =>
      _cache[theme.name] ??= BoardOverlayColors._(theme);

  late final Color latestMove;
  late final Color checkHint;

  static Color _resolvedOverlayColor(
    Color accent, {
    double opacityBoost = 0,
    bool lighter = false,
  }) {
    final overlayHsl = HSLColor.fromColor(accent.withAlpha(255));
    final resolvedLightness = lighter
        ? min(0.78, overlayHsl.lightness + 0.1)
        : overlayHsl.lightness;
    // As Maharajah_ui writes it: Color.a is 0..1 now, so the accent's own
    // opacity counts for next to nothing and the boost sets it.
    final alpha = ((accent.a / 255.0) + opacityBoost)
        .clamp(0.0, 0.92)
        .toDouble();
    return overlayHsl
        .withLightness(resolvedLightness)
        .toColor()
        .withAlpha((alpha * 255).round());
  }

  static double _averageBoardHue(Color lightTile, Color darkTile) {
    final lightHsl = HSLColor.fromColor(lightTile);
    final darkHsl = HSLColor.fromColor(darkTile);
    final lightWeight = max(lightHsl.saturation, 0.2);
    final darkWeight = max(darkHsl.saturation, 0.2);
    final totalWeight = lightWeight + darkWeight;
    final x =
        cos(_degToRad(lightHsl.hue)) * lightWeight +
        cos(_degToRad(darkHsl.hue)) * darkWeight;
    final y =
        sin(_degToRad(lightHsl.hue)) * lightWeight +
        sin(_degToRad(darkHsl.hue)) * darkWeight;
    final hue = (_radToDeg(atan2(y, x)) + 360) % 360;
    return totalWeight == 0 ? 0 : hue;
  }

  static Color _buildContrastingOverlayBase(
    Color seed,
    double boardHue, {
    required double preferredHueOffset,
    required double minHueDistance,
    required double minSaturation,
    required double targetLightness,
  }) {
    final seedHsl = HSLColor.fromColor(seed.withAlpha(255));
    var hue = seedHsl.hue;
    if (_hueDistance(hue, boardHue) < minHueDistance) {
      hue = (boardHue + preferredHueOffset) % 360;
    }
    final saturation = max(seedHsl.saturation, minSaturation);
    final lightness = ((seedHsl.lightness + targetLightness) / 2).clamp(
      0.38,
      0.64,
    );
    return seedHsl
        .withHue(hue)
        .withSaturation(saturation)
        .withLightness(lightness)
        .toColor()
        .withAlpha((seed.a * 255).round());
  }

  static Color _buildContrastingCheckHint(Color seed, double boardHue) {
    final seedHsl = HSLColor.fromColor(seed.withAlpha(255));
    var hue = seedHsl.hue;
    if (_hueDistance(hue, boardHue) < 55) {
      // Keep the alert red on warm boards instead of shifting it toward pink.
      hue = 0;
    }
    final saturation = max(seedHsl.saturation, 0.78);
    final lightness = ((seedHsl.lightness + 0.5) / 2).clamp(0.4, 0.62);
    return seedHsl
        .withHue(hue)
        .withSaturation(saturation)
        .withLightness(lightness)
        .toColor()
        .withAlpha((seed.a * 255).round());
  }

  static double _hueDistance(double a, double b) {
    final diff = (a - b).abs() % 360;
    return diff > 180 ? 360 - diff : diff;
  }

  static double _degToRad(double degrees) => degrees * pi / 180;

  static double _radToDeg(double radians) => radians * 180 / pi;
}
