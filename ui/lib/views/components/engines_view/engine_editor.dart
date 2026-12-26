// One engine's settings in Settings-style panels: name, command, directory, own
// time control, restart, NNUE on/off, protocol (UCI or xboard) and xboard variant, the
// options read from the engine
// (akhara --probe). On the Engines screen and beside the tournament's engines.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:file_selector/file_selector.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_icons.dart';
import 'package:maharajah_shared_ui/views/components/shared/menu_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/status_overlay.dart';
import 'package:provider/provider.dart';

import '../../../core/protocol.dart';
import '../../../core/settings.dart';
import '../../../l10n/app_localizations.dart';
import '../../../model/app_model.dart';
import '../shared/settings_rows.dart';

class EngineEditor extends StatefulWidget {
  const EngineEditor({super.key, required this.engine});

  final EngineEntry engine;

  @override
  State<EngineEditor> createState() => _EngineEditorState();
}

class _EngineEditorState extends State<EngineEditor> {
  bool _probing = false;

  AppModel get _app => context.read<AppModel>();
  AppSettings get _settings => _app.settings;
  EngineEntry get engine => widget.engine;

  void _rename(String name) {
    _settings.renameEngine(engine, name);
    _app.save();
  }

  Future<void> _probe(BuildContext buttonContext) async {
    setState(() => _probing = true);
    try {
      final info = await _app.probe(engine);
      engine.advertised = info.options;
      // Settings for options the engine no longer has are dropped.
      engine.options.removeWhere(
        (name, _) => !info.options.any((o) => o.name == name),
      );
      if (engine.name.startsWith('Engine') && info.name.isNotEmpty) {
        _settings.renameEngine(engine, _settings.uniqueEngineName(info.name));
      }
      await _app.save();
    } catch (e) {
      if (buttonContext.mounted) showStatusOverlay(buttonContext, '$e');
    } finally {
      if (mounted) setState(() => _probing = false);
    }
  }

  Future<void> _pickExecutable() async {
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
    final theme = context.select((AppModel model) => model.theme);
    final options = engine.advertised.where((o) => o.type != 'button').toList();
    final nnue = options.where((o) => o.name == 'Use NNUE').firstOrNull;
    // UCI_Chess960 is akhara's to set, by the game: a switch here would do nothing
    final uci = options
        .where(
          (o) =>
              o.name != 'Use NNUE' && o.name.toLowerCase() != 'uci_chess960',
        )
        .toList();
    return Column(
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
                onChanged: _rename,
              ),
              TextFieldRow(
                label: l10n.engineCommand,
                value: engine.command,
                onChanged: (v) {
                  engine.command = v;
                  _app.save();
                },
                actionLabel: l10n.choose,
                onAction: _pickExecutable,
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
              ChoiceRow(
                label: l10n.engineProtocol,
                value: engine.xboard ? 'xboard' : 'UCI',
                choices: const ['UCI', 'xboard'],
                onChanged: (v) {
                  final protocol = v == 'xboard' ? 'xboard' : 'uci';
                  if (protocol == engine.protocol) return;
                  // the other protocol advertises other options: read them again
                  setState(() {
                    engine.protocol = protocol;
                    engine.advertised = [];
                  });
                  _app.save();
                },
              ),
              if (engine.xboard)
                TextFieldRow(
                  label: l10n.engineVariant,
                  subtitle: l10n.engineVariantHint,
                  value: engine.variant,
                  placeholder: 'akhara17sides',
                  onChanged: (v) {
                    engine.variant = v.trim();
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
          builder: (buttonContext) => MenuButton(
            _probing
                ? l10n.readingOptions
                : engine.advertised.isEmpty
                ? l10n.readOptions
                : l10n.readOptionsAgain,
            fontSize: AppConstants.gameActionButtonFontSize,
            leading: _probing
                ? const CupertinoActivityIndicator()
                : AppIcons.styledOpenFolder(size: 28, iconSize: 18),
            backgroundColor: theme.panelBackground,
            borderColor: theme.panelBorder,
            onPressed: _probing || engine.command.isEmpty
                ? null
                : () => _probe(buttonContext),
          ),
        ),
        if (uci.isNotEmpty) ...[
          const SizedBox(height: AppConstants.sectionGapL),
          SettingsSection(
            title: engine.xboard ? l10n.options : l10n.uciOptions,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SettingsRowFrame(
                  child: SettingsRowLabel(l10n.uciOptionsHint, dimmed: true),
                ),
                for (final (i, option) in uci.indexed)
                  _option(option, last: i == uci.length - 1),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _option(EngineOption option, {required bool last}) {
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
