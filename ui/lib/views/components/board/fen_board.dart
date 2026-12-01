// A read-only board showing a FEN (Akhara's letters): Maharajah_ui's
// MistakePuzzleBoard (mistake_puzzles_view/mistake_puzzle_board.dart) with its
// EditorNotationOverlay, fed from a FEN instead of a puzzle session. Piece
// images: Wikimedia Commons (assets/pieces/README.md).

import 'dart:math';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../model/app_colors.dart';
import '../../../model/app_constants.dart';
import '../../../model/board_themes.dart';
import '../shared/board_frame_relief.dart';
import '../shared/board_tile_image.dart';
import 'piece_bounds.dart';

/// The 64 squares a8..h1 (row by row from the top), each a FEN letter or null.
List<String?> parseFenBoard(String fen) {
  final squares = List<String?>.filled(64, null);
  final placement = fen.split(' ').first;
  var index = 0;
  for (final ch in placement.split('')) {
    if (ch == '/') continue;
    final empty = int.tryParse(ch);
    if (empty != null) {
      index += empty;
    } else if (index < 64) {
      squares[index++] = ch;
    }
  }
  return squares;
}

/// Square index (0 = a8) of "e2", or null.
int? squareIndex(String name) {
  if (name.length < 2) return null;
  final file = name.codeUnitAt(0) - 'a'.codeUnitAt(0);
  final rank = name.codeUnitAt(1) - '1'.codeUnitAt(0);
  if (file < 0 || file > 7 || rank < 0 || rank > 7) return null;
  return (7 - rank) * 8 + file;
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

/// Asset of a FEN letter's image, or null for an unknown letter.
String? pieceAsset(String letter) {
  final image = pieceImages[letter.toUpperCase()];
  if (image == null) return null;
  return 'assets/pieces/${image}_${letter.toUpperCase() == letter ? 'white' : 'black'}.svg';
}

/// The square of the king of the side to move in [fen], or null.
int? kingToMoveSquare(String fen) {
  final king = fen.split(' ').elementAtOrNull(1) == 'b' ? 'k' : 'K';
  final index = parseFenBoard(fen).indexOf(king);
  return index < 0 ? null : index;
}

/// The position [fen] the way Maharajah_ui's ChessBoardWidget and its Flame
/// board (logic/chess_game.dart) draw a game: the last move [lastMove]
/// ("e2e4") and, when [inCheck], the king of the side to move marked in the
/// colours that board works out from the theme; each piece in its square less
/// ten pixels. White at the bottom unless [flipped].
class FenBoard extends StatelessWidget {
  const FenBoard({
    super.key,
    required this.fen,
    required this.theme,
    this.lastMove,
    this.inCheck = false,
    this.flipped = false,
    this.showNotation = true,
    this.maxWidth = double.infinity,
  });

  final String fen;
  final BoardTheme theme;
  final String? lastMove;
  final bool inCheck;
  final bool flipped;
  final bool showNotation;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final squares = parseFenBoard(fen);
    final marked = <int>{
      if (lastMove case final m? when m.length >= 4) ...[
        ?squareIndex(m.substring(0, 2)),
        ?squareIndex(m.substring(2, 4)),
      ],
    };
    final checked = inCheck ? kingToMoveSquare(fen) : null;
    final overlays = BoardOverlayColors.of(theme);

    // A chess board is never mirrored, whatever the locale.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: AspectRatio(
            aspectRatio: 1,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final boardWidth = min(
                  constraints.maxWidth,
                  constraints.maxHeight,
                );
                final outerBorderWidth =
                    boardWidth / AppConstants.boardOuterBorderDivisor;
                const innerBorderWidth = AppConstants.boardInnerBorderWidth;
                final totalFrame = outerBorderWidth + innerBorderWidth;
                final innerSize = boardWidth - (totalFrame * 2);
                // Maharajah_ui's ChessGame._drawPieces: tileSize - 10.
                final pieceSize = max(0.0, innerSize / 8 - 10);

                Widget square(int index) {
                  final tile = flipped ? 63 - index : index;
                  final light = ((tile ~/ 8) + (tile % 8)).isEven;
                  final piece = squares[tile];
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      ColoredBox(
                        color: light ? theme.lightTile : theme.darkTile,
                      ),
                      if (theme.usesBoardImage)
                        BoardTileImage(theme: theme, tileNo: tile),
                      if (tile == checked)
                        ColoredBox(color: overlays.checkHint),
                      if (marked.contains(tile))
                        ColoredBox(color: overlays.latestMove),
                      Center(
                        child: FenPieceImage(letter: piece, size: pieceSize),
                      ),
                    ],
                  );
                }

                return SizedBox(
                  width: boardWidth,
                  height: boardWidth,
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
                                    for (var row = 0; row < 8; row++)
                                      Expanded(
                                        child: Row(
                                          children: [
                                            for (var col = 0; col < 8; col++)
                                              Expanded(
                                                child: square(row * 8 + col),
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
                                        border: Border.all(
                                          color: theme.darkTile,
                                        ),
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
                        frameWidth: totalFrame,
                      ),
                      if (showNotation)
                        IgnorePointer(
                          child: SizedBox(
                            width: boardWidth,
                            height: boardWidth,
                            child: EditorNotationOverlay(
                              AppColors.black,
                              isRotated: flipped,
                              innerSize: innerSize,
                              frameSize: totalFrame,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Maharajah_ui's EditorNotationOverlay: files along the bottom of the frame,
/// ranks along the left.
class EditorNotationOverlay extends StatelessWidget {
  const EditorNotationOverlay(
    this.color, {
    super.key,
    required this.isRotated,
    required this.innerSize,
    required this.frameSize,
  });

  final Color color;
  final bool isRotated;
  final double innerSize;
  final double frameSize;

  @override
  Widget build(BuildContext context) {
    final cellSize = innerSize / 8;
    return Stack(
      children: [
        for (int i = 0; i < 8; i++)
          Positioned(
            left: frameSize + (i * cellSize),
            bottom: 0,
            height: frameSize,
            width: cellSize,
            child: Center(
              child: Text(
                String.fromCharCode(
                  (isRotated ? 'h' : 'a').codeUnitAt(0) + (isRotated ? -i : i),
                ),
                style: TextStyle(
                  color: color,
                  fontSize: AppConstants.notationFontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        for (int i = 0; i < 8; i++)
          Positioned(
            top: frameSize + (i * cellSize),
            left: 0,
            width: frameSize,
            height: cellSize,
            child: Center(
              child: Text(
                (isRotated ? i + 1 : 8 - i).toString(),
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

/// Maharajah_ui's EditorPieceImage for a FEN letter; an unknown letter shows
/// in a disc.
class FenPieceImage extends StatelessWidget {
  const FenPieceImage({super.key, required this.letter, required this.size});

  final String? letter;
  final double size;

  /// piece_bounds measures in a 45 x 45 square, the Commons pieces' own.
  static const double _imageUnits = 45;

  @override
  Widget build(BuildContext context) {
    final letter = this.letter;
    if (letter == null) {
      return const SizedBox.shrink();
    }
    final asset = pieceAsset(letter);
    final bounds = pieceBounds[pieceImages[letter.toUpperCase()]];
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
        letter.toUpperCase(),
        style: TextStyle(
          fontSize: size * 0.45,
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
