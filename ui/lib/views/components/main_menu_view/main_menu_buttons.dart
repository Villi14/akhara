import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../model/app_constants.dart';
import '../../../model/app_model.dart';
import '../shared/app_icons.dart';
import '../shared/game_style.dart';
import '../shared/rounded_button.dart';
import 'main_menu_routes.dart';

/// Maharajah_ui's menu buttons with Akhara's screens: Tournament is the main
/// choice (gold, where Play is), then Engines and Live games.
class MainMenuButtons extends StatelessWidget {
  final AppModel appModel;
  final bool includeLiveButton;
  final bool includeSettingsButton;

  const MainMenuButtons(
    this.appModel, {
    super.key,
    this.includeLiveButton = true,
    this.includeSettingsButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = appModel.theme;
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RoundedButton(
            l10n.tournament,
            faceColor: GamePalette.gold,
            menuHeight: true,
            fontSize: AppConstants.buttonFontSize,
            leading: AppIcons.styledGames(size: 28, iconSize: 18),
            backgroundColor: theme.panelBackground,
            borderColor: theme.panelBorder,
            onPressed: () => MainMenuRoutes.openTournament(context),
          ),
          const SizedBox(height: AppConstants.sectionGapS),
          RoundedButton(
            l10n.engines,
            menuHeight: true,
            fontSize: AppConstants.buttonFontSize,
            leading: AppIcons.styledNetwork(size: 28, iconSize: 18),
            backgroundColor: theme.panelBackground,
            borderColor: theme.panelBorder,
            onPressed: () => MainMenuRoutes.openEngines(context),
          ),
          if (includeLiveButton) ...[
            const SizedBox(height: AppConstants.sectionGapS),
            RoundedButton(
              l10n.liveGames,
              menuHeight: true,
              fontSize: AppConstants.buttonFontSize,
              leading: AppIcons.styledWinRate(size: 28, iconSize: 18),
              backgroundColor: theme.panelBackground,
              borderColor: theme.panelBorder,
              onPressed: () => MainMenuRoutes.openLive(context),
            ),
          ],
          if (includeSettingsButton) ...[
            const SizedBox(height: AppConstants.sectionGapS),
            RoundedButton(
              l10n.settings,
              menuHeight: true,
              fontSize: AppConstants.buttonFontSize,
              leading: AppIcons.styledSettings(size: 28, iconSize: 18),
              backgroundColor: theme.panelBackground,
              borderColor: theme.panelBorder,
              onPressed: () => MainMenuRoutes.openSettings(context),
            ),
          ],
        ],
      ),
    );
  }
}
