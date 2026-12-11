import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_icons.dart';
import 'package:maharajah_shared_ui/views/components/shared/background_glows.dart';
import 'package:maharajah_shared_ui/views/components/shared/bottom_padding.dart';
import 'package:maharajah_shared_ui/views/components/shared/compact_layout.dart';
import 'package:maharajah_shared_ui/views/components/shared/desktop_top_actions.dart';
import 'package:maharajah_shared_ui/views/components/shared/panel_shadow.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/screen_header.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../../model/app_model.dart';
import 'main_menu_buttons.dart';
import 'main_menu_routes.dart';

class MainMenuLayout extends StatelessWidget {
  const MainMenuLayout({
    super.key,
    required this.theme,
    required this.desktopLayout,
    required this.topPadding,
    required this.aboutDesktopOffset,
  });

  final AppTheme theme;
  final bool desktopLayout;
  final double topPadding;
  final double aboutDesktopOffset;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // The gilt border on every size (owner, 2026-10-27).
        Positioned.fill(child: BackgroundGlows(theme: theme, ornaments: true)),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              desktopLayout
                  ? AppConstants.pagePadding
                  : AppConstants.pageHorizontalPadding,
              desktopLayout
                  ? AppConstants.screenTopPaddingDesktop
                  : AppConstants.screenTopPaddingMobile,
              desktopLayout
                  ? AppConstants.pagePadding
                  : AppConstants.pageHorizontalPadding,
              AppConstants.pagePadding,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compactMenu =
                    constraints.maxWidth <
                    AppConstants.androidTabletLandscapeMinWidth;
                final useDesktopLayout = desktopLayout && !compactMenu;
                final compactDesktop =
                    useDesktopLayout && constraints.maxHeight < 360;
                final compactMobile =
                    !useDesktopLayout && isCompactViewport(context);
                var effectiveTopPadding = topPadding;
                var effectiveLogoHeight = 128.0;
                var effectiveHeaderGap = AppConstants.sectionGapXXL;
                if (compactDesktop) {
                  effectiveTopPadding = AppConstants.sectionGapS;
                  effectiveLogoHeight = 84.0;
                  effectiveHeaderGap = AppConstants.sectionGapM;
                } else if (compactMobile) {
                  effectiveTopPadding = AppConstants.sectionGapL;
                  effectiveLogoHeight = 104.0;
                  effectiveHeaderGap = AppConstants.sectionGapM;
                }
                final menuContent = ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppConstants.editorDesktopMaxWidth,
                  ),
                  child: Column(
                    // On desktop this column must fill the available height:
                    // otherwise the surrounding Center moves the header with
                    // the menu content whenever the window is resized.
                    mainAxisSize: useDesktopLayout
                        ? MainAxisSize.max
                        : MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      MainMenuHeader(
                        theme: theme,
                        desktopLayout: useDesktopLayout,
                        topPadding: effectiveTopPadding,
                        logoHeight: effectiveLogoHeight,
                      ),
                      SizedBox(height: effectiveHeaderGap),
                      MainMenuContent(
                        theme: theme,
                        desktopLayout: useDesktopLayout,
                        aboutDesktopOffset: aboutDesktopOffset,
                      ),
                    ],
                  ),
                );

                if (useDesktopLayout) {
                  return Center(child: menuContent);
                }

                return ShadowRoom(
                  child: SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    clipBehavior: Clip.none,
                    child: SizedBox(
                      width: constraints.maxWidth,
                      child: menuContent,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class MainMenuHeader extends StatelessWidget {
  const MainMenuHeader({
    super.key,
    required this.theme,
    required this.desktopLayout,
    required this.topPadding,
    required this.logoHeight,
  });

  final AppTheme theme;
  final bool desktopLayout;
  final double topPadding;
  final double logoHeight;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ScreenHeader(
          title: '',
          desktop: desktopLayout,
          showBackButton: false,
          trailing: desktopLayout ? null : DesktopTopActions(theme: theme),
        ),
        SizedBox(height: topPadding),
        IgnorePointer(
          child: Image.asset(
            'assets/images/logo.png',
            height: logoHeight,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}

class MainMenuContent extends StatelessWidget {
  const MainMenuContent({
    super.key,
    required this.theme,
    required this.desktopLayout,
    required this.aboutDesktopOffset,
  });

  final AppTheme theme;
  final bool desktopLayout;
  final double aboutDesktopOffset;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const MainMenuStatsRow(),
                  if (desktopLayout) ...[
                    SizedBox(height: aboutDesktopOffset),
                    Consumer<AppModel>(
                      builder: (context, appModel, child) =>
                          MainMenuLiveButton(appModel: appModel),
                    ),
                    const SizedBox(height: AppConstants.sectionGapS),
                    Consumer<AppModel>(
                      builder: (context, appModel, child) =>
                          MainMenuAboutButton(appModel: appModel),
                    ),
                  ],
                  if (!desktopLayout) ...[
                    const SizedBox(
                      height: AppConstants.mainMenuMobileSectionGap,
                    ),
                  ],
                ],
              ),
            ),
            if (desktopLayout) ...[
              const SizedBox(width: AppConstants.sectionGapXL),
              Expanded(
                child: Consumer<AppModel>(
                  builder: (context, appModel, child) => MainMenuButtons(
                    appModel,
                    includeSettingsButton: false,
                    includeLiveButton: false,
                    includeAboutButton: false,
                  ),
                ),
              ),
            ],
          ],
        ),
        if (!desktopLayout)
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Consumer<AppModel>(
                builder: (context, appModel, child) =>
                    MainMenuButtons(appModel, includeSettingsButton: false),
              ),
              const BottomPadding(),
            ],
          ),
      ],
    );
  }
}

/// Live games, under the stats on the wide layout.
class MainMenuLiveButton extends StatelessWidget {
  const MainMenuLiveButton({super.key, required this.appModel});

  final AppModel appModel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = appModel.theme;
    return RoundedButton(
      l10n.liveGames,
      height: 44,
      fontSize: AppConstants.buttonFontSize,
      leading: AppIcons.styledWinRate(size: 28, iconSize: 18),
      backgroundColor: theme.panelBackground,
      borderColor: theme.panelBorder,
      onPressed: () => MainMenuRoutes.openLive(context),
    );
  }
}

/// About, under Live games on the wide layout, as in Maharajah_ui's left
/// column.
class MainMenuAboutButton extends StatelessWidget {
  const MainMenuAboutButton({super.key, required this.appModel});

  final AppModel appModel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = appModel.theme;
    return RoundedButton(
      l10n.about,
      height: 44,
      fontSize: AppConstants.buttonFontSize,
      leading: AppIcons.styledAbout(size: 28, iconSize: 18),
      backgroundColor: theme.panelBackground,
      borderColor: theme.panelBorder,
      onPressed: () => MainMenuRoutes.openAbout(context),
    );
  }
}

/// Engines set up and games played in the current (or last) tournament, in
/// Maharajah_ui's stat cards.
class MainMenuStatsRow extends StatelessWidget {
  const MainMenuStatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.select((AppModel model) => model.theme);
    final engines = context.select(
      (AppModel model) => model.settings.engines.length,
    );
    final live = context.select((AppModel model) => model.live);
    Widget games(int count) => MainMenuStatCard(
      theme: theme,
      value: '$count',
      label: l10n.mainMenuGames,
      icon: AppIcons.styledWinRate(),
    );
    return Row(
      children: [
        Expanded(
          child: MainMenuStatCard(
            theme: theme,
            value: '$engines',
            label: l10n.engines,
            icon: AppIcons.styledGames(),
          ),
        ),
        const SizedBox(width: AppConstants.sectionGapS),
        Expanded(
          child: live == null
              ? games(0)
              : ListenableBuilder(
                  listenable: live,
                  builder: (context, _) => games(live.finished.length),
                ),
        ),
      ],
    );
  }
}

/// The least room between a stat card's label and its number.
const double mainMenuStatLabelGap = 8;

/// A stat card's label, which wraps only between words: a word wider than
/// the room shrinks the label until it fits instead. On a 360 dp phone the
/// win-rate label read "Rasio kemenanga / n" (id) and "Gewinnquot / e" (de)
/// (emulator sweep, 2026-11-20).
class MainMenuStatLabel extends StatelessWidget {
  const MainMenuStatLabel(this.label, {super.key, required this.style});

  final String label;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final full = DefaultTextStyle.of(context).style.merge(style);
        final textScaler = MediaQuery.textScalerOf(context);
        final textDirection = Directionality.of(context);
        var widest = 0.0;
        for (final word in label.split(RegExp(r'\s+'))) {
          final painter = TextPainter(
            text: TextSpan(text: word, style: full),
            textDirection: textDirection,
            textScaler: textScaler,
          )..layout();
          widest = math.max(widest, painter.width);
          painter.dispose();
        }
        var fitted = style;
        if (widest > constraints.maxWidth && full.fontSize != null) {
          // A hair under the exact ratio: glyph advances round.
          final ratio = constraints.maxWidth / widest * 0.98;
          fitted = style.copyWith(
            fontSize: full.fontSize! * ratio,
            letterSpacing: (full.letterSpacing ?? 0) * ratio,
          );
        }
        return Text(label, style: fitted);
      },
    );
  }
}

class MainMenuStatCard extends StatelessWidget {
  const MainMenuStatCard({
    super.key,
    required this.theme,
    required this.value,
    required this.label,
    required this.icon,
  });

  final AppTheme theme;
  final String value;
  final String label;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: theme.panelBackground,
        border: Border.all(
          color: theme.panelEdge,
          width: AppConstants.adaptivePanelBorderWidth(context),
        ),
        borderRadius: BorderRadius.circular(AppConstants.buttonRadius),
        boxShadow: panelShadows,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final showIcon = constraints.maxWidth >= 150;
          return Row(
            children: [
              if (showIcon) ...[icon, const SizedBox(width: 9)],
              Expanded(
                child: MainMenuStatLabel(
                  label,
                  style: TextStyle(
                    color: theme.mutedText,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.25,
                  ),
                ),
              ),
              // A label that fills its line ("Процент побед") ran straight
              // into the number: "Процент побед20%" (emulator, 2026-11-14).
              const SizedBox(width: mainMenuStatLabelGap),
              Text(
                value,
                style: TextStyle(
                  color: theme.foreground,
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
