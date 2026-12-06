import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_theme_of.dart';
import 'package:maharajah_shared_ui/views/components/shared/compact_layout.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_style.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';

class OnboardingCard extends StatelessWidget {
  final AppTheme theme;
  final Widget child;
  final EdgeInsetsGeometry padding;

  const OnboardingCard({
    super.key,
    required this.theme,
    required this.child,
    this.padding = const EdgeInsets.all(18),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: theme.panelBackground,
        borderRadius: BorderRadius.circular(AppConstants.heroPanelRadius),
        border: Border.all(
          color: theme.panelEdge,
          width: AppConstants.adaptivePanelBorderWidth(context),
        ),
        boxShadow: [
          BoxShadow(
            color: theme.cardShadow,
            blurRadius: 26,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: child,
    );
  }
}

class OnboardingPoint extends StatelessWidget {
  final String text;
  final AppTheme theme;

  /// shown in bold before the text (a command of a reference list)
  final String? lead;

  /// a ring instead of a filled dot
  final bool hollow;

  const OnboardingPoint({
    super.key,
    required this.text,
    required this.theme,
    this.lead,
    this.hollow = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(color: theme.foreground, fontSize: 14, height: 1.3);
    // a reference list's dot says something (used or not): in the text colour, which
    // every theme keeps readable; plain bullets keep the accent
    final mark = lead == null ? theme.accent : theme.foreground;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 4),
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: hollow ? null : mark,
            border: hollow ? Border.all(color: mark, width: 2) : null,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: AppConstants.sectionGapM),
        Expanded(
          child: lead == null
              ? Text(text, style: style)
              : Text.rich(
                  TextSpan(
                    style: style,
                    children: [
                      TextSpan(
                        text: lead,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: ' — $text'),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}

class OnboardingNavButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppTheme theme;

  /// The step forward: gold, the screen's main choice.
  final bool primary;

  const OnboardingNavButton({
    super.key,
    required this.label,
    this.onPressed,
    required this.theme,
    this.primary = false,
  });

  @override
  Widget build(BuildContext context) {
    // A pager, not part of the screen the diagram shows (owner, 2026-10-20:
    // Back and Next must read as buttons to step through): gold pills with
    // an arrow the way they go - Next gold, Back a paler gold - where the
    // mocked app buttons are square-cornered and never gold. Fixed at the
    // flat button's 44, compact screens included.
    final face = primary ? GamePalette.gold : GamePalette.goldSoft;
    final arrow = Icon(
      primary ? CupertinoIcons.chevron_forward : CupertinoIcons.chevron_back,
      size: 16,
      color: GamePalette.labelOn(face),
    );
    return SizedBox(
      height: 44,
      child: RoundedButton(
        label,
        onPressed: onPressed,
        height: 44,
        // RoundedButton takes 1 off on a compact screen; the flat one kept 15.
        fontSize: isCompactViewport(context) ? 16 : 15,
        padVertically: false,
        // No side padding, as the flat button had: a narrow pair keeps its
        // labels whole.
        horizontalPadding: 2,
        maxLines: 1,
        faceColor: face,
        radius: 22,
        leadingGap: 6,
        leading: primary ? null : arrow,
        trailing: primary ? arrow : null,
      ),
    );
  }
}

/// A choice on the docs screen (section, piece, step, role) in the game look
/// of the app's tabs: the chosen one is a raised tab, the rest lie in the
/// well. [padding] is the flat tile's padding including its border; the
/// raised face is painted behind that same layout, its outline and lip inside
/// the padding, so the content never moves.
class OnboardingChoiceFace extends StatelessWidget {
  final bool selected;
  final double radius;
  final EdgeInsets padding;
  final Widget child;

  const OnboardingChoiceFace({
    super.key,
    required this.selected,
    required this.radius,
    required this.padding,
    required this.child,
  });

  /// The lettering on a choice: [GamePalette.labelOn] the tab or the well.
  static Color labelColor(BuildContext context, {required bool selected}) {
    final palette = GamePalette.of(appThemeOf(context));
    return GamePalette.labelOn(
      selected ? palette.tab : palette.well,
      light: const Color(0xFFFFFFFF),
    );
  }

  @override
  Widget build(BuildContext context) {
    final content = Padding(padding: padding, child: child);
    if (!selected) {
      return DecoratedBox(
        decoration: onboardingWellDecoration(context, radius: radius),
        child: content,
      );
    }
    final palette = GamePalette.of(appThemeOf(context));
    return Stack(
      fit: StackFit.passthrough,
      children: [
        Positioned.fill(
          child: GameFace(
            face: palette.tab,
            outline: shiftLightness(palette.face, -0.12),
            radius: radius,
            lip: 2,
            outlineWidth: 1.2,
            shadows: const [
              BoxShadow(
                color: Color(0x2E000000),
                blurRadius: 3,
                offset: Offset(0, 1.5),
              ),
            ],
            child: const SizedBox.expand(),
          ),
        ),
        content,
      ],
    );
  }
}

/// A button of the app as the LAN and online diagrams show it, not pressable:
/// the step's own action a game face as the lobby draws it, the others shown
/// as unavailable, like a disabled [RoundedButton]. Never gold: that is the
/// docs' own Next, the one button here that does something. Painted behind the flat
/// mock's 14 px padding and 1 px border, so the label keeps its place.
class OnboardingMockButton extends StatelessWidget {
  final String label;
  final bool primary;

  const OnboardingMockButton({
    super.key,
    required this.label,
    required this.primary,
  });

  @override
  Widget build(BuildContext context) {
    final palette = GamePalette.of(appThemeOf(context));
    final face = primary ? palette.face : shiftLightness(palette.face, -0.08);
    return Stack(
      fit: StackFit.passthrough,
      children: [
        Positioned.fill(
          child: GameFace(
            face: face,
            outline: palette.outline,
            radius: AppConstants.buttonRadius,
            shadows: primary ? gameDropShadows : null,
            child: const SizedBox.expand(),
          ),
        ),
        Padding(
          // Above the lip: 15 on top as before, the lip's 3 taken from below.
          padding: const EdgeInsets.fromLTRB(1, 15, 1, 15),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: GamePalette.labelOn(face)
                  .withValues(alpha: primary ? 1 : 0.5),
              fontSize: 15,
              fontWeight: primary ? FontWeight.w700 : FontWeight.w500,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ],
    );
  }
}

/// A recess in the theme's game colour, darker at the top: the well an
/// unchosen [OnboardingChoiceFace] or a feature chip lies in. Takes no room.
BoxDecoration onboardingWellDecoration(
  BuildContext context, {
  required double radius,
}) {
  final palette = GamePalette.of(appThemeOf(context));
  return BoxDecoration(
    borderRadius: BorderRadius.circular(radius),
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const [0, 0.35, 1],
      colors: [shiftLightness(palette.well, -0.06), palette.well, palette.well],
    ),
    boxShadow: const [
      BoxShadow(
        color: Color(0x1AFFFFFF),
        blurRadius: 0,
        offset: Offset(0, 1.5),
      ),
    ],
  );
}

class FeatureChip extends StatelessWidget {
  final String label;
  final AppTheme theme;

  const FeatureChip({super.key, required this.label, required this.theme});

  @override
  Widget build(BuildContext context) {
    // In the well like an unchosen tab: a fact, not a button.
    final border = AppConstants.adaptivePanelBorderWidth(context);
    return DecoratedBox(
      decoration: onboardingWellDecoration(context, radius: 999),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10 + border,
          vertical: 6 + border,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: OnboardingChoiceFace.labelColor(context, selected: false),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
