// A read-only board showing a FEN: Maharajah_ui's MistakePuzzleBoard
// (mistake_puzzles_view/mistake_puzzle_board.dart) with its
// EditorNotationOverlay, fed from a FEN instead of a puzzle session, for any
// board up to 12 x 10 and, in games with drops, the pieces in hand. Piece
// images: Wikimedia Commons (assets/pieces/README.md).

import 'dart:math';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/protocol.dart';
import '../../../model/app_colors.dart';
import '../../../model/app_constants.dart';
import '../../../model/board_themes.dart';
import '../shared/board_frame_relief.dart';
import '../shared/board_tile_image.dart';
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
    for (final ch in placement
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

/// The image of a piece of [game] ([letter] as the FEN writes it), or null to
/// draw its letter: Akhara's game by the letters above, a Fairy-Stockfish
/// variant by what its piece is (name, then moves). A promoted piece ("+P")
/// keeps its letter.
String? pieceImageKey(String letter, [GameInfo? game]) {
  if (letter.startsWith('+')) return null;
  final upper = letter.toUpperCase();
  if (game == null || game.variant.isEmpty) return pieceImages[upper];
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
      if (lastMove case final m?)
        ...moveSquares(m, files: files, ranks: ranks),
    };
    final checked = inCheck
        ? kingToMoveSquare(fen, files: files, ranks: ranks)
        : null;
    final overlays = BoardOverlayColors.of(theme);
    final handRows = game.hands ? 2 : 0;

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
            final pieceSize = max(0.0, tile - 10);

            Widget square(int index) {
              final cell = flipped ? count - 1 - index : index;
              final row = cell ~/ files, col = cell % files;
              // a1 is dark on every board: count from the bottom left
              final light = ((ranks - 1 - row) + col).isOdd;
              final piece = squares[cell];
              return Stack(
                fit: StackFit.expand,
                children: [
                  ColoredBox(color: light ? theme.lightTile : theme.darkTile),
                  if (theme.usesBoardImage)
                    BoardTileImage(
                      theme: theme,
                      tileNo: (row % 8) * 8 + col % 8,
                    ),
                  if (cell == checked) ColoredBox(color: overlays.checkHint),
                  if (marked.contains(cell))
                    ColoredBox(color: overlays.latestMove),
                  Center(
                    child: FenPieceImage(
                      letter: piece,
                      size: pieceSize,
                      game: game,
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
                            if (theme.usesBoardImage)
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
              ),
            );
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                handOf(flipped),
                board,
                handOf(!flipped),
              ],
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
  });

  final List<String> pieces;
  final double size;
  final GameInfo game;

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
                FenPieceImage(letter: letter, size: pieceSize, game: game),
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
/// Akhara's); a piece without an image shows its letter in a disc.
class FenPieceImage extends StatelessWidget {
  const FenPieceImage({
    super.key,
    required this.letter,
    required this.size,
    this.game,
  });

  final String? letter;
  final double size;
  final GameInfo? game;

  /// piece_bounds measures in a 45 x 45 square, the Commons pieces' own.
  static const double _imageUnits = 45;

  @override
  Widget build(BuildContext context) {
    final letter = this.letter;
    if (letter == null) {
      return const SizedBox.shrink();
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
