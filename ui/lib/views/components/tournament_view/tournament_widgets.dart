// Maharajah_ui's tournament_view/tournament_widgets.dart: the results card and
// the segmented control (its playback bar and Restart/Exit row are left out).

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_segmented_control.dart';
import 'package:maharajah_shared_ui/views/components/shared/menu_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/panel_shadow.dart';
import 'package:provider/provider.dart';

import '../../../model/app_model.dart';

class TournamentResultsCompactCard extends StatelessWidget {
  final String title;
  final List<String> stats;
  final double titleSize;
  final double bodySize;

  const TournamentResultsCompactCard({
    super.key,
    required this.title,
    required this.stats,
    required this.titleSize,
    required this.bodySize,
  });

  Color _tournamentSurface(AppTheme theme, Color base) {
    return Color.alphaBlend(theme.surfaceShade, base);
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.select((AppModel model) => model.theme);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _tournamentSurface(theme, theme.panelBackground),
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
            title,
            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w700,
              color: theme.foreground,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: stats
                .map(
                  (line) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _tournamentSurface(
                        theme,
                        theme.accent.withValues(alpha: 0.28),
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      line,
                      style: TextStyle(
                        color: theme.mutedText,
                        fontSize: bodySize,
                        fontWeight: FontWeight.w600,
                        height: 1.0,
                      ),
                    ),
                  ),
                )
                .toList(growable: false),
          ),
        ],
      ),
    );
  }
}

class TournamentSegmentedControl<T extends Object> extends StatelessWidget {
  final T? groupValue;
  final List<T> options;
  final String Function(T value) labelBuilder;
  final ValueChanged<T> onValueChanged;
  final double fontSize;

  const TournamentSegmentedControl({
    super.key,
    required this.groupValue,
    required this.options,
    required this.labelBuilder,
    required this.onValueChanged,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(4),
      decoration: gameWellDecoration(context, radius: 8),
      child: GameSegmentedControl<T>(
        groupValue: groupValue,
        children: {
          for (final option in options)
            option: Padding(
              padding: EdgeInsets.symmetric(
                vertical: 10 + 14 * (desktopButtonScale(context) - 1),
                horizontal: 8,
              ),
              child: Text(
                labelBuilder(option),
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        },
        onValueChanged: (value) {
          if (value == null) return;
          onValueChanged(value);
        },
      ),
    );
  }
}
