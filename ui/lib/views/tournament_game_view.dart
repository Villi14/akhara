// The tournament's second step, after the engines: how the games are played -
// a ready-made mode, rounds, time control, the game, openings; adjudication, SPRT and the
// PGN file under Advanced; Start.

import 'dart:math';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:file_selector/file_selector.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_icons.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_style.dart';
import 'package:maharajah_shared_ui/views/components/shared/menu_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/status_overlay.dart';
import 'package:provider/provider.dart';

import '../core/settings.dart';
import '../l10n/app_localizations.dart';
import '../model/app_model.dart';
import 'components/shared/settings_rows.dart';
import 'components/shared/split_screen.dart';
import 'components/tournament_view/tournament_widgets.dart';
import 'live_view.dart';
import 'tournament_view.dart';

class TournamentGameView extends StatefulWidget {
  const TournamentGameView({super.key});

  @override
  State<TournamentGameView> createState() => _TournamentGameViewState();
}

class _TournamentGameViewState extends State<TournamentGameView> {
  AppModel get _app => context.read<AppModel>();
  TournamentSetup get _t => _app.settings.tournament;

  void _changed(VoidCallback change) {
    setState(change);
    _app.save();
  }

  @override
  void initState() {
    super.initState();
    _app.loadVariants();
  }

  /// What the user wants to know, as ready-made settings; none is marked while the
  /// settings are the user's own.
  Widget _modeSection(AppLocalizations l10n) {
    final mode = _t.mode;
    return SettingsSection(
      title: l10n.mode,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsRowFrame(
            showDivider: false,
            child: TournamentSegmentedControl<TournamentMode>(
              groupValue: mode,
              options: TournamentMode.values,
              fontSize: 14,
              labelBuilder: (m) => switch (m) {
                TournamentMode.quick => l10n.modeQuick,
                TournamentMode.exact => l10n.modeExact,
                TournamentMode.newVersion => l10n.modeNewVersion,
              },
              onValueChanged: (m) => _changed(() => _t.mode = m),
            ),
          ),
          SettingsRowFrame(
            showDivider: false,
            child: SettingsRowLabel(switch (mode) {
              TournamentMode.quick => l10n.modeQuickHint,
              TournamentMode.exact => l10n.modeExactHint,
              TournamentMode.newVersion => l10n.modeNewVersionHint,
              null => l10n.modeOwnHint,
            }, dimmed: true),
          ),
          // under Advanced the SPRT section has it
          if (mode == TournamentMode.newVersion && !_t.advanced)
            ..._sprtPreset(l10n),
        ],
      ),
    );
  }

  /// A rough duration, no finer than the estimate is.
  static String _duration(AppLocalizations l10n, Duration d) {
    if (d.inSeconds < 55) {
      return l10n.durationSeconds('${max(1, (d.inSeconds / 10).ceil()) * 10}');
    }
    final minutes = (d.inSeconds / 60).round();
    if (minutes < 60) return l10n.durationMinutes('$minutes');
    final tens = (minutes / 10).round() * 10;
    if (tens < 48 * 60) {
      final hours = l10n.durationHours('${tens ~/ 60}');
      return tens % 60 == 0
          ? hours
          : '$hours ${l10n.durationMinutes('${tens % 60}')}';
    }
    return l10n.durationDays('${(minutes / (24 * 60)).round()}');
  }

  /// The clock typed last, for the way back from nodes per move.
  String _clock = '10+0.1';

  /// What ends an engine's thinking: a clock, or so many nodes for every move.
  List<Widget> _limit(
    AppLocalizations l10n,
    List<EngineEntry> engines, {
    required bool showDivider,
  }) {
    final nodes = parseTimeControl(_t.tc)?.nodes ?? 0;
    return [
      SettingsRowFrame(
        showDivider: false,
        child: TournamentSegmentedControl<bool>(
          groupValue: nodes > 0,
          options: const [false, true],
          fontSize: 14,
          labelBuilder: (byNodes) =>
              byNodes ? l10n.limitNodes : l10n.limitClock,
          onValueChanged: (byNodes) => _changed(() {
            if (byNodes == nodes > 0) return;
            if (byNodes) _clock = _t.tc;
            _t.tc = byNodes ? 'nodes=100000' : _clock;
          }),
        ),
      ),
      if (nodes > 0) ...[
        NumberFieldsRow(
          showDivider: false,
          fields: [
            NumberField(
              label: l10n.limitNodes,
              value: nodes,
              min: 1,
              onChanged: (v) => _changed(() => _t.tc = 'nodes=${v.toInt()}'),
            ),
          ],
        ),
        SettingsRowFrame(
          showDivider: showDivider,
          child: SettingsRowLabel(
            l10n.limitNodesHint,
            dimmed: true,
            error: _t.nodesNeedUci(engines) ? l10n.problemNodesNeedUci : null,
          ),
        ),
      ] else
        TextFieldRow(
          label: l10n.timeControl,
          subtitle: l10n.timeControlHint,
          error: parseTimeControl(_t.tc) == null
              ? l10n.problemTimeControl
              : null,
          value: _t.tc,
          placeholder: '10+0.1',
          showDivider: showDivider,
          onChanged: (v) => _changed(() => _t.tc = v.trim()),
        ),
    ];
  }

  /// SPRT's two usual questions, and what the marked one asks.
  List<Widget> _sprtPreset(AppLocalizations l10n) => [
    SettingsRowFrame(
      showDivider: false,
      child: TournamentSegmentedControl<SprtPreset>(
        groupValue: _t.sprtPreset,
        options: SprtPreset.values,
        fontSize: 14,
        labelBuilder: (p) => switch (p) {
          SprtPreset.gain => l10n.sprtGain,
          SprtPreset.noRegression => l10n.sprtNoRegression,
        },
        onValueChanged: (p) => _changed(() => _t.sprtPreset = p),
      ),
    ),
    if (_t.sprtPreset case final preset?)
      SettingsRowFrame(
        showDivider: false,
        child: SettingsRowLabel(switch (preset) {
          SprtPreset.gain => l10n.sprtGainHint,
          SprtPreset.noRegression => l10n.sprtNoRegressionHint,
        }, dimmed: true),
      ),
  ];

  /// The Openings section: akhara's own for the game, the 17-piece armies, a file, or
  /// the start position.
  Widget _openingsSection(AppLocalizations l10n) {
    String label(OpeningsChoice c) => switch (c) {
      OpeningsChoice.start => l10n.startPosition,
      OpeningsChoice.book => l10n.openingsBuiltIn,
      OpeningsChoice.pieces17 => l10n.openingsPieces17,
      OpeningsChoice.file => l10n.openingsFile,
    };
    final choices = [
      if (_t.builtInBook != null) OpeningsChoice.book,
      if (_t.variant.isEmpty) OpeningsChoice.pieces17,
      OpeningsChoice.file,
      OpeningsChoice.start,
    ];
    // a choice this game does not have plays from the start position
    final chosen = choices.contains(_t.openings)
        ? _t.openings
        : OpeningsChoice.start;
    final played = _t.openingsArgument != null;
    return SettingsSection(
      title: l10n.openings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ChoiceRow(
            label: l10n.openings,
            value: label(chosen),
            choices: [for (final c in choices) label(c)],
            onChanged: (v) => _changed(
              () => _t.openings = choices.firstWhere((c) => label(c) == v),
            ),
          ),
          SettingsRowFrame(
            showDivider: played || chosen == OpeningsChoice.file,
            child: SettingsRowLabel(
              _t.builtInBook == null && !played
                  ? l10n.openingsNone
                  : l10n.openingsHint,
              dimmed: true,
            ),
          ),
          if (chosen == OpeningsChoice.file)
            TextFieldRow(
              label: l10n.openingsFile,
              subtitle: l10n.openingsFileHint,
              error: _t.noOpeningsFile ? l10n.problemOpeningsFile : null,
              value: _t.openingsPath,
              showDivider: played,
              onChanged: (v) => _changed(() => _t.openingsPath = v),
              actionLabel: l10n.choose,
              onAction: () async {
                final file = await openFile();
                if (file != null) {
                  _changed(() => _t.openingsPath = file.path);
                }
              },
            ),
          if (played) ...[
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
                error: _t.badSeed ? l10n.problemSeed : null,
                value: _t.seed,
                showDivider: false,
                onChanged: (v) => _changed(() => _t.seed = v.trim()),
              ),
          ],
        ],
      ),
    );
  }

  /// The Game section: Akhara's own game or a Fairy-Stockfish variant, and the
  /// variants.ini whose games join the list.
  Widget _gameSection(AppLocalizations l10n, AppModel appModel) {
    final akharaGame = l10n.akharaGame;
    final list = appModel.variants;
    final file = list?.file ?? const <String>[];
    final choices = [
      akharaGame,
      ...file,
      for (final v in list?.variants ?? const <String>[])
        if (!file.contains(v)) v,
    ];
    return SettingsSection(
      title: l10n.gameVariant,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ChoiceRow(
            label: l10n.gameVariant,
            value: _t.variant.isEmpty ? akharaGame : _t.variant,
            choices: choices,
            onChanged: (v) =>
                _changed(() => _t.variant = v == akharaGame ? '' : v),
          ),
          SettingsRowFrame(
            child: SettingsRowLabel(
              appModel.variantsError ?? l10n.variantHint,
              dimmed: true,
            ),
          ),
          TextFieldRow(
            label: l10n.variantFile,
            subtitle: l10n.variantFileHint,
            value: _t.variantFile,
            showDivider: false,
            onChanged: (v) {
              _changed(() => _t.variantFile = v.trim());
              _app.loadVariants();
            },
            actionLabel: l10n.choose,
            onAction: () async {
              final picked = await openFile();
              if (picked == null) return;
              _changed(() => _t.variantFile = picked.path);
              _app.loadVariants();
            },
          ),
        ],
      ),
    );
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
    final engines = appModel.settings.selectedEngines();
    final estimate = _t.estimate(engines);
    // bounds that keep the tournament from starting must be in sight
    final advanced = _t.advanced || _t.badSprt;

    return SplitScreen(
      title: l10n.gameSettings,
      trailing: SizedBox(
        width: 200 * desktopButtonScale(context),
        child: Builder(
          builder: (buttonContext) => RoundedButton(
            running ? l10n.liveGames : l10n.startTournament,
            height: 44 * desktopButtonScale(context),
            maxLines: 1,
            faceColor: problem == null || running ? GamePalette.gold : null,
            leading: AppIcons.styledEditorStart(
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
                ? () => _start(buttonContext)
                : null,
          ),
        ),
      ),
      left: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (problem != null || running) ...[
            SettingsRowLabel(
              running
                  ? l10n.tournamentRunning
                  : setupProblemText(l10n, problem!),
              dimmed: true,
            ),
            const SizedBox(height: AppConstants.sectionGapM),
          ],
          _modeSection(l10n),
          const SizedBox(height: AppConstants.sectionGapL),
          SettingsSection(
            title: l10n.games,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SettingsRowFrame(
                  child: SettingsRowLabel(
                    [
                      switch (_t.format) {
                        TournamentFormat.roundRobin => l10n.roundRobin,
                        TournamentFormat.gauntlet => l10n.gauntlet,
                      },
                      ...engines.map((e) => e.displayName),
                    ].join(' · '),
                    dimmed: true,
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
                ..._limit(l10n, engines, showDivider: estimate != null),
                if (estimate != null)
                  SettingsRowFrame(
                    showDivider: false,
                    child: SettingsRowLabel(
                      switch ((estimate.time, _t.sprt)) {
                        (null, true) => l10n.estimateGamesUpTo(
                          '${estimate.games}',
                        ),
                        (null, false) => l10n.estimateGames(
                          '${estimate.games}',
                        ),
                        (final time?, true) => l10n.estimateUpTo(
                          '${estimate.games}',
                          _duration(l10n, time),
                        ),
                        (final time?, false) => l10n.estimate(
                          '${estimate.games}',
                          _duration(l10n, time),
                        ),
                      },
                      dimmed: true,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.sectionGapL),
          _gameSection(l10n, appModel),
        ],
      ),
      right: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _openingsSection(l10n),
          const SizedBox(height: AppConstants.sectionGapL),
          SettingsSection(
            title: l10n.advanced,
            child: ThemedToggleRow(
              label: l10n.advanced,
              subtitle: l10n.advancedHint,
              value: advanced,
              showDivider: false,
              onChanged: (v) => _changed(() => _t.advanced = v),
            ),
          ),
          if (advanced) ...[
            const SizedBox(height: AppConstants.sectionGapL),
            SettingsSection(
              title: l10n.options,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFieldRow(
                    label: l10n.event,
                    value: _t.event,
                    onChanged: (v) => _changed(() => _t.event = v),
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
              title: l10n.adjudication,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SettingsRowFrame(
                    child: SettingsRowLabel(
                      l10n.adjudicationHint,
                      dimmed: true,
                    ),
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
                        onChanged: (v) =>
                            _changed(() => _t.maxMoves = v.toInt()),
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
                  if (_t.sprt) ...[
                    ..._sprtPreset(l10n),
                    if (_t.badSprt)
                      SettingsRowFrame(
                        showDivider: false,
                        child: SettingsRowLabel(
                          l10n.sprt,
                          error: l10n.problemSprtBounds,
                        ),
                      ),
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
        ],
      ),
    );
  }
}
