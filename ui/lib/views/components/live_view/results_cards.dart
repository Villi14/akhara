// The standings and the SPRT of a tournament in TournamentView's panels, for the live page
// and the history; and what fits an engine's name into its room.

import 'dart:math';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_segmented_control.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_style.dart';
import 'package:maharajah_shared_ui/views/components/shared/panel_shadow.dart';
import 'package:provider/provider.dart';

import '../../../core/protocol.dart';
import '../../../l10n/app_localizations.dart';
import '../../../model/app_model.dart';

/// [style], made smaller when [text] at that size takes more than [count]
/// lines of [width] (down to 60%; past that the text is cut).
TextStyle fitLines(
  BuildContext context,
  String text,
  TextStyle style,
  int count,
  double width,
) {
  final full = DefaultTextStyle.of(context).style.merge(style);
  final size = full.fontSize;
  if (size == null || !width.isFinite) return style;
  bool fits(double fontSize) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: full.copyWith(fontSize: fontSize),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: count,
    )..layout(maxWidth: width);
    final over = painter.didExceedMaxLines;
    painter.dispose();
    return !over;
  }

  for (var scale = 1.0; scale > 0.6; scale -= 0.05) {
    if (fits(size * scale)) return style.copyWith(fontSize: size * scale);
  }
  return style.copyWith(fontSize: size * 0.6);
}

/// An engine's name: a long one goes on a second line, and only one that
/// [maxLines] cannot hold gets smaller.
class EngineNameText extends StatelessWidget {
  const EngineNameText(
    this.name, {
    super.key,
    required this.style,
    this.textAlign,
    this.maxLines = 2,
  });

  final String name;
  final TextStyle style;
  final TextAlign? textAlign;

  final int maxLines;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Text(
      name,
      style: fitLines(context, name, style, maxLines, constraints.maxWidth),
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
    ),
  );
}

/// TournamentView's darkened panel surface.
Color tournamentSurface(AppTheme theme, Color base) =>
    Color.alphaBlend(theme.surfaceShade, base);

/// The standings in TournamentResultsCompactCard's panel: one line per
/// engine, best first. The Elo and its margin have a second table under the
/// first: beside the points they left the names too little room.
class StandingsCard extends StatelessWidget {
  const StandingsCard({
    super.key,
    required this.ranked,
    required this.titleSize,
    required this.bodySize,
  });

  /// Best first ([Standing.ranked]).
  final List<Standing> ranked;
  final double titleSize;
  final double bodySize;

  static String _points(double p) =>
      p == p.roundToDouble() ? '${p.toInt()}' : p.toStringAsFixed(1);

  static String _elo(Standing s) {
    final e = s.elo?.round();
    return e == null ? '–' : '${e >= 0 ? '+' : ''}$e';
  }

  static String _margin(Standing s) =>
      s.elo == null || s.margin == null ? '–' : '±${s.margin!.round()}';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.select((AppModel model) => model.theme);
    TextStyle style({bool strong = false, bool header = false}) => TextStyle(
      color: strong ? theme.foreground : theme.mutedText,
      fontSize: header ? 11 : bodySize - 1,
      fontWeight: strong || header ? FontWeight.w700 : FontWeight.w600,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    TableRow row(List<String> cells, {bool header = false}) => TableRow(
      children: [
        for (final (i, c) in cells.indexed)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
            child: i == 1
                ? EngineNameText(
                    c,
                    style: style(strong: !header, header: header),
                  )
                : FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerEnd,
                    child: Text(
                      c,
                      maxLines: 1,
                      textAlign: TextAlign.end,
                      style: style(header: header),
                    ),
                  ),
          ),
      ],
    );

    Widget table(List<String> titles, List<String> Function(Standing) cells) =>
        Table(
          // the numbers beside the middle of a name on two lines
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          columnWidths: const {
            0: IntrinsicColumnWidth(),
            1: FlexColumnWidth(),
            2: IntrinsicColumnWidth(),
            3: IntrinsicColumnWidth(),
          },
          children: [
            row(['#', l10n.engine, ...titles], header: true),
            for (final (i, s) in ranked.indexed)
              row(['${i + 1}', s.name, ...cells(s)]),
          ],
        );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: tournamentSurface(theme, theme.panelBackground),
        borderRadius: BorderRadius.circular(AppConstants.editorPanelRadius),
        border: Border.all(
          color: theme.panelEdge,
          width: AppConstants.adaptivePanelBorderWidth(context),
        ),
        boxShadow: panelShadows,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.standings,
            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w700,
              color: theme.foreground,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          table([
            l10n.pointsShort,
            l10n.winDrawLossShort,
          ], (s) => [_points(s.points), '${s.wins}-${s.draws}-${s.losses}']),
          const SizedBox(height: AppConstants.sectionGapS),
          table(const ['Elo', '±'], (s) => [_elo(s), _margin(s)]),
        ],
      ),
    );
  }
}

/// SPRT: the log-likelihood ratio between its bounds, as a bar in the
/// segmented control's well.
class SprtCard extends StatelessWidget {
  const SprtCard({
    super.key,
    required this.sprt,
    required this.titleSize,
    required this.bodySize,
  });

  final SprtUpdated sprt;
  final double titleSize;
  final double bodySize;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.select((AppModel model) => model.theme);
    final fraction = ((sprt.llr - sprt.lower) / (sprt.upper - sprt.lower))
        .clamp(0.0, 1.0);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: tournamentSurface(theme, theme.panelBackground),
        borderRadius: BorderRadius.circular(AppConstants.editorPanelRadius),
        border: Border.all(
          color: theme.panelEdge,
          width: AppConstants.adaptivePanelBorderWidth(context),
        ),
        boxShadow: panelShadows,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'SPRT',
            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w700,
              color: theme.foreground,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 16,
            padding: const EdgeInsets.all(3),
            decoration: gameWellDecoration(context, radius: 8),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: max(fraction, 0.02),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: GamePalette.gold,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'LLR ${sprt.llr.toStringAsFixed(2)}  '
            '[${sprt.lower.toStringAsFixed(2)}, ${sprt.upper.toStringAsFixed(2)}]'
            '${sprt.decision != null ? ' · ${l10n.sprtAccepted(sprt.decision!)}' : ''}',
            style: TextStyle(
              color: theme.mutedText,
              fontSize: bodySize - 1,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
