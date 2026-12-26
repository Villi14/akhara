import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_icons.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_style.dart';
import 'package:maharajah_shared_ui/views/components/shared/menu_button.dart';

import '../../../l10n/app_localizations.dart';
import '../../../model/app_model.dart';
import 'main_menu_routes.dart';

/// Maharajah_ui's menu buttons with Akhara's screens: Tournament is the main
/// choice (gold, where Play is), under it Try it while the user has no engine of their own, then Engines, Live games, History and About.
class MainMenuButtons extends StatelessWidget {
  final AppModel appModel;
  final bool includeLiveButton;
  final bool includeAboutButton;
  final bool includeSettingsButton;

  const MainMenuButtons(
    this.appModel, {
    super.key,
    this.includeLiveButton = true,
    this.includeAboutButton = true,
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
          MenuButton(
            l10n.tournament,
            faceColor: GamePalette.gold,
            fontSize: AppConstants.buttonFontSize,
            leading: AppIcons.styledGames(size: 28, iconSize: 18),
            backgroundColor: theme.panelBackground,
            borderColor: theme.panelBorder,
            onPressed: () => MainMenuRoutes.openTournament(context),
          ),
          if (appModel.onlyBuiltIn && !appModel.running) ...[
            const SizedBox(height: AppConstants.sectionGapS),
            MenuButton(
              l10n.tryIt,
              fontSize: AppConstants.buttonFontSize,
              leading: AppIcons.styledEditorStart(size: 28, iconSize: 18),
              backgroundColor: theme.panelBackground,
              borderColor: theme.panelBorder,
              onPressed: () => MainMenuRoutes.tryIt(context),
            ),
          ],
          const SizedBox(height: AppConstants.sectionGapS),
          MenuButton(
            l10n.engines,
            fontSize: AppConstants.buttonFontSize,
            leading: AppIcons.styledNetwork(size: 28, iconSize: 18),
            backgroundColor: theme.panelBackground,
            borderColor: theme.panelBorder,
            onPressed: () => MainMenuRoutes.openEngines(context),
          ),
          if (includeLiveButton) ...[
            const SizedBox(height: AppConstants.sectionGapS),
            MenuButton(
              l10n.liveGames,
              fontSize: AppConstants.buttonFontSize,
              leading: AppIcons.styledWinRate(size: 28, iconSize: 18),
              backgroundColor: theme.panelBackground,
              borderColor: theme.panelBorder,
              onPressed: () => MainMenuRoutes.openLive(context),
            ),
          ],
          if (includeAboutButton) ...[
            const SizedBox(height: AppConstants.sectionGapS),
            MenuButton(
              l10n.history,
              fontSize: AppConstants.buttonFontSize,
              leading: AppIcons.styledSavedGames(size: 28, iconSize: 18),
              backgroundColor: theme.panelBackground,
              borderColor: theme.panelBorder,
              onPressed: () => MainMenuRoutes.openHistory(context),
            ),
            const SizedBox(height: AppConstants.sectionGapS),
            MenuButton(
              l10n.about,
              fontSize: AppConstants.buttonFontSize,
              leading: AppIcons.styledAbout(size: 28, iconSize: 18),
              backgroundColor: theme.panelBackground,
              borderColor: theme.panelBorder,
              onPressed: () => MainMenuRoutes.openAbout(context),
            ),
          ],
          if (includeSettingsButton) ...[
            const SizedBox(height: AppConstants.sectionGapS),
            MenuButton(
              l10n.settings,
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
