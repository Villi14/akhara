// Engines: the list (Maharajah_ui's saved-games cards) and the selected
// engine's editor (EngineEditor).

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:file_selector/file_selector.dart';
import 'package:maharajah_shared_ui/model/app_colors.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_icons.dart';
import 'package:maharajah_shared_ui/views/components/shared/custom_alert_dialog.dart';
import 'package:maharajah_shared_ui/views/components/shared/menu_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/selectable_card.dart';
import 'package:maharajah_shared_ui/views/components/shared/status_overlay.dart';
import 'package:provider/provider.dart';

import '../core/settings.dart';
import '../l10n/app_localizations.dart';
import '../model/app_model.dart';
import 'components/engines_view/engine_editor.dart';
import 'components/shared/settings_rows.dart';
import 'components/shared/split_screen.dart';

class EnginesView extends StatefulWidget {
  const EnginesView({super.key});

  @override
  State<EnginesView> createState() => _EnginesViewState();
}

class _EnginesViewState extends State<EnginesView> {
  int? _selected;

  AppModel get _app => context.read<AppModel>();
  AppSettings get _settings => _app.settings;

  /// Pick the program; akhara finds out the rest. An engine that does not answer (a
  /// script that needs an interpreter) stays in the list, its command open to edit.
  Future<void> _add(BuildContext buttonContext) async {
    final file = await openFile();
    if (file == null || !mounted) return;
    final engine = _app.addEngine(file.path);
    setState(() => _selected = _settings.engines.indexOf(engine));
    try {
      await _app.readEngine(engine, identify: true, placeholder: engine.name);
    } catch (e) {
      if (buttonContext.mounted) showStatusOverlay(buttonContext, '$e');
    }
  }

  void _duplicate(EngineEntry engine) {
    final copy = _settings.duplicateEngine(engine);
    setState(() => _selected = _settings.engines.indexOf(copy));
    _app.save();
  }

  Future<void> _confirmRemove(int index) async {
    final l10n = AppLocalizations.of(context)!;
    final engine = _settings.engines[index];
    final confirmed = await showCustomAlertDialog<bool>(
      context: context,
      title: l10n.removeEngineTitle,
      message: l10n.removeEngineMessage(engine.displayName),
      actions: [
        CustomAlertDialogAction<bool>(
          label: l10n.remove,
          value: true,
          textColor: AppColors.destructiveActionMuted,
        ),
        CustomAlertDialogAction<bool>(label: l10n.cancel, value: false),
      ],
    );
    if (confirmed != true) return;
    _settings.engines.removeAt(index);
    _settings.tournament.selected.remove(engine.name);
    setState(() => _selected = null);
    _app.save();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final appModel = context.watch<AppModel>();
    final theme = appModel.theme;
    final engines = appModel.settings.engines;
    final engine = _selected != null && _selected! < engines.length
        ? engines[_selected!]
        : null;

    return SplitScreen(
      title: l10n.engines,
      leftFlexWidth: 340,
      trailing: SizedBox(
        width: 200 * desktopButtonScale(context),
        child: Builder(
          builder: (buttonContext) => RoundedButton(
            l10n.addEngine,
            height: 44 * desktopButtonScale(context),
            maxLines: 1,
            leading: AppIcons.styledSetupPresetAdd(
              size: 30 * desktopButtonScale(context),
              iconSize: 18 * desktopButtonScale(context),
            ),
            leadingGap: 7,
            horizontalPadding: 10,
            padVertically: false,
            backgroundColor: theme.panelBackground,
            borderColor: theme.panelBorder,
            onPressed: () => _add(buttonContext),
          ),
        ),
      ),
      left: SettingsSection(
        title: l10n.engines,
        child: engines.isEmpty
            ? SettingsRowLabel(l10n.noEnginesYet, dimmed: true)
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < engines.length; ++i) ...[
                    if (i > 0) const SizedBox(height: AppConstants.sectionGapS),
                    _EngineCard(
                      engine: engines[i],
                      selected: i == _selected,
                      onTap: () => setState(() => _selected = i),
                      onDuplicate: () => _duplicate(engines[i]),
                      onRemove: () => _confirmRemove(i),
                    ),
                  ],
                ],
              ),
      ),
      right: engine == null
          ? SettingsSection(
              title: l10n.engine,
              child: SettingsRowLabel(l10n.selectEngineHint, dimmed: true),
            )
          : EngineEditor(key: ObjectKey(engine), engine: engine),
    );
  }
}

/// An engine in the list: Maharajah_ui's saved-game card (name, command; gold
/// while selected), Duplicate and Remove on the right.
class _EngineCard extends StatelessWidget {
  const _EngineCard({
    required this.engine,
    required this.selected,
    required this.onTap,
    required this.onDuplicate,
    required this.onRemove,
  });

  final EngineEntry engine;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onDuplicate;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.select((AppModel model) => model.theme);
    return SelectableCard(
      theme: theme,
      selected: selected,
      onTap: onTap,
      actions: [
        CardActionButton(
          onPressed: onDuplicate,
          icon: AppIcons.styledCopy(size: 34, iconSize: 18),
        ),
        CardActionButton(
          onPressed: onRemove,
          icon: AppIcons.styledSavedGameDelete(),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            engine.displayName,
            style: TextStyle(
              color: SelectableCard.textColor(
                theme,
                selected,
                fallback: theme.foreground,
              ),
              fontSize: 17,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppConstants.sectionGapS),
          Text(
            engine.command.isEmpty ? l10n.noCommand : engine.command,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textDirection: TextDirection.ltr,
            style: TextStyle(
              color: SelectableCard.textColor(
                theme,
                selected,
                alpha: 0.8,
                fallback: theme.mutedText,
              ),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
