// The frame of Akhara's Engines and Tournament screens: Maharajah_ui's
// SettingsView (settings_view.dart) - the glows, the paddings, the header with
// the docs and settings buttons, two scrolling columns side by side on a wide
// layout and one under the other on a phone. The screen's own action (Next,
// Start tournament, Add engine) floats at the bottom, over everything else.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/logic/platform_support.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/background_glows.dart';
import 'package:maharajah_shared_ui/views/components/shared/bottom_padding.dart';
import 'package:maharajah_shared_ui/views/components/shared/desktop_top_actions.dart';
import 'package:maharajah_shared_ui/views/components/shared/panel_shadow.dart';
import 'package:maharajah_shared_ui/views/components/shared/screen_header.dart';
import 'package:maharajah_shared_ui/views/components/shared/wide_split_layout.dart';
import 'package:provider/provider.dart';

import '../../../model/app_model.dart';

class SplitScreen extends StatelessWidget {
  const SplitScreen({
    super.key,
    required this.title,
    required this.left,
    required this.right,
    this.trailing,
    this.leftFlexWidth,
  });

  final String title;
  final Widget left;
  final Widget right;

  /// The screen's own action, floating at the bottom end over the content.
  final Widget? trailing;

  /// A fixed width for the left column on a wide layout; null splits evenly.
  final double? leftFlexWidth;

  @override
  Widget build(BuildContext context) {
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
                    child: Stack(
                      children: [
                        desktop ? _desktop(context) : _mobile(context, theme),
                        if (trailing != null)
                          PositionedDirectional(
                            end: 0,
                            bottom: 0,
                            child: trailing!,
                          ),
                      ],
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

  // Room under the content for the floating action: its 44 and a gap.
  static const _floatingActionRoom = 44.0 + AppConstants.sectionGapM;

  Widget _scroll(BuildContext context, Widget child) => ShadowRoom(
    child: SingleChildScrollView(
      clipBehavior: Clip.none,
      physics: const ClampingScrollPhysics(),
      child: trailing == null
          ? child
          : Padding(
              padding: EdgeInsets.only(
                bottom:
                    _floatingActionRoom *
                    MediaQuery.textScalerOf(context).scale(1.0),
              ),
              child: child,
            ),
    ),
  );

  Widget _desktop(BuildContext context) {
    return Column(
      children: [
        ScreenHeader(
          title: title,
          onBack: () => Navigator.pop(context),
          desktop: true,
        ),
        const SizedBox(height: AppConstants.screenHeaderContentGap),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: AppConstants.sectionGapS),
            child: leftFlexWidth == null
                ? WideSplitLayout(
                    left: _scroll(context, left),
                    right: _scroll(context, right),
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: leftFlexWidth,
                        child: _scroll(context, left),
                      ),
                      const SizedBox(width: AppConstants.sectionGapXL),
                      Expanded(child: _scroll(context, right)),
                    ],
                  ),
          ),
        ),
        const BottomPadding(),
      ],
    );
  }

  Widget _mobile(BuildContext context, AppTheme theme) {
    return Column(
      children: [
        ScreenHeader(
          title: title,
          onBack: () => Navigator.pop(context),
          desktop: false,
          trailing: DesktopTopActions(theme: theme),
          mobileBackOffsetX: 0,
        ),
        const SizedBox(height: AppConstants.gameBoardSectionGap),
        Expanded(
          child: _scroll(
            context,
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                left,
                const SizedBox(height: AppConstants.settingsMobileSectionGap),
                right,
              ],
            ),
          ),
        ),
        const BottomPadding(),
      ],
    );
  }
}
