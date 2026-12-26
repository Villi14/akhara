// Rows of Akhara's setup screens, made of Maharajah_ui's own parts:
// SettingsSection = settings_view.dart's _SectionHeader + _SettingsSection;
// the rows share the look of its Toggles / LanguagePicker rows (label 14 w500,
// subtitle 12 muted, a thin divider); the text field is the one of the
// "Play from FEN" dialog (play_from_position_dialog.dart); ChoiceRow opens the
// language picker's dialog (buttons, the current one raised like a tab).

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:maharajah_shared_ui/model/app_colors.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/game_palette.dart';
import 'package:maharajah_shared_ui/views/components/settings_view/toggle_row.dart';
import 'package:maharajah_shared_ui/views/components/shared/custom_dialog_shell.dart';
import 'package:maharajah_shared_ui/views/components/shared/panel_shadow.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../../model/app_model.dart';

/// settings_view.dart's `_SectionHeader`.
class SettingsSectionHeader extends StatelessWidget {
  final String text;

  const SettingsSectionHeader(this.text, {super.key});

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

/// settings_view.dart's `_SettingsSection`: the header, then the panel.
class SettingsSection extends StatelessWidget {
  final String title;
  final Widget child;

  const SettingsSection({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = context.select((AppModel model) => model.theme);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionHeader(title),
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

/// The frame of a row: a divider under it, as Toggles' rows have.
class SettingsRowFrame extends StatelessWidget {
  final Widget child;
  final bool showDivider;

  const SettingsRowFrame({
    super.key,
    required this.child,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.select((AppModel model) => model.theme);
    return Container(
      decoration: BoxDecoration(
        border: showDivider
            ? Border(bottom: BorderSide(color: theme.panelBorder, width: 0.6))
            : null,
      ),
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: child,
    );
  }
}

/// Label and subtitle, as in Toggles' rows.
class SettingsRowLabel extends StatelessWidget {
  final String label;
  final String? subtitle;
  final bool dimmed;

  /// What is wrong with the row's value, in the subtitle's place.
  final String? error;

  const SettingsRowLabel(
    this.label, {
    super.key,
    this.subtitle,
    this.dimmed = false,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.select((AppModel model) => model.theme);
    final below = error ?? subtitle;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: dimmed ? theme.mutedText : theme.foreground,
            fontWeight: FontWeight.w500,
          ),
        ),
        if (below != null && below.isNotEmpty) ...[
          const SizedBox(height: 0.5),
          Text(
            below,
            style: TextStyle(
              fontSize: 12,
              color: error == null
                  ? theme.mutedText
                  : AppColors.engineUnavailable,
            ),
          ),
        ],
      ],
    );
  }
}

/// The "Play from FEN" dialog's text field, keeping its own controller and
/// reporting every change.
class SettingsTextField extends StatefulWidget {
  final String value;
  final ValueChanged<String> onChanged;
  final String? placeholder;
  final bool numeric;

  /// Paths, commands and numbers read left to right in every locale.
  final bool ltr;

  /// The value is wrong: the border says so.
  final bool invalid;

  const SettingsTextField({
    super.key,
    required this.value,
    required this.onChanged,
    this.placeholder,
    this.numeric = false,
    this.ltr = true,
    this.invalid = false,
  });

  @override
  State<SettingsTextField> createState() => _SettingsTextFieldState();
}

class _SettingsTextFieldState extends State<SettingsTextField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.value,
  );

  @override
  void didUpdateWidget(SettingsTextField old) {
    super.didUpdateWidget(old);
    // A value set from outside (a file picker, another engine selected). A number
    // being typed is left as it is: "2." is already 2, and rewriting it would
    // turn 2.5 into 25.
    final typed = widget.numeric ? double.tryParse(_controller.text) : null;
    if (typed != null && typed == double.tryParse(widget.value)) return;
    if (widget.value != _controller.text) _controller.text = widget.value;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.select((AppModel model) => model.theme);
    return CupertinoTextField(
      controller: _controller,
      textDirection: widget.ltr ? TextDirection.ltr : null,
      textAlign: TextAlign.left,
      keyboardType: widget.numeric
          ? const TextInputType.numberWithOptions(signed: true, decimal: true)
          : null,
      inputFormatters: widget.numeric
          ? [FilteringTextInputFormatter.allow(RegExp(r'[-0-9.]'))]
          : null,
      onChanged: widget.onChanged,
      placeholder: widget.placeholder,
      placeholderStyle: TextStyle(color: theme.foregroundMuted),
      style: TextStyle(
        color: theme.foreground,
        fontFamily: 'Montserrat',
        fontSize: 14,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: theme.panelBackground,
        borderRadius: BorderRadius.circular(AppConstants.buttonRadius),
        border: Border.all(
          color: widget.invalid
              ? AppColors.engineUnavailable
              : theme.panelBorder,
        ),
      ),
    );
  }
}

/// A labelled text field, with an optional button after it (Choose…).
class TextFieldRow extends StatelessWidget {
  static const double _actionWidth = 140;

  final String label;
  final String? subtitle;
  final String value;
  final ValueChanged<String> onChanged;
  final String? placeholder;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool showDivider;

  /// What is wrong with the value, or null.
  final String? error;

  const TextFieldRow({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.subtitle,
    this.placeholder,
    this.actionLabel,
    this.onAction,
    this.showDivider = true,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.select((AppModel model) => model.theme);
    return SettingsRowFrame(
      showDivider: showDivider,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsRowLabel(label, subtitle: subtitle, error: error),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: SettingsTextField(
                  value: value,
                  invalid: error != null,
                  onChanged: onChanged,
                  placeholder: placeholder,
                ),
              ),
              if (actionLabel != null) ...[
                const SizedBox(width: AppConstants.sectionGapS),
                // RoundedButton fills its width, as in Maharajah_ui's menus.
                SizedBox(
                  width: _actionWidth,
                  child: RoundedButton(
                    actionLabel!,
                    backgroundColor: theme.panelBackground,
                    borderColor: theme.panelBorder,
                    textColor: theme.foreground,
                    height: 40,
                    fontSize: 14,
                    maxLines: 1,
                    onPressed: onAction,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// Several number fields side by side, each with its label above it.
class NumberFieldsRow extends StatelessWidget {
  final List<NumberField> fields;
  final bool showDivider;

  const NumberFieldsRow({
    super.key,
    required this.fields,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return SettingsRowFrame(
      showDivider: showDivider,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final (index, field) in fields.indexed) ...[
            if (index > 0) const SizedBox(width: AppConstants.sectionGapS),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SettingsRowLabel(field.label),
                  const SizedBox(height: 6),
                  SettingsTextField(
                    value: field.decimal
                        ? _decimal(field.value)
                        : '${field.value.toInt()}',
                    numeric: true,
                    onChanged: (text) {
                      final parsed = field.decimal
                          ? double.tryParse(text)
                          : int.tryParse(text);
                      if (parsed != null && parsed >= field.min) {
                        field.onChanged(parsed);
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  static String _decimal(num v) =>
      v == v.roundToDouble() ? '${v.toInt()}' : '$v';
}

class NumberField {
  final String label;
  final num value;
  final ValueChanged<num> onChanged;
  final bool decimal;
  final num min;

  const NumberField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.decimal = false,
    this.min = 0,
  });
}

/// The language picker's row: label, the current value under it, a chevron;
/// a tap opens the language picker's dialog with these [choices].
class ChoiceRow extends StatelessWidget {
  final String label;
  final String value;
  final List<String> choices;
  final ValueChanged<String> onChanged;
  final bool showDivider;

  const ChoiceRow({
    super.key,
    required this.label,
    required this.value,
    required this.choices,
    required this.onChanged,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.select((AppModel model) => model.theme);
    return Container(
      decoration: BoxDecoration(
        border: showDivider
            ? Border(bottom: BorderSide(color: theme.panelBorder, width: 0.6))
            : null,
      ),
      child: CupertinoButton(
        padding: const EdgeInsets.symmetric(vertical: 6),
        minimumSize: Size.zero,
        onPressed: () => _pick(context),
        child: Row(
          children: [
            Expanded(child: SettingsRowLabel(label, subtitle: value)),
            const SizedBox(width: 10),
            Icon(CupertinoIcons.chevron_down, size: 16, color: theme.mutedText),
          ],
        ),
      ),
    );
  }

  Future<void> _pick(BuildContext context) async {
    final picked = await showChoiceDialog(
      context,
      title: label,
      choices: choices,
      current: value,
    );
    if (picked != null) onChanged(picked);
  }
}

/// The language picker's dialog for any list: the title, a scrolling column
/// of buttons (the current one raised like a chosen tab), Cancel.
Future<String?> showChoiceDialog(
  BuildContext context, {
  required String title,
  required List<String> choices,
  required String current,
}) {
  return showCustomGeneralDialog<String>(
    context: context,
    child: Builder(
      builder: (dialogContext) {
        final l10n = AppLocalizations.of(dialogContext)!;
        final theme = dialogContext.read<AppModel>().theme;
        final palette = GamePalette.of(theme);
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: AppConstants.dialogTitleFontSize,
                fontFamily: 'Montserrat',
                color: theme.foreground,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.sectionGapM),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(dialogContext).height * 0.55,
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 6),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final (index, choice) in choices.indexed) ...[
                      RoundedButton(
                        choice,
                        backgroundColor: theme.panelBackground,
                        borderColor: theme.panelBorder,
                        textColor: theme.foreground,
                        faceColor: choice == current ? palette.tab : null,
                        menuHeight: true,
                        fontSize: AppConstants.dialogButtonFontSize,
                        onPressed: () => Navigator.pop(dialogContext, choice),
                      ),
                      if (index != choices.length - 1)
                        const SizedBox(height: AppConstants.sectionGapS),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.sectionGapM),
            RoundedButton(
              l10n.cancel,
              backgroundColor: theme.panelBackground,
              borderColor: theme.panelBorder,
              textColor: theme.foreground,
              menuHeight: true,
              fontSize: AppConstants.dialogButtonFontSize,
              onPressed: () => Navigator.pop(dialogContext),
            ),
          ],
        );
      },
    ),
  );
}

/// Toggles' switch row with the theme's colours filled in, as Toggles passes
/// them.
class ThemedToggleRow extends StatelessWidget {
  const ThemedToggleRow({
    super.key,
    required this.label,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.showDivider = true,
  });

  final String label;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final theme = context.select((AppModel model) => model.theme);
    return ToggleRow(
      label: label,
      subtitle: subtitle,
      value: value,
      onChanged: onChanged,
      color: theme.foreground,
      mutedColor: theme.mutedText,
      dividerColor: theme.panelBorder,
      activeTrackColor: theme.accent,
      inactiveTrackColor: theme.panelBorder.withValues(alpha: 0.55),
      showDivider: showDivider,
    );
  }
}
