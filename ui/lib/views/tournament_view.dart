// The tournament's first step: who plays - the format and the engines in
// play order, each with its settings beside the list (EngineEditor); Next
// leads to how the games are played (TournamentGameView).

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_icons.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_style.dart';
import 'package:maharajah_shared_ui/views/components/shared/menu_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/selectable_card.dart';
import 'package:provider/provider.dart';

import '../core/app_controller.dart';
import '../core/settings.dart';
import '../l10n/app_localizations.dart';
import '../model/app_model.dart';
import 'components/engines_view/engine_editor.dart';
import 'components/shared/settings_rows.dart';
import 'components/live_view/game_ending.dart';
import 'components/shared/split_screen.dart';
import 'components/tournament_view/tournament_widgets.dart';
import 'live_view.dart';
import 'tournament_game_view.dart';

/// The words for a reason the tournament cannot start.
String setupProblemText(AppLocalizations l10n, SetupProblem problem) =>
    switch (problem) {
      SetupProblem.noAkhara => l10n.problemNoAkhara,
      SetupProblem.tooFewEngines => l10n.problemTooFewEngines,
      SetupProblem.sameName => l10n.problemSameName,
      SetupProblem.mixedProtocols => l10n.problemMixedProtocols,
      SetupProblem.sprtNeedsTwo => l10n.problemSprtNeedsTwo,
      SetupProblem.engineTimeControl => l10n.problemEngineTimeControl,
      SetupProblem.timeControl => l10n.problemTimeControl,
      SetupProblem.nodesNeedUci => l10n.problemNodesNeedUci,
      SetupProblem.seed => l10n.problemSeed,
      SetupProblem.openingsFile => l10n.problemOpeningsFile,
      SetupProblem.sprtBounds => l10n.problemSprtBounds,
    };

class TournamentView extends StatefulWidget {
  const TournamentView({super.key});

  @override
  State<TournamentView> createState() => _TournamentViewState();
}

class _TournamentViewState extends State<TournamentView> {
  /// The engine whose settings show beside the list.
  EngineEntry? _editing;

  AppModel get _app => context.read<AppModel>();
  TournamentSetup get _t => _app.settings.tournament;

  void _changed(VoidCallback change) {
    setState(change);
    _app.save();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final appModel = context.watch<AppModel>();
    final theme = appModel.theme;
    final problem = appModel.checkEngines();
    final running = appModel.running;
    final editing = appModel.settings.engines.contains(_editing)
        ? _editing
        : null;

    return SplitScreen(
      title: l10n.tournament,
      trailing: SizedBox(
        width: 200 * desktopButtonScale(context),
        child: RoundedButton(
          running ? l10n.liveGames : l10n.next,
          height: 44 * desktopButtonScale(context),
          maxLines: 1,
          faceColor: problem == null || running ? GamePalette.gold : null,
          leading: running
              ? AppIcons.styledEditorStart(
                  size: 30 * desktopButtonScale(context),
                  iconSize: 18 * desktopButtonScale(context),
                )
              : AppIcons.styledEditorContinue(
                  size: 30 * desktopButtonScale(context),
                  iconSize: 18 * desktopButtonScale(context),
                ),
          leadingGap: 7,
          horizontalPadding: 10,
          padVertically: false,
          backgroundColor: theme.panelBackground,
          borderColor: theme.panelBorder,
          onPressed: running
              ? () => Navigator.push(
                  context,
                  CupertinoPageRoute(builder: (context) => const LiveView()),
                )
              : problem == null
              ? () => Navigator.push(
                  context,
                  CupertinoPageRoute(
                    builder: (context) => const TournamentGameView(),
                  ),
                )
              : null,
        ),
      ),
      left: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsSection(
            title: l10n.format,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SettingsRowFrame(
                  child: TournamentSegmentedControl<TournamentFormat>(
                    groupValue: _t.format,
                    options: TournamentFormat.values,
                    fontSize: 14,
                    labelBuilder: (f) => switch (f) {
                      TournamentFormat.roundRobin => l10n.roundRobin,
                      TournamentFormat.gauntlet => l10n.gauntlet,
                    },
                    onValueChanged: (f) => _changed(() => _t.format = f),
                  ),
                ),
                SettingsRowFrame(
                  showDivider: false,
                  child: SettingsRowLabel(switch (_t.format) {
                    TournamentFormat.roundRobin => l10n.roundRobinHint,
                    TournamentFormat.gauntlet => l10n.gauntletHint,
                  }, dimmed: true),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.sectionGapL),
          SettingsSection(
            title: l10n.playingEngines,
            child: _EnginePicker(
              onChanged: _changed,
              onSettings: (e) => setState(() => _editing = e),
              onDuplicate: (e) => _changed(
                () => _editing = _app.settings.duplicateEngine(e, play: true),
              ),
            ),
          ),
          if (problem != null || running) ...[
            const SizedBox(height: AppConstants.sectionGapM),
            SettingsRowLabel(
              running
                  ? l10n.tournamentRunning
                  : setupProblemText(l10n, problem!),
              dimmed: true,
            ),
          ],
        ],
      ),
      right: editing == null
          ? SettingsSection(
              title: l10n.engine,
              child: SettingsRowLabel(l10n.engineSettingsHint, dimmed: true),
            )
          : EngineEditor(key: ObjectKey(editing), engine: editing),
    );
  }
}

/// The engines as saved-game cards: a tap adds one to the tournament or takes
/// it out; a playing engine shows its place, and the arrow moves it earlier.
/// The gear opens an engine's settings, the copy button makes a second one.
class _EnginePicker extends StatelessWidget {
  const _EnginePicker({
    required this.onChanged,
    required this.onSettings,
    required this.onDuplicate,
  });

  final void Function(VoidCallback change) onChanged;
  final ValueChanged<EngineEntry> onSettings;
  final ValueChanged<EngineEntry> onDuplicate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final appModel = context.watch<AppModel>();
    final theme = appModel.theme;
    final settings = appModel.settings;
    final t = settings.tournament;
    final selected = t.selected
        .where((n) => settings.engines.any((e) => e.name == n))
        .toList();
    if (settings.engines.isEmpty) {
      return SettingsRowLabel(l10n.noEnginesForTournament, dimmed: true);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsRowFrame(
          child: SettingsRowLabel(l10n.playingEnginesHint, dimmed: true),
        ),
        const SizedBox(height: AppConstants.sectionGapS),
        for (final (i, e) in settings.engines.indexed) ...[
          if (i > 0) const SizedBox(height: AppConstants.sectionGapS),
          Builder(
            builder: (context) {
              final place = selected.indexOf(e.name);
              final playing = place >= 0;
              return SelectableCard(
                theme: theme,
                selected: playing,
                onTap: () => onChanged(() {
                  t.selected.removeWhere(
                    (n) => !settings.engines.any((x) => x.name == n),
                  );
                  if (playing) {
                    t.selected.remove(e.name);
                  } else {
                    t.selected.add(e.name);
                  }
                }),
                actions: [
                  if (playing && place > 0)
                    CardActionButton(
                      onPressed: () => onChanged(() {
                        final at = t.selected.indexOf(e.name);
                        t.selected.insert(at - 1, t.selected.removeAt(at));
                      }),
                      icon: Icon(
                        CupertinoIcons.arrow_up,
                        color: theme.selectedGold,
                        size: 22,
                      ),
                    ),
                  CardActionButton(
                    onPressed: () => onSettings(e),
                    icon: AppIcons.styledSettings(size: 34, iconSize: 18),
                  ),
                  CardActionButton(
                    onPressed: () => onDuplicate(e),
                    icon: AppIcons.styledCopy(size: 34, iconSize: 18),
                  ),
                ],
                child: Row(
                  children: [
                    SizedBox(
                      width: 28,
                      child: Text(
                        playing ? '${place + 1}' : '–',
                        style: TextStyle(
                          color: SelectableCard.textColor(
                            theme,
                            playing,
                            fallback: theme.mutedText,
                          ),
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            e.displayName,
                            style: TextStyle(
                              color: SelectableCard.textColor(
                                theme,
                                playing,
                                fallback: theme.foreground,
                              ),
                              fontSize: 17,
                              fontWeight: playing
                                  ? FontWeight.w800
                                  : FontWeight.w700,
                            ),
                          ),
                          if (e.tc.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              l10n.ownTimeControlValue(
                                timeControlText(l10n, e.tc),
                              ),
                              style: TextStyle(
                                color: SelectableCard.textColor(
                                  theme,
                                  playing,
                                  alpha: 0.8,
                                  fallback: theme.mutedText,
                                ),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ],
    );
  }
}
