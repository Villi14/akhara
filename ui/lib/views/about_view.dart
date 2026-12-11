// About: Maharajah_ui's AboutView, cut to what Akhara has - what it is
// (the docs' overview), its contributors, its own license (GPL-3) and the
// licenses of the packages built into it. No website, store or server.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_icons.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';
import 'package:material_ui/material_ui.dart'
    show LicensePage, Theme, ThemeData;
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../model/app_model.dart';
import 'components/shared/settings_rows.dart';
import 'components/shared/split_screen.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  static const Key licensesButtonKey = ValueKey('about-licenses');
  static const Key contributorsKey = ValueKey('about-contributors');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.select((AppModel model) => model.theme);
    return SplitScreen(
      title: l10n.about,
      left: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsSection(
            title: 'Akhara',
            child: _AboutText(theme: theme, text: l10n.guideOverviewBody),
          ),
          const SizedBox(height: AppConstants.sectionGapL),
          SettingsSection(
            key: contributorsKey,
            title: l10n.contributors,
            child: _Contributors([
              ('Oleksandr Velykotskyi', l10n.contributorAuthor),
              ('H.G. Muller', l10n.contributorNotation),
              ('Fabian Fichter', l10n.contributorFairyStockfish),
              ('Maksim Korzh (Code Monkey King)', l10n.contributorConsultant),
            ]),
          ),
        ],
      ),
      right: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsSection(
            title: l10n.aboutLicenseTitle,
            child: _AboutText(theme: theme, text: l10n.aboutLicenseBody),
          ),
          const SizedBox(height: AppConstants.sectionGapL),
          RoundedButton(
            l10n.thirdPartyLicenses,
            key: licensesButtonKey,
            menuHeight: true,
            fontSize: AppConstants.buttonFontSize,
            leading: AppIcons.styledNotices(size: 28, iconSize: 18),
            backgroundColor: theme.panelBackground,
            borderColor: theme.panelBorder,
            onPressed: () => _openLicenses(context, theme),
          ),
        ],
      ),
    );
  }

  /// Flutter's list of the packages' licenses (LicenseRegistry), in the
  /// app's brightness: the app is a CupertinoApp and gives it no Material
  /// theme of its own.
  static void _openLicenses(BuildContext context, AppTheme theme) {
    Navigator.of(context).push(
      CupertinoPageRoute(
        builder: (context) => Theme(
          data: ThemeData(brightness: theme.brightness),
          child: const LicensePage(
            applicationName: 'Akhara',
            applicationLegalese: 'GNU General Public License v3',
          ),
        ),
      ),
    );
  }
}

class _AboutText extends StatelessWidget {
  const _AboutText({required this.theme, required this.text});

  final AppTheme theme;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: AppConstants.bodyFontSize,
        color: theme.foregroundMuted,
        height: 1.45,
      ),
    );
  }
}

/// Names (as their owners write them, untranslated) and what each gave.
class _Contributors extends StatelessWidget {
  const _Contributors(this.people);

  final List<(String, String)> people;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < people.length; ++i)
          SettingsRowFrame(
            showDivider: i < people.length - 1,
            child: SettingsRowLabel(people[i].$1, subtitle: people[i].$2),
          ),
      ],
    );
  }
}
