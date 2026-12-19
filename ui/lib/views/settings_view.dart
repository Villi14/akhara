import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:file_selector/file_selector.dart';
import 'package:maharajah_shared_ui/logic/platform_support.dart';
import 'package:maharajah_shared_ui/model/app_colors.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/settings_view/app_theme_picker.dart';
import 'package:maharajah_shared_ui/views/components/settings_view/board_theme_picker.dart';
import 'package:maharajah_shared_ui/views/components/settings_view/language_picker.dart';
import 'package:maharajah_shared_ui/views/components/settings_view/piece_theme_picker.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_theme_of.dart';
import 'package:maharajah_shared_ui/views/components/shared/background_glows.dart';
import 'package:maharajah_shared_ui/views/components/shared/bottom_padding.dart';
import 'package:maharajah_shared_ui/views/components/shared/compact_layout.dart';
import 'package:maharajah_shared_ui/views/components/shared/custom_alert_dialog.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_segmented_control.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_style.dart';
import 'package:maharajah_shared_ui/views/components/shared/menu_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/panel_shadow.dart';
import 'package:maharajah_shared_ui/views/components/shared/screen_header.dart';
import 'package:maharajah_shared_ui/views/components/shared/wide_split_layout.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../model/app_model.dart';
import 'components/shared/settings_rows.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Selector<AppModel, AppTheme>(
      selector: (_, m) => m.theme,
      builder: (context, theme, child) => Stack(
        children: [
          Positioned.fill(child: BackgroundGlows(theme: theme)),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, viewportConstraints) {
                final desktop = useWideLayout(context);
                final content = ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: desktop
                        ? AppConstants.editorDesktopMaxWidth
                        : double.infinity,
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: desktop
                          ? AppConstants.pagePadding
                          : AppConstants.pageHorizontalPadding,
                      right: desktop
                          ? AppConstants.pagePadding
                          : AppConstants.pageHorizontalPadding,
                      top: desktop
                          ? AppConstants.screenTopPaddingDesktop
                          : AppConstants.screenTopPaddingMobile,
                      bottom: AppConstants.sectionGapM,
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final desktop = useWideLayout(context);
                        if (!desktop) {
                          return _MobileSettingsLayout(
                            l10n: l10n,
                            onBack: () => Navigator.pop(context),
                            onReset: (appModel) =>
                                _confirmResetSettings(context, appModel),
                          );
                        }

                        return _DesktopSettingsLayout(
                          onBack: () => Navigator.pop(context),
                          onReset: (appModel) =>
                              _confirmResetSettings(context, appModel),
                        );
                      },
                    ),
                  ),
                );

                if (desktop) {
                  return Center(child: content);
                }

                return Align(alignment: Alignment.topCenter, child: content);
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmResetSettings(
    BuildContext context,
    AppModel appModel,
  ) async {
    final confirmed = await _showResetSettingsDialog(context);
    if (confirmed) {
      await appModel.resetSettingsToDefaults();
    }
  }

  Future<bool> _showResetSettingsDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showCustomAlertDialog<bool>(
      context: context,
      title: l10n.resetSettingsTitle,
      message: l10n.resetSettingsMessage,
      actions: [
        CustomAlertDialogAction<bool>(
          label: l10n.reset,
          value: true,
          textColor: AppColors.destructiveActionMuted,
        ),
        CustomAlertDialogAction<bool>(label: l10n.cancel, value: false),
      ],
    );

    return confirmed ?? false;
  }
}

class _SectionHeader extends StatelessWidget {
  final String text;

  const _SectionHeader(this.text);

  @override
  Widget build(BuildContext context) {
    final theme = context.select((AppModel model) => model.theme);
    return Padding(
      padding: const EdgeInsets.only(left: 2),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          letterSpacing: 1.1,
          fontWeight: FontWeight.w600,
          color: theme.mutedText,
        ),
      ),
    );
  }
}

class _DesktopSettingsLayout extends StatelessWidget {
  final VoidCallback onBack;
  final Future<void> Function(AppModel appModel) onReset;

  const _DesktopSettingsLayout({required this.onBack, required this.onReset});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        ScreenHeader(
          title: l10n.settings,
          onBack: onBack,
          desktop: true,
          showDocs: false,
          showSettings: false,
          trailing: _ResetAllSettingsButton(onReset: onReset),
        ),
        const SizedBox(height: AppConstants.screenHeaderContentGap),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: AppConstants.sectionGapS),
            child: WideSplitLayout(
              left: ShadowRoom(
                child: SingleChildScrollView(
                  clipBehavior: Clip.none,
                  physics: const ClampingScrollPhysics(),
                  child: _SettingsSection(
                    title: l10n.quickSelect,
                    child: const _QuickSelectBlock(),
                  ),
                ),
              ),
              right: ShadowRoom(
                child: SingleChildScrollView(
                  clipBehavior: Clip.none,
                  physics: const ClampingScrollPhysics(),
                  child: _SettingsSection(
                    title: l10n.options,
                    child: const _OptionsBlock(),
                  ),
                ),
              ),
            ),
          ),
        ),
        const BottomPadding(),
      ],
    );
  }
}

class _MobileSettingsLayout extends StatelessWidget {
  final AppLocalizations l10n;
  final VoidCallback onBack;
  final Future<void> Function(AppModel appModel) onReset;

  const _MobileSettingsLayout({
    required this.l10n,
    required this.onBack,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    final phone = isPhoneViewport(context);
    return Column(
      children: [
        KeyedSubtree(
          key: const ValueKey('settings-mobile-topbar'),
          child: ScreenHeader(
            title: l10n.settings,
            onBack: onBack,
            desktop: false,
            trailing: _ResetAllSettingsButton(
              onReset: onReset,
              label: phone ? l10n.reset : null,
            ),
            balanceMobileSlots: !phone,
            mobileRightPadding: phone ? 58 : 132,
            mobileBackOffsetX: 0,
          ),
        ),
        const SizedBox(height: AppConstants.gameBoardSectionGap),
        Expanded(
          child: ShadowRoom(
            child: SingleChildScrollView(
              clipBehavior: Clip.none,
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  KeyedSubtree(
                    key: const ValueKey('settings-mobile-left'),
                    child: _SettingsSection(
                      title: l10n.quickSelect,
                      child: const _QuickSelectBlock(),
                    ),
                  ),
                  const SizedBox(
                    key: ValueKey('settings-mobile-divider'),
                    height: AppConstants.settingsMobileSectionGap,
                  ),
                  KeyedSubtree(
                    key: const ValueKey('settings-mobile-right'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _SettingsSection(
                          title: l10n.options,
                          child: const _OptionsBlock(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const BottomPadding(),
      ],
    );
  }
}

enum _LeftSettingsSegment { ui, board, pieces }

class _SettingsSection extends StatelessWidget {
  final String title;
  final Widget child;

  const _SettingsSection({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = context.select((AppModel model) => model.theme);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(title),
        const SizedBox(height: AppConstants.gameBoardSectionGap),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppConstants.screenPanelPadding),
          decoration: BoxDecoration(
            color: theme.panelBackground,
            borderRadius: BorderRadius.circular(
              AppConstants.gamePanelCornerRadiusMobile,
            ),
            border: Border.all(
              color: theme.panelEdge,
              width: AppConstants.adaptivePanelBorderWidth(context),
            ),
            boxShadow: panelShadows,
          ),
          child: child,
        ),
      ],
    );
  }
}

class _QuickSelectBlock extends StatefulWidget {
  const _QuickSelectBlock();

  @override
  State<_QuickSelectBlock> createState() => _QuickSelectBlockState();
}

class _QuickSelectBlockState extends State<_QuickSelectBlock> {
  _LeftSettingsSegment _segment = _LeftSettingsSegment.ui;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final segmentPadding = EdgeInsets.symmetric(
      vertical: 8 + 14 * (desktopButtonScale(context) - 1),
      horizontal: 10,
    );
    final picker = switch (_segment) {
      _LeftSettingsSegment.ui => const AppThemePicker(),
      _LeftSettingsSegment.board => const BoardThemePicker(),
      _LeftSettingsSegment.pieces => const PieceThemePicker(),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(4),
          decoration: gameWellDecoration(context, radius: 8),
          child: GameSegmentedControl<_LeftSettingsSegment>(
            groupValue: _segment,
            children: {
              _LeftSettingsSegment.ui: Padding(
                padding: segmentPadding,
                child: Text(l10n.uiSection),
              ),
              _LeftSettingsSegment.board: Padding(
                padding: segmentPadding,
                child: Text(l10n.boardSection),
              ),
              _LeftSettingsSegment.pieces: Padding(
                padding: segmentPadding,
                child: Text(l10n.piecesSection),
              ),
            },
            onValueChanged: (value) {
              if (value == null) return;
              setState(() => _segment = value);
            },
          ),
        ),
        const SizedBox(height: AppConstants.gameBoardSectionGap),
        Container(
          width: double.infinity,
          padding: EdgeInsets.zero,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: picker,
        ),
      ],
    );
  }
}

class _OptionsBlock extends StatelessWidget {
  const _OptionsBlock();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const LanguagePicker(),
        Consumer<AppModel>(
          builder: (context, appModel, child) => _AkharaBinaryRow(appModel),
        ),
      ],
    );
  }
}

class _ResetAllSettingsButton extends StatelessWidget {
  final Future<void> Function(AppModel appModel) onReset;
  final String? label;

  const _ResetAllSettingsButton({required this.onReset, this.label});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final phone = isPhoneViewport(context);
    return Consumer<AppModel>(
      builder: (context, appModel, child) => Align(
        alignment: Alignment.centerRight,
        child: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          onPressed: () async {
            await onReset(appModel);
          },
          // A red game face like every destructive button, not bare red
          // text: painted behind the label and out past it, so the button
          // keeps the size and the place the text had.
          child: Stack(
            clipBehavior: Clip.none,
            fit: StackFit.passthrough,
            children: [
              Positioned(
                left: -12,
                right: -12,
                top: -7,
                bottom: -8,
                child: GameFace(
                  face: GamePalette.danger,
                  outline: GamePalette.edgeOf(
                    GamePalette.dangerOutline,
                    appThemeOf(context),
                  ),
                  radius: 10,
                  lip: 2,
                  outlineWidth: 1.6,
                  child: const SizedBox.expand(),
                ),
              ),
              Text(
                label ?? l10n.resetAllSettings,
                style: TextStyle(
                  color: GamePalette.labelOn(GamePalette.danger),
                  fontSize: (phone
                      ? AppConstants.phoneNavButtonFontSize
                      : AppConstants.mobileNavButtonFontSize),
                  fontWeight: FontWeight.w600,
                  shadows: outlinedLabelShadows(
                    GamePalette.dangerOutline,
                    width: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Where the akhara binary is; empty finds it on its own (next to the app,
/// \$AKHARA_BIN, referee/build).
class _AkharaBinaryRow extends StatelessWidget {
  final AppModel appModel;

  const _AkharaBinaryRow(this.appModel);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final found = appModel.akhara;
    return TextFieldRow(
      label: l10n.akharaBinary,
      subtitle: found == null ? l10n.akharaNotFound : l10n.akharaUsing(found),
      placeholder: l10n.akharaBinaryAutomatic,
      value: appModel.settings.akharaPath,
      showDivider: false,
      onChanged: (value) {
        appModel.settings.akharaPath = value.trim();
        appModel.save();
      },
      actionLabel: l10n.choose,
      onAction: () async {
        final file = await openFile();
        if (file == null) return;
        appModel.settings.akharaPath = file.path;
        await appModel.save();
      },
    );
  }
}
