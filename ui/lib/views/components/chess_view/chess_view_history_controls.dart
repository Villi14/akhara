// From Maharajah_ui's views/components/chess_view/chess_view_history_controls.dart:
// the playback tiles' accents, PlaybackTile and its colours, verbatim; and its
// MoveHistorySectionHeader without the share button (Akhara saves games with
// Save PGN).

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/model/app_colors.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_theme_of.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_style.dart';
import 'package:maharajah_shared_ui/views/components/shared/menu_button.dart';

import '../../../l10n/app_localizations.dart';

/// Accent colors for the styled playback tiles (variant C — colored tiles).
/// Navigation = neutral blue, pause = amber ("hold"), play = green ("go"),
/// hint = the green of the hint arrow it draws on the board, threat = the red
/// of the threat arrow turned towards terracotta, so it does not read as the
/// red of Exit beside it.
const Color kPlaybackNavAccent = Color(0xFF7FB0F0);
const Color kPlaybackPauseAccent = Color(0xFFD8A75C);
const Color kPlaybackPlayAccent = Color(0xFF64D2A0);
const Color kPlaybackHintAccent = Color(0xFF4FBF73);
const Color kPlaybackThreatAccent = Color(0xFFE07A4C);

class MoveHistorySectionHeader extends StatelessWidget {
  final AppTheme theme;
  final TextStyle? titleStyle;

  const MoveHistorySectionHeader({
    super.key,
    required this.theme,
    this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final style =
        titleStyle ??
        TextStyle(
          color: theme.foreground,
          fontSize: AppConstants.gameSectionTitleFontSize,
          fontWeight: FontWeight.w700,
          letterSpacing: AppConstants.gameSectionTitleLetterSpacing,
        );
    return Text(
      l10n.moveHistoryTitle.toUpperCase(),
      style: style,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

/// Shared styled playback tile (variant C): tinted accent background with a
/// matching colored glyph, dimmed when disabled. Used by both the in-game
/// history controls and the tournament playback bar so the two rows stay
/// visually identical.
class PlaybackTile extends StatefulWidget {
  final Widget Function({required Color color, double size}) iconBuilder;
  final Color accent;
  final VoidCallback? onPressed;
  final Key? buttonKey;

  /// When true (and the tile is enabled), the tile gently pulses an accent
  /// glow to draw the eye — used on the resume (play) button while a match is
  /// paused so the "press to continue" affordance isn't missed.
  final bool pulse;

  const PlaybackTile({
    super.key,
    required this.iconBuilder,
    required this.accent,
    required this.onPressed,
    this.buttonKey,
    this.pulse = false,
  });

  @override
  State<PlaybackTile> createState() => _PlaybackTileState();
}

class _PlaybackTileState extends State<PlaybackTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _reduceMotion = false;
  bool _animating = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    _syncAnimation();
  }

  @override
  void didUpdateWidget(PlaybackTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncAnimation();
  }

  void _syncAnimation() {
    final shouldAnimate =
        widget.pulse && widget.onPressed != null && !_reduceMotion;
    if (shouldAnimate == _animating) return;
    _animating = shouldAnimate;
    if (shouldAnimate) {
      _controller.repeat(reverse: true);
    } else {
      _controller.stop();
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = appThemeOf(context);
    final enabled = widget.onPressed != null;
    final glow = widget.pulse && enabled;
    final colors = _PlaybackColors.of(widget.accent, theme);
    final face = enabled ? colors.face : shiftLightness(colors.face, -0.08);
    const lip = 3.0;

    final icon = Center(
      child: widget.iconBuilder(
        color: GamePalette.labelOn(colors.face)
            .withValues(alpha: enabled ? 1 : 0.45),
        size: AppConstants.gameControlIconSize * desktopButtonScale(context),
      ),
    );

    // A coloured game face like every other button: the accent keeps telling
    // pause, threat and hint apart, the face and its lip make it a button.
    // The tappable button spans the whole tile, as the flat one did.
    return SizedBox(
      height:
          AppConstants.gameControlButtonHeight * desktopButtonScale(context),
      child: CupertinoButton(
        key: widget.buttonKey,
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        pressedOpacity: 1,
        color: AppColors.transparent,
        onPressed: widget.onPressed,
        child: Listener(
          onPointerDown: enabled ? (_) => _setPressed(true) : null,
          onPointerUp: (_) => _setPressed(false),
          onPointerCancel: (_) => _setPressed(false),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final t = _reduceMotion
                  ? 0.6
                  : Curves.easeInOut.transform(_controller.value);
              return GameFace(
                face: face,
                outline: colors.outline,
                radius: AppConstants.gameControlButtonRadius,
                lip: lip,
                sink: _pressed ? lip - 1 : 0,
                shadows: [
                  if (!_pressed) ...gameDropShadows,
                  if (glow)
                    BoxShadow(
                      color: colors.face.withValues(alpha: 0.15 + 0.35 * t),
                      blurRadius: 4 + 9 * t,
                      spreadRadius: 0.5 + 1.2 * t,
                    ),
                ],
                child: child!,
              );
            },
            child: icon,
          ),
        ),
      ),
    );
  }

  bool _pressed = false;

  void _setPressed(bool pressed) {
    if (_pressed == pressed || !mounted) return;
    setState(() => _pressed = pressed);
  }
}

/// A playback tile's face and outline: its accent toned down the way
/// [GamePalette] tones the theme's glow, so the coloured tiles sit as quietly
/// beside the board as the bronze buttons do.
class _PlaybackColors {
  _PlaybackColors._(Color accent, AppTheme theme) {
    final hsl = HSLColor.fromColor(accent);
    final saturation = hsl.saturation.clamp(0.0, 0.42);
    final light = theme.isLight;
    final lightness = light ? 0.52 : 0.36;
    HSLColor at(double l, double s) =>
        hsl.withSaturation(s).withLightness(l.clamp(0.0, 1.0));
    face = at(lightness, saturation).toColor();
    outline = light
        ? at(lightness - 0.16, saturation * 0.7).toColor()
        : at(0.10, saturation * 0.8).toColor();
  }

  static final Map<(Color, bool), _PlaybackColors> _cache = {};

  static _PlaybackColors of(Color accent, AppTheme theme) =>
      _cache[(accent, theme.isLight)] ??= _PlaybackColors._(accent, theme);

  late final Color face;
  late final Color outline;
}
