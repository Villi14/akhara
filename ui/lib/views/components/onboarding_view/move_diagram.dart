// Maharajah_ui's MoveDiagram (onboarding Pieces page) for Akhara's 17 pieces:
// the same tabs, board, info panel and legend, a piece's moves worked out from
// its three parts (orthogonal none / W / R, diagonal none / F / B, N or not).

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/model/app_colors.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/onboarding_view/onboarding_board.dart';
import 'package:maharajah_shared_ui/views/components/shared/compact_layout.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../../model/app_model.dart';
import '../board/fen_board.dart';
import 'onboarding_layout.dart';
import 'onboarding_widgets.dart';

/// How a piece moves along one kind of line: not at all, one step, any distance.
enum LineMove { none, step, slide }

/// One of the 17 pieces: its Betza name, FEN letter and parts.
class BasePiece {
  const BasePiece(
    this.betza,
    this.letter, {
    this.orthogonal = LineMove.none,
    this.diagonal = LineMove.none,
    this.knight = false,
    this.royal = false,
  });

  final String betza;
  final String letter;
  final LineMove orthogonal;
  final LineMove diagonal;
  final bool knight;
  final bool royal;
}

/// The 17, the orthodox pieces first, then A C M and the nine (README order).
const basePieces = [
  BasePiece(
    'K',
    'K',
    orthogonal: LineMove.step,
    diagonal: LineMove.step,
    royal: true,
  ),
  BasePiece('Q', 'Q', orthogonal: LineMove.slide, diagonal: LineMove.slide),
  BasePiece('R', 'R', orthogonal: LineMove.slide),
  BasePiece('B', 'B', diagonal: LineMove.slide),
  BasePiece('N', 'N', knight: true),
  BasePiece('BN', 'A', diagonal: LineMove.slide, knight: true),
  BasePiece('RN', 'C', orthogonal: LineMove.slide, knight: true),
  BasePiece(
    'QN',
    'M',
    orthogonal: LineMove.slide,
    diagonal: LineMove.slide,
    knight: true,
  ),
  BasePiece('W', 'W', orthogonal: LineMove.step),
  BasePiece('F', 'F', diagonal: LineMove.step),
  BasePiece('WN', 'X', orthogonal: LineMove.step, knight: true),
  BasePiece('FN', 'Y', diagonal: LineMove.step, knight: true),
  BasePiece(
    'WFN',
    'Z',
    orthogonal: LineMove.step,
    diagonal: LineMove.step,
    knight: true,
  ),
  BasePiece('BW', 'H', orthogonal: LineMove.step, diagonal: LineMove.slide),
  BasePiece('RF', 'G', orthogonal: LineMove.slide, diagonal: LineMove.step),
  BasePiece(
    'BWN',
    'U',
    orthogonal: LineMove.step,
    diagonal: LineMove.slide,
    knight: true,
  ),
  BasePiece(
    'RFN',
    'T',
    orthogonal: LineMove.slide,
    diagonal: LineMove.step,
    knight: true,
  ),
];

const _stepColor = Color(0x9432AA46);
const _leapColor = Color(0x8C3C6EE6);

class MoveDiagram extends StatefulWidget {
  const MoveDiagram({super.key, required this.theme});

  final AppTheme theme;

  @override
  State<MoveDiagram> createState() => _MoveDiagramState();
}

class _MoveDiagramState extends State<MoveDiagram> {
  BasePiece _selected = basePieces[15]; // BWN: all three parts

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isPhone = isPhoneViewport(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final piece in basePieces)
              _TabButton(
                key: ValueKey('onboarding-piece-${piece.betza}'),
                piece: piece,
                selected: piece == _selected,
                onPressed: () => setState(() => _selected = piece),
                hideLabel: isPhone,
              ),
          ],
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = isOnboardingWideLayout(constraints);
            final boardSize = wide
                ? onboardingDiagramBoardSize
                : constraints.maxWidth;

            final board = _buildBoard(boardSize);

            if (wide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  board,
                  const SizedBox(width: onboardingDiagramRowGap),
                  Expanded(child: _buildInfoPanel(l10n)),
                ],
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(child: board),
                const SizedBox(height: 16),
                _buildInfoPanel(l10n),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildBoard(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        border: Border.all(color: onboardingBoardTheme.border, width: 2),
      ),
      // The squares are laid out inside the border, so the piece's square is
      // measured there too, not off the outer size.
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tileSize = constraints.maxWidth / 8;
          return Directionality(
            textDirection: TextDirection.ltr,
            child: Stack(
              children: [
                const Positioned.fill(child: OnboardingBoardGrid()),
                Positioned.fill(
                  child: CustomPaint(
                    painter: _MoveHintsPainter(piece: _selected),
                  ),
                ),
                Positioned(
                  left: _pieceCol * tileSize,
                  top: _pieceRow * tileSize,
                  width: tileSize,
                  height: tileSize,
                  child: Center(
                    child: FenPieceImage(
                      letter: _selected.letter,
                      size: tileSize * AppConstants.editorBoardPieceScale,
                      pieceTheme: context.select(
                        (AppModel model) => model.pieceTheme,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoPanel(AppLocalizations l10n) {
    final piece = _selected;
    final parts = [
      if (piece.orthogonal == LineMove.step) l10n.guidePieceOrthStep,
      if (piece.orthogonal == LineMove.slide) l10n.guidePieceOrthSlide,
      if (piece.diagonal == LineMove.step) l10n.guidePieceDiagStep,
      if (piece.diagonal == LineMove.slide) l10n.guidePieceDiagSlide,
      if (piece.knight) l10n.guidePieceKnight,
      if (piece.royal) l10n.guidePieceRoyal,
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: widget.theme.chipBackground,
        border: Border.all(color: AppColors.promotionTileBorder),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            piece.betza,
            style: TextStyle(
              color: widget.theme.foreground,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            [...parts, l10n.guidePieceLetter(piece.letter)].join('\n'),
            style: TextStyle(
              color: widget.theme.mutedText,
              fontSize: 13,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          _LegendItem(color: _stepColor, label: l10n.guideStepsAndSlides),
          const SizedBox(height: 7),
          _LegendItem(
            color: _leapColor,
            label: l10n.onboardingPieceKnightLeaps,
          ),
        ],
      ),
    );
  }
}

const _pieceRow = 3;
const _pieceCol = 4;

class _TabButton extends StatelessWidget {
  final BasePiece piece;
  final bool selected;
  final VoidCallback onPressed;
  final bool hideLabel;

  const _TabButton({
    super.key,
    required this.piece,
    required this.selected,
    required this.onPressed,
    this.hideLabel = false,
  });

  @override
  Widget build(BuildContext context) {
    final label = OnboardingChoiceFace.labelColor(context, selected: selected);
    final hairline = AppConstants.adaptiveHairlineBorderWidth(context);
    final pieceTheme = context.select((AppModel model) => model.pieceTheme);

    return CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      onPressed: onPressed,
      child: SizedBox(
        height: 48,
        child: OnboardingChoiceFace(
          selected: selected,
          radius: 12,
          // The flat tile's padding and its hairline border.
          padding: EdgeInsets.symmetric(
            horizontal: (hideLabel ? 8 : 12) + hairline,
            vertical: 8 + hairline,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // The piece in its own colours, not a silhouette as Maharajah's
              // tabs draw theirs: the composite pieces read only in colour.
              FenPieceImage(
                letter: piece.letter,
                size: hideLabel ? 26 : 22,
                pieceTheme: pieceTheme,
              ),
              if (!hideLabel) ...[
                const SizedBox(width: 8),
                Text(
                  piece.betza,
                  style: TextStyle(
                    color: label,
                    fontSize: 15,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<AppModel>().theme;
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            label,
            style: TextStyle(color: theme.mutedText, fontSize: 12),
          ),
        ),
      ],
    );
  }
}

/// The squares [piece] reaches from (row, col) on an empty 8 x 8 board:
/// steps and slides, then knight leaps.
({List<(int, int)> lines, List<(int, int)> leaps}) pieceMoves(
  BasePiece piece,
  int row,
  int col,
) {
  final lines = <(int, int)>[];
  void walk(List<(int, int)> dirs, LineMove how) {
    if (how == LineMove.none) return;
    for (final (dr, dc) in dirs) {
      var r = row + dr;
      var c = col + dc;
      while (r >= 0 && r < 8 && c >= 0 && c < 8) {
        lines.add((r, c));
        if (how == LineMove.step) break;
        r += dr;
        c += dc;
      }
    }
  }

  walk(const [(0, 1), (0, -1), (1, 0), (-1, 0)], piece.orthogonal);
  walk(const [(1, 1), (1, -1), (-1, 1), (-1, -1)], piece.diagonal);

  final leaps = <(int, int)>[
    if (piece.knight)
      for (final (dr, dc) in const [
        (2, 1),
        (2, -1),
        (-2, 1),
        (-2, -1),
        (1, 2),
        (1, -2),
        (-1, 2),
        (-1, -2),
      ])
        if (row + dr >= 0 && row + dr < 8 && col + dc >= 0 && col + dc < 8)
          (row + dr, col + dc),
  ];
  return (lines: lines, leaps: leaps);
}

class _MoveHintsPainter extends CustomPainter {
  final BasePiece piece;

  _MoveHintsPainter({required this.piece});

  @override
  void paint(Canvas canvas, Size size) {
    final tileSize = size.width / 8;
    final moves = pieceMoves(piece, _pieceRow, _pieceCol);

    void dots(List<(int, int)> squares, Color color) {
      final paint = Paint()..color = color;
      for (final (row, col) in squares) {
        canvas.drawCircle(
          Offset((col + 0.5) * tileSize, (row + 0.5) * tileSize),
          tileSize * 0.28,
          paint,
        );
      }
    }

    dots(moves.lines, _stepColor);
    dots(moves.leaps, _leapColor);
  }

  @override
  bool shouldRepaint(covariant _MoveHintsPainter oldDelegate) =>
      oldDelegate.piece != piece;
}
