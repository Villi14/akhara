// Engines: the list (Maharajah_ui's saved-games cards) and the selected
// engine's editor (Settings-style panels): command, directory, own time
// control, UCI options read from the engine (akhara --probe), NNUE on/off.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:file_selector/file_selector.dart';
import 'package:provider/provider.dart';

import '../core/protocol.dart';
import '../core/settings.dart';
import '../l10n/app_localizations.dart';
import '../model/app_colors.dart';
import '../model/app_constants.dart';
import '../model/app_model.dart';
import 'components/shared/app_icons.dart';
import 'components/shared/custom_alert_dialog.dart';
import 'components/shared/rounded_button.dart';
import 'components/shared/selectable_card.dart';
import 'components/shared/settings_rows.dart';
import 'components/shared/split_screen.dart';
import 'components/shared/status_overlay.dart';

class EnginesView extends StatefulWidget {
  const EnginesView({super.key});

  @override
  State<EnginesView> createState() => _EnginesViewState();
}

class _EnginesViewState extends State<EnginesView> {
  int? _selected;
  bool _probing = false;

  AppModel get _app => context.read<AppModel>();
  AppSettings get _settings => _app.settings;

  String _uniqueName(String base) {
    var name = base;
    for (var i = 2; _settings.engines.any((e) => e.name == name); ++i) {
      name = '$base $i';
    }
    return name;
  }

  void _add() {
    _settings.engines.add(
      EngineEntry(name: _uniqueName('Engine'), command: ''),
    );
    setState(() => _selected = _settings.engines.length - 1);
    _app.save();
  }

  void _duplicate(EngineEntry engine) {
    _settings.engines.add(engine.copy()..name = _uniqueName(engine.name));
    setState(() => _selected = _settings.engines.length - 1);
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

  void _rename(EngineEntry engine, String name) {
    final old = engine.name;
    engine.name = name;
    final at = _settings.tournament.selected.indexOf(old);
    if (at >= 0) _settings.tournament.selected[at] = name;
    _app.save();
  }

  Future<void> _probe(BuildContext buttonContext, EngineEntry engine) async {
    setState(() => _probing = true);
    try {
      final info = await _app.probe(engine);
      engine.advertised = info.options;
      // Settings for options the engine no longer has are dropped.
      engine.options.removeWhere(
        (name, _) => !info.options.any((o) => o.name == name),
      );
      if (engine.name.startsWith('Engine') && info.name.isNotEmpty) {
        _rename(engine, _uniqueName(info.name));
      }
      await _app.save();
    } catch (e) {
      if (buttonContext.mounted) showStatusOverlay(buttonContext, '$e');
    } finally {
      if (mounted) setState(() => _probing = false);
    }
  }

  Future<void> _pickExecutable(EngineEntry engine) async {
    final file = await openFile();
    if (file == null) return;
    final rest = engine.command.isEmpty ? '' : afterFirstWord(engine.command);
    engine.command = quoteCommandWord(file.path) + rest;
    if (engine.directory.isEmpty) {
      engine.directory = file.path.substring(
        0,
        file.path.lastIndexOf(RegExp(r'[/\\]')),
      );
    }
    setState(() {});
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
        width: 200,
        child: RoundedButton(
          l10n.addEngine,
          height: 44,
          maxLines: 1,
          leading: AppIcons.styledSetupPresetAdd(size: 30, iconSize: 18),
          leadingGap: 7,
          horizontalPadding: 10,
          padVertically: false,
          backgroundColor: theme.panelBackground,
          borderColor: theme.panelBorder,
          onPressed: _add,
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
          : _editor(context, engine),
    );
  }

  Widget _editor(BuildContext context, EngineEntry engine) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.read<AppModel>().theme;
    final options = engine.advertised.where((o) => o.type != 'button').toList();
    final nnue = options.where((o) => o.name == 'Use NNUE').firstOrNull;
    final uci = options.where((o) => o.name != 'Use NNUE').toList();
    return KeyedSubtree(
      key: ValueKey(_selected),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsSection(
            title: l10n.engine,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFieldRow(
                  label: l10n.engineName,
                  value: engine.name,
                  onChanged: (v) => _rename(engine, v),
                ),
                TextFieldRow(
                  label: l10n.engineCommand,
                  value: engine.command,
                  onChanged: (v) {
                    engine.command = v;
                    _app.save();
                  },
                  actionLabel: l10n.choose,
                  onAction: () => _pickExecutable(engine),
                ),
                TextFieldRow(
                  label: l10n.engineDirectory,
                  value: engine.directory,
                  onChanged: (v) {
                    engine.directory = v;
                    _app.save();
                  },
                  actionLabel: l10n.choose,
                  onAction: () async {
                    final dir = await getDirectoryPath();
                    if (dir == null) return;
                    setState(() => engine.directory = dir);
                    _app.save();
                  },
                ),
                TextFieldRow(
                  label: l10n.engineOwnTimeControl,
                  subtitle: l10n.engineOwnTimeControlHint,
                  value: engine.tc,
                  placeholder: '10+0.1',
                  onChanged: (v) {
                    engine.tc = v.trim();
                    _app.save();
                  },
                ),
                ThemedToggleRow(
                  label: l10n.engineRestart,
                  subtitle: l10n.engineRestartSubtitle,
                  value: engine.restart,
                  onChanged: (v) {
                    setState(() => engine.restart = v);
                    _app.save();
                  },
                  showDivider: nnue != null,
                ),
                if (nnue != null)
                  ThemedToggleRow(
                    label: l10n.nnue,
                    subtitle: engine.nnueOff
                        ? l10n.nnueOffSubtitle(engine.displayName)
                        : l10n.nnueOnSubtitle,
                    value: !engine.nnueOff,
                    showDivider: false,
                    onChanged: (on) {
                      setState(() {
                        if (on == (nnue.defaultValue.toLowerCase() == 'true')) {
                          engine.options.remove('Use NNUE');
                        } else {
                          engine.options['Use NNUE'] = on ? 'true' : 'false';
                        }
                      });
                      _app.save();
                    },
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.sectionGapM),
          Builder(
            builder: (buttonContext) => RoundedButton(
              _probing
                  ? l10n.readingOptions
                  : engine.advertised.isEmpty
                  ? l10n.readOptions
                  : l10n.readOptionsAgain,
              menuHeight: true,
              fontSize: AppConstants.gameActionButtonFontSize,
              leading: _probing
                  ? const CupertinoActivityIndicator()
                  : AppIcons.styledOpenFolder(size: 28, iconSize: 18),
              backgroundColor: theme.panelBackground,
              borderColor: theme.panelBorder,
              onPressed: _probing || engine.command.isEmpty
                  ? null
                  : () => _probe(buttonContext, engine),
            ),
          ),
          if (uci.isNotEmpty) ...[
            const SizedBox(height: AppConstants.sectionGapL),
            SettingsSection(
              title: l10n.uciOptions,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SettingsRowFrame(
                    child: SettingsRowLabel(l10n.uciOptionsHint, dimmed: true),
                  ),
                  for (final (i, option) in uci.indexed)
                    _option(engine, option, last: i == uci.length - 1),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _option(
    EngineEntry engine,
    EngineOption option, {
    required bool last,
  }) {
    final value = engine.options[option.name] ?? option.defaultValue;
    final changed = engine.options.containsKey(option.name);
    void set(String v) {
      setState(() {
        if (v == option.defaultValue) {
          engine.options.remove(option.name);
        } else {
          engine.options[option.name] = v;
        }
      });
      _app.save();
    }

    final label = changed ? '${option.name} *' : option.name;
    switch (option.type) {
      case 'check':
        return ThemedToggleRow(
          label: label,
          subtitle: '',
          value: value.toLowerCase() == 'true',
          onChanged: (v) => set(v ? 'true' : 'false'),
          showDivider: !last,
        );
      case 'combo':
        return ChoiceRow(
          label: label,
          value: value,
          choices: option.vars,
          onChanged: set,
          showDivider: !last,
        );
      case 'spin':
        return TextFieldRow(
          label: label,
          subtitle: option.min != null ? '${option.min} … ${option.max}' : null,
          value: value,
          showDivider: !last,
          onChanged: (v) {
            final n = int.tryParse(v.trim());
            if (n == null) return;
            if ((option.min != null && n < option.min!) ||
                (option.max != null && n > option.max!)) {
              return;
            }
            set('$n');
          },
        );
      default:
        return TextFieldRow(
          label: label,
          value: value,
          onChanged: set,
          showDivider: !last,
        );
    }
  }
}

/// The arguments after the executable (with their leading space), kept when
/// a new executable is picked.
String afterFirstWord(String command) {
  final trimmed = command.trimLeft();
  var quoted = false;
  for (var i = 0; i < trimmed.length; ++i) {
    final ch = trimmed[i];
    if (ch == '\\') {
      ++i;
    } else if (ch == '"') {
      quoted = !quoted;
    } else if (!quoted && (ch == ' ' || ch == '\t')) {
      return trimmed.substring(i);
    }
  }
  return '';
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
