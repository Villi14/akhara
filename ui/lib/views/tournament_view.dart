// Tournament setup in Settings-style panels: which engines play (in order),
// format, time control, openings, adjudication, SPRT, PGN file; Start.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:file_selector/file_selector.dart';
import 'package:provider/provider.dart';

import '../core/app_controller.dart';
import '../core/settings.dart';
import '../l10n/app_localizations.dart';
import '../model/app_constants.dart';
import '../model/app_model.dart';
import 'components/shared/app_icons.dart';
import 'components/shared/game_style.dart';
import 'components/shared/rounded_button.dart';
import 'components/shared/selectable_card.dart';
import 'components/shared/settings_rows.dart';
import 'components/shared/split_screen.dart';
import 'components/shared/status_overlay.dart';
import 'components/tournament_view/tournament_widgets.dart';
import 'live_view.dart';

/// The words for a reason the tournament cannot start.
String setupProblemText(AppLocalizations l10n, SetupProblem problem) =>
    switch (problem) {
      SetupProblem.noAkhara => l10n.problemNoAkhara,
      SetupProblem.tooFewEngines => l10n.problemTooFewEngines,
      SetupProblem.sameName => l10n.problemSameName,
      SetupProblem.sprtNeedsTwo => l10n.problemSprtNeedsTwo,
    };

class TournamentView extends StatefulWidget {
  const TournamentView({super.key});

  @override
  State<TournamentView> createState() => _TournamentViewState();
}

class _TournamentViewState extends State<TournamentView> {
  AppModel get _app => context.read<AppModel>();
  TournamentSetup get _t => _app.settings.tournament;

  void _changed(VoidCallback change) {
    setState(change);
    _app.save();
  }

  Future<void> _start(BuildContext buttonContext) async {
    try {
      await _app.start();
      if (!mounted) return;
      Navigator.push(
        context,
        CupertinoPageRoute(builder: (context) => const LiveView()),
      );
    } catch (e) {
      if (buttonContext.mounted) showStatusOverlay(buttonContext, '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final appModel = context.watch<AppModel>();
    final theme = appModel.theme;
    final problem = appModel.checkSetup();
    final running = appModel.running;

    return SplitScreen(
      title: l10n.tournament,
      trailing: SizedBox(
        width: 200,
        child: Builder(
          builder: (buttonContext) => RoundedButton(
            running ? l10n.liveGames : l10n.startTournament,
            height: 44,
            maxLines: 1,
            faceColor: problem == null || running ? GamePalette.gold : null,
            leading: AppIcons.styledEditorStart(size: 30, iconSize: 18),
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
                ? () => _start(buttonContext)
                : null,
          ),
        ),
      ),
      left: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsSection(
            title: l10n.playingEngines,
            child: _EnginePicker(onChanged: _changed),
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
      right: Column(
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
                NumberFieldsRow(
                  fields: [
                    NumberField(
                      label: l10n.rounds,
                      value: _t.rounds,
                      min: 1,
                      onChanged: (v) => _changed(() => _t.rounds = v.toInt()),
                    ),
                    NumberField(
                      label: l10n.gamesAtOnce,
                      value: _t.concurrency,
                      min: 1,
                      onChanged: (v) =>
                          _changed(() => _t.concurrency = v.toInt()),
                    ),
                  ],
                ),
                TextFieldRow(
                  label: l10n.event,
                  value: _t.event,
                  showDivider: false,
                  onChanged: (v) => _changed(() => _t.event = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.sectionGapL),
          SettingsSection(
            title: l10n.time,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFieldRow(
                  label: l10n.timeControl,
                  subtitle: l10n.timeControlHint,
                  value: _t.tc,
                  placeholder: '10+0.1',
                  onChanged: (v) => _changed(() => _t.tc = v.trim()),
                ),
                NumberFieldsRow(
                  showDivider: false,
                  fields: [
                    NumberField(
                      label: l10n.timeMargin,
                      value: _t.timeMarginMs,
                      onChanged: (v) =>
                          _changed(() => _t.timeMarginMs = v.toInt()),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.sectionGapL),
          SettingsSection(
            title: l10n.openings,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFieldRow(
                  label: l10n.openingsFile,
                  subtitle: l10n.openingsFileHint,
                  value: _t.openingsPath,
                  onChanged: (v) => _changed(() => _t.openingsPath = v),
                  actionLabel: l10n.choose,
                  onAction: () async {
                    final file = await openFile();
                    if (file != null) {
                      _changed(() => _t.openingsPath = file.path);
                    }
                  },
                ),
                ThemedToggleRow(
                  label: l10n.randomOrder,
                  subtitle: l10n.randomOrderSubtitle,
                  value: _t.randomOpenings,
                  showDivider: _t.randomOpenings,
                  onChanged: (v) => _changed(() => _t.randomOpenings = v),
                ),
                if (_t.randomOpenings)
                  TextFieldRow(
                    label: l10n.seed,
                    subtitle: l10n.seedHint,
                    value: _t.seed,
                    showDivider: false,
                    onChanged: (v) => _changed(() => _t.seed = v.trim()),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.sectionGapL),
          SettingsSection(
            title: l10n.adjudication,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SettingsRowFrame(
                  child: SettingsRowLabel(l10n.adjudicationHint, dimmed: true),
                ),
                NumberFieldsRow(
                  fields: [
                    NumberField(
                      label: l10n.drawFromMove,
                      value: _t.drawMoveNumber,
                      onChanged: (v) =>
                          _changed(() => _t.drawMoveNumber = v.toInt()),
                    ),
                    NumberField(
                      label: l10n.drawMoves,
                      value: _t.drawMoveCount,
                      onChanged: (v) =>
                          _changed(() => _t.drawMoveCount = v.toInt()),
                    ),
                    NumberField(
                      label: l10n.drawScore,
                      value: _t.drawScore,
                      onChanged: (v) =>
                          _changed(() => _t.drawScore = v.toInt()),
                    ),
                  ],
                ),
                NumberFieldsRow(
                  showDivider: false,
                  fields: [
                    NumberField(
                      label: l10n.resignMoves,
                      value: _t.resignMoveCount,
                      onChanged: (v) =>
                          _changed(() => _t.resignMoveCount = v.toInt()),
                    ),
                    NumberField(
                      label: l10n.resignScore,
                      value: _t.resignScore,
                      onChanged: (v) =>
                          _changed(() => _t.resignScore = v.toInt()),
                    ),
                    NumberField(
                      label: l10n.maxMoves,
                      value: _t.maxMoves,
                      onChanged: (v) => _changed(() => _t.maxMoves = v.toInt()),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.sectionGapL),
          SettingsSection(
            title: l10n.sprt,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ThemedToggleRow(
                  label: l10n.sprt,
                  subtitle: l10n.sprtSubtitle,
                  value: _t.sprt,
                  showDivider: _t.sprt,
                  onChanged: (v) => _changed(() => _t.sprt = v),
                ),
                if (_t.sprt)
                  NumberFieldsRow(
                    showDivider: false,
                    fields: [
                      NumberField(
                        label: 'elo0',
                        value: _t.sprtElo0,
                        decimal: true,
                        min: -1000,
                        onChanged: (v) =>
                            _changed(() => _t.sprtElo0 = v.toDouble()),
                      ),
                      NumberField(
                        label: 'elo1',
                        value: _t.sprtElo1,
                        decimal: true,
                        min: -1000,
                        onChanged: (v) =>
                            _changed(() => _t.sprtElo1 = v.toDouble()),
                      ),
                      NumberField(
                        label: 'alpha',
                        value: _t.sprtAlpha,
                        decimal: true,
                        onChanged: (v) =>
                            _changed(() => _t.sprtAlpha = v.toDouble()),
                      ),
                      NumberField(
                        label: 'beta',
                        value: _t.sprtBeta,
                        decimal: true,
                        onChanged: (v) =>
                            _changed(() => _t.sprtBeta = v.toDouble()),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.sectionGapL),
          SettingsSection(
            title: 'PGN',
            child: TextFieldRow(
              label: l10n.pgnFile,
              subtitle: l10n.pgnFileHint,
              value: _t.pgnPath,
              showDivider: false,
              onChanged: (v) => _changed(() => _t.pgnPath = v),
              actionLabel: l10n.choose,
              onAction: () async {
                final location = await getSaveLocation(
                  suggestedName: 'akhara.pgn',
                );
                if (location != null) {
                  _changed(() => _t.pgnPath = location.path);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// The engines as saved-game cards: a tap adds one to the tournament or takes
/// it out; a playing engine shows its place, and the arrow moves it earlier.
class _EnginePicker extends StatelessWidget {
  const _EnginePicker({required this.onChanged});

  final void Function(VoidCallback change) onChanged;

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
                              l10n.ownTimeControlValue(e.tc),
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
