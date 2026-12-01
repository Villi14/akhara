// The running (or last) tournament in Maharajah_ui's TournamentView layout
// (tournament_view.dart): the board on the left, the side panel on the right -
// summary (status, which game is shown), standings, SPRT, finished games, the
// playback bar (TournamentPlaybackBar), the clocks (Timers / TimerWidget), the
// move history (MoveList), Stop and Save PGN.

import 'dart:io';
import 'dart:math';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:file_selector/file_selector.dart';
import 'package:provider/provider.dart';

import '../core/live_tournament.dart';
import '../core/protocol.dart';
import '../l10n/app_localizations.dart';
import '../logic/platform_support.dart';
import '../model/app_colors.dart';
import '../model/app_constants.dart';
import '../model/app_model.dart';
import '../model/app_themes.dart';
import 'components/board/fen_board.dart';
import 'components/chess_view/chess_view_history_controls.dart';
import 'components/live_view/ticking.dart';
import 'components/shared/app_icons.dart';
import 'components/shared/background_glows.dart';
import 'components/shared/bottom_padding.dart';
import 'components/shared/compact_layout.dart';
import 'components/shared/game_segmented_control.dart';
import 'components/shared/game_style.dart';
import 'components/shared/panel_shadow.dart';
import 'components/shared/rounded_button.dart';
import 'components/shared/screen_header.dart';
import 'components/shared/status_overlay.dart';
import 'components/tournament_view/tournament_widgets.dart';

class LiveView extends StatefulWidget {
  const LiveView({super.key});

  @override
  State<LiveView> createState() => _LiveViewState();
}

class _LiveViewState extends State<LiveView> {
  // Maharajah_ui's TournamentView sizes.
  static const double _compactPanelPadding = 12;
  static const double _compactCardTitleSize = 16;
  static const double _compactBodySize = 14;

  /// The game on the board; null follows the lowest running game.
  int? _shownGame;

  /// The position on the board while one is looked back at: how many moves of
  /// game [_browsedGame] are played on it. Null follows the game.
  int? _ply;
  int? _browsedGame;

  /// How many moves of [game] the board shows.
  int _position(LiveGame game) {
    final ply = _browsedGame == game.number ? _ply : null;
    return ply == null ? game.moves.length : min(ply, game.moves.length);
  }

  /// Whether the board stays on a position of [game] instead of following it.
  bool _browsing(LiveGame game) => _browsedGame == game.number && _ply != null;

  void _showPly(LiveGame game, int? ply) => setState(() {
    _browsedGame = game.number;
    _ply = ply;
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final appModel = context.watch<AppModel>();
    final theme = appModel.theme;
    final live = appModel.live;
    return Stack(
      children: [
        Positioned.fill(child: BackgroundGlows(theme: theme)),
        Padding(
          padding: EdgeInsets.fromLTRB(
            useWideLayout(context)
                ? AppConstants.pagePadding
                : AppConstants.pageHorizontalPadding,
            useWideLayout(context)
                ? AppConstants.screenTopPaddingDesktop
                : AppConstants.screenTopPaddingMobile,
            useWideLayout(context)
                ? AppConstants.pagePadding
                : AppConstants.pageHorizontalPadding,
            AppConstants.pagePadding,
          ),
          child: live == null
              ? _empty(context, l10n.liveGames, l10n.noTournamentYet)
              : ListenableBuilder(
                  listenable: live,
                  builder: (context, _) => _layout(context, appModel, live),
                ),
        ),
      ],
    );
  }

  Widget _empty(BuildContext context, String title, String text) {
    final desktop = useWideLayout(context);
    final theme = context.read<AppModel>().theme;
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppConstants.editorDesktopMaxWidth,
          ),
          child: Column(
            children: [
              ScreenHeader(
                title: title,
                onBack: () => Navigator.pop(context),
                desktop: desktop,
                showSettings: false,
              ),
              Expanded(
                child: Center(
                  child: Text(
                    text,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: theme.mutedText, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The games in progress; once none is, the last finished one.
  List<LiveGame> _boards(LiveTournament live) => live.running.values.isNotEmpty
      ? (live.running.values.toList()
          ..sort((a, b) => a.number.compareTo(b.number)))
      : [?live.finished.lastOrNull];

  Widget _layout(BuildContext context, AppModel appModel, LiveTournament live) {
    final l10n = AppLocalizations.of(context)!;
    final boards = _boards(live);
    final shown =
        boards.where((g) => g.number == _shownGame).firstOrNull ??
        boards.firstOrNull;
    final position = shown == null ? 0 : _position(shown);
    final lastPlayed = position == 0 ? null : shown!.moves[position - 1];
    final board = shown == null
        ? const SizedBox.shrink()
        : FenBoard(
            fen: shown.fenAt(position),
            lastMove: lastPlayed?.uci,
            inCheck: lastPlayed?.givesCheck ?? false,
            theme: appModel.boardTheme,
          );

    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = MediaQuery.textScalerOf(context).scale(1.0);
        if (!useWideLayout(context)) {
          return ShadowRoom(
            child: SingleChildScrollView(
              clipBehavior: Clip.none,
              child: Column(
                children: [
                  ScreenHeader(
                    title: l10n.liveGames,
                    onBack: () => Navigator.pop(context),
                    desktop: false,
                  ),
                  SizedBox(height: AppConstants.screenHeaderContentGap * scale),
                  board,
                  SizedBox(
                    height: AppConstants.tournamentMobileSectionGap * scale,
                  ),
                  _sidePanel(
                    context,
                    appModel,
                    live,
                    boards,
                    shown,
                    scrollable: false,
                  ),
                  const BottomPadding(),
                ],
              ),
            ),
          );
        }

        final desktopContentWidth = min(
          constraints.maxWidth,
          AppConstants.editorDesktopMaxWidth,
        );
        const sidebarWidth = AppConstants.editorDesktopSidebarWidth - 24;
        final boardAreaWidth =
            desktopContentWidth - sidebarWidth - AppConstants.sectionGapXL;
        final maxBoardHeight =
            constraints.maxHeight -
            AppConstants.desktopBoardTopPadding -
            (AppConstants.desktopBoardHeaderHeight * scale) -
            (AppConstants.desktopBoardHeaderGap * scale);
        final boardSize = min(
          AppConstants.editorDesktopBoardMaxWidth,
          min(boardAreaWidth, maxBoardHeight),
        );

        return SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppConstants.editorDesktopMaxWidth,
              ),
              child: SizedBox(
                width: desktopContentWidth,
                height: constraints.maxHeight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ScreenHeader(
                      title: l10n.liveGames,
                      onBack: () => Navigator.pop(context),
                      desktop: true,
                      desktopTitleWidth: boardSize,
                    ),
                    SizedBox(
                      height: AppConstants.screenHeaderContentGap * scale,
                    ),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: boardSize,
                            height: boardSize,
                            child: board,
                          ),
                          const SizedBox(width: AppConstants.sectionGapXL),
                          SizedBox(
                            width: sidebarWidth,
                            height: boardSize,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: _sidePanel(
                                    context,
                                    appModel,
                                    live,
                                    boards,
                                    shown,
                                    scrollable: true,
                                  ),
                                ),
                                const BottomPadding(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _sidePanel(
    BuildContext context,
    AppModel appModel,
    LiveTournament live,
    List<LiveGame> boards,
    LiveGame? shown, {
    required bool scrollable,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final children = [
      _summaryPanel(context, appModel, live, boards, shown),
      const SizedBox(height: AppConstants.sectionGapM),
      _StandingsCard(
        live: live,
        titleSize: _compactCardTitleSize,
        bodySize: _compactBodySize,
      ),
      if (live.sprt case final sprt?) ...[
        const SizedBox(height: AppConstants.sectionGapM),
        _SprtCard(
          sprt: sprt,
          titleSize: _compactCardTitleSize,
          bodySize: _compactBodySize,
        ),
      ],
      if (live.finished.isNotEmpty) ...[
        const SizedBox(height: AppConstants.sectionGapM),
        TournamentResultsCompactCard(
          title: l10n.finishedGames,
          stats: [
            for (final g in live.finished.reversed)
              '#${g.number}  ${g.finished!.result}  ${g.white} – ${g.black}',
          ],
          titleSize: _compactCardTitleSize,
          bodySize: 12,
        ),
      ],
      if (shown != null) ...[
        const SizedBox(height: AppConstants.sectionGapM),
        _playbackBar(shown),
        const SizedBox(height: AppConstants.sectionGapM),
        _Clocks(game: shown, clock: live.clock),
        const SizedBox(height: AppConstants.sectionGapS),
        MoveHistorySectionHeader(theme: appModel.theme),
        const SizedBox(height: AppConstants.sectionGapS),
        SizedBox(
          height: 220,
          child: _LiveMoveList(
            game: shown,
            position: _position(shown),
            browsing: _browsing(shown),
          ),
        ),
      ],
      const SizedBox(height: AppConstants.sectionGapM),
      _LiveButtons(appModel: appModel, live: live),
    ];

    if (scrollable) {
      return ShadowRoom(
        child: ListView(
          clipBehavior: Clip.none,
          padding: const EdgeInsets.only(bottom: AppConstants.sectionGapS),
          children: children,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }

  Widget _summaryPanel(
    BuildContext context,
    AppModel appModel,
    LiveTournament live,
    List<LiveGame> boards,
    LiveGame? shown,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final theme = appModel.theme;
    final status = live.done
        ? (live.cancelled
              ? l10n.statusStopped
              : live.error != null
              ? l10n.statusFailed
              : l10n.statusFinished)
        : appModel.running
        ? l10n.statusRunning
        : l10n.statusStarting;
    final total = live.totalGames == 0 ? '?' : '${live.totalGames}';
    final last = shown?.moves.lastOrNull;
    final finished = shown?.finished;
    final bodyStyle = TextStyle(
      color: theme.mutedText,
      fontSize: _compactBodySize,
    );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _tournamentSurface(theme, theme.panelBackground),
        borderRadius: BorderRadius.circular(AppConstants.editorPanelRadius),
        border: Border.all(
          color: theme.panelEdge,
          width: AppConstants.adaptivePanelBorderWidth(context),
        ),
        boxShadow: panelShadows,
      ),
      padding: const EdgeInsets.all(_compactPanelPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$status · ${l10n.gamesProgress(live.finished.length, total)}',
            style: bodyStyle,
          ),
          if (live.seed != null)
            Text(l10n.seedValue(live.seed!), style: bodyStyle),
          if (boards.length > 1) ...[
            const SizedBox(height: AppConstants.sectionGapS),
            TournamentSegmentedControl<int>(
              groupValue: shown!.number,
              options: [for (final g in boards) g.number],
              labelBuilder: (n) => '#$n',
              fontSize: _compactBodySize,
              onValueChanged: (n) => setState(() {
                _shownGame = n;
                _ply = null;
              }),
            ),
          ],
          if (shown != null) ...[
            const SizedBox(height: AppConstants.sectionGapS),
            Text(
              l10n.gameAndRound(shown.number, shown.round),
              style: TextStyle(
                color: theme.foreground,
                fontSize: _compactBodySize,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              finished != null
                  ? '${finished.result} · ${finished.reason}'
                        '${finished.detail.isEmpty ? '' : ': ${finished.detail}'}'
                  : last == null
                  ? l10n.startPosition
                  : l10n.moveInfo(
                      (shown.moves.length + 1) ~/ 2,
                      last.san,
                      last.timeMs,
                    ),
              style: bodyStyle,
            ),
          ],
          if (live.error != null) ...[
            const SizedBox(height: AppConstants.sectionGapS),
            Text(
              live.error!,
              style: const TextStyle(
                color: AppColors.engineUnavailable,
                fontSize: _compactBodySize,
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Maharajah_ui's TournamentPlaybackBar over the moves of the game on the
  /// board, the way its in-game history strip steps through a game: to the
  /// start, a move back, pause / follow, a move on, back to the game as it
  /// stands. Pause keeps the board on the position while the game goes on;
  /// play follows it again.
  Widget _playbackBar(LiveGame game) {
    final position = _position(game);
    final end = game.moves.length;
    final browsing = _browsing(game);
    final gameOver = game.finished != null;
    final paused = browsing && !gameOver;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        children: [
          Expanded(
            child: PlaybackTile(
              iconBuilder: AppIcons.navFirst,
              accent: kPlaybackNavAccent,
              onPressed: position > 0 ? () => _showPly(game, 0) : null,
            ),
          ),
          const SizedBox(width: AppConstants.sectionGapS),
          Expanded(
            child: PlaybackTile(
              iconBuilder: AppIcons.navPrevious,
              accent: kPlaybackNavAccent,
              onPressed: position > 0
                  ? () => _showPly(game, position - 1)
                  : null,
            ),
          ),
          const SizedBox(width: AppConstants.sectionGapS),
          Expanded(
            child: PlaybackTile(
              iconBuilder: paused ? AppIcons.play : AppIcons.pause,
              accent: paused ? kPlaybackPlayAccent : kPlaybackPauseAccent,
              pulse: paused,
              onPressed: gameOver
                  ? null
                  : () => _showPly(game, paused ? null : position),
            ),
          ),
          const SizedBox(width: AppConstants.sectionGapS),
          Expanded(
            child: PlaybackTile(
              iconBuilder: AppIcons.navNext,
              accent: kPlaybackNavAccent,
              onPressed: position < end
                  ? () => _showPly(game, position + 1)
                  : null,
            ),
          ),
          const SizedBox(width: AppConstants.sectionGapS),
          Expanded(
            child: PlaybackTile(
              iconBuilder: AppIcons.navLast,
              accent: kPlaybackNavAccent,
              onPressed: browsing ? () => _showPly(game, null) : null,
            ),
          ),
        ],
      ),
    );
  }
}

/// TournamentView's darkened panel surface.
Color _tournamentSurface(AppTheme theme, Color base) =>
    Color.alphaBlend(theme.surfaceShade, base);

/// The two players: names and last scores over Maharajah_ui's Timers (one
/// TimerWidget per side, white first), the side to move's clock running.
class _Clocks extends StatelessWidget {
  const _Clocks({required this.game, required this.clock});

  final LiveGame game;

  /// The tournament's clock (a fixed one in the tests).
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final theme = context.select((AppModel model) => model.theme);
    return Ticking(
      builder: (context) {
        final (whiteMs, blackMs) = game.clocksAt(clock());
        Widget side(bool white) {
          final toMove = game.finished == null && game.whiteToMove == white;
          final score = game.lastScore(white: white);
          return Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: white ? AppColors.white : AppColors.black,
                        border: Border.all(color: theme.panelBorder),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      // a long name gets smaller, not cut
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          white ? game.white : game.black,
                          maxLines: 1,
                          style: TextStyle(
                            color: toMove ? theme.foreground : theme.mutedText,
                            fontSize: 13,
                            fontWeight: toMove
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    if (score != null)
                      Text(
                        score.format(),
                        style: TextStyle(color: theme.mutedText, fontSize: 12),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                SizedBox(
                  height: 40,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppConstants.timerBorderRadius,
                      ),
                      color: toMove
                          ? GamePalette.of(theme).tab
                          : theme.panelBackground,
                      border: Border.all(
                        color: theme.panelBorder,
                        width: AppConstants.adaptivePanelBorderWidth(context),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        formatClock(white ? whiteMs : blackMs),
                        style: TextStyle(
                          color: theme.foreground,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return Row(
          children: [
            side(true),
            const SizedBox(width: AppConstants.timersGap),
            side(false),
          ],
        );
      },
    );
  }
}

/// The standings in TournamentResultsCompactCard's panel: one line per
/// engine, best first.
class _StandingsCard extends StatelessWidget {
  const _StandingsCard({
    required this.live,
    required this.titleSize,
    required this.bodySize,
  });

  final LiveTournament live;
  final double titleSize;
  final double bodySize;

  static String _points(double p) =>
      p == p.roundToDouble() ? '${p.toInt()}' : p.toStringAsFixed(1);

  static String _elo(Standing s) {
    if (s.elo == null) return '–';
    final e = s.elo!.round();
    return '${e >= 0 ? '+' : ''}$e'
        '${s.margin != null ? ' ±${s.margin!.round()}' : ''}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.select((AppModel model) => model.theme);
    final ranked = live.ranked;
    TextStyle style({bool strong = false, bool header = false}) => TextStyle(
      color: strong ? theme.foreground : theme.mutedText,
      fontSize: header ? 11 : bodySize - 1,
      fontWeight: strong || header ? FontWeight.w700 : FontWeight.w600,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    TableRow row(List<String> cells, {bool header = false}) => TableRow(
      children: [
        for (final (i, c) in cells.indexed)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
            // a long name gets smaller, not cut
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: i == 1
                  ? AlignmentDirectional.centerStart
                  : AlignmentDirectional.centerEnd,
              child: Text(
                c,
                maxLines: 1,
                textAlign: i == 1 ? TextAlign.start : TextAlign.end,
                style: style(strong: !header && i == 1, header: header),
              ),
            ),
          ),
      ],
    );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _tournamentSurface(theme, theme.panelBackground),
        borderRadius: BorderRadius.circular(AppConstants.editorPanelRadius),
        border: Border.all(
          color: theme.panelEdge,
          width: AppConstants.adaptivePanelBorderWidth(context),
        ),
        boxShadow: panelShadows,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.standings,
            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w700,
              color: theme.foreground,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          Table(
            columnWidths: const {
              0: IntrinsicColumnWidth(),
              1: FlexColumnWidth(),
              2: IntrinsicColumnWidth(),
              3: IntrinsicColumnWidth(),
              4: IntrinsicColumnWidth(),
            },
            children: [
              row([
                '#',
                l10n.engine,
                l10n.pointsShort,
                l10n.winDrawLossShort,
                'Elo',
              ], header: true),
              for (final (i, s) in ranked.indexed)
                row([
                  '${i + 1}',
                  s.name,
                  _points(s.points),
                  '${s.wins}-${s.draws}-${s.losses}',
                  _elo(s),
                ]),
            ],
          ),
        ],
      ),
    );
  }
}

/// SPRT: the log-likelihood ratio between its bounds, as a bar in the
/// segmented control's well.
class _SprtCard extends StatelessWidget {
  const _SprtCard({
    required this.sprt,
    required this.titleSize,
    required this.bodySize,
  });

  final SprtUpdated sprt;
  final double titleSize;
  final double bodySize;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.select((AppModel model) => model.theme);
    final fraction = ((sprt.llr - sprt.lower) / (sprt.upper - sprt.lower))
        .clamp(0.0, 1.0);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _tournamentSurface(theme, theme.panelBackground),
        borderRadius: BorderRadius.circular(AppConstants.editorPanelRadius),
        border: Border.all(
          color: theme.panelEdge,
          width: AppConstants.adaptivePanelBorderWidth(context),
        ),
        boxShadow: panelShadows,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'SPRT',
            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w700,
              color: theme.foreground,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 16,
            padding: const EdgeInsets.all(3),
            decoration: gameWellDecoration(context, radius: 8),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: max(fraction, 0.02),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: GamePalette.gold,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'LLR ${sprt.llr.toStringAsFixed(2)}  '
            '[${sprt.lower.toStringAsFixed(2)}, ${sprt.upper.toStringAsFixed(2)}]'
            '${sprt.decision != null ? ' · ${l10n.sprtAccepted(sprt.decision!)}' : ''}',
            style: TextStyle(
              color: theme.mutedText,
              fontSize: bodySize - 1,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// TournamentView's Restart / Exit row as Stop / Save PGN: Stop on a red
/// face like every destructive button.
class _LiveButtons extends StatelessWidget {
  const _LiveButtons({required this.appModel, required this.live});

  final AppModel appModel;
  final LiveTournament live;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = appModel.theme;
    final surfaceColor = Color.alphaBlend(
      theme.surfaceShade,
      theme.panelBackground,
    );
    final showLabels = !isPhoneViewport(context);
    return Row(
      children: [
        Expanded(
          child: RoundedButton(
            l10n.stop,
            faceColor: appModel.running ? GamePalette.danger : null,
            backgroundColor: surfaceColor,
            borderColor: theme.panelBorder,
            textColor: theme.foreground,
            menuHeight: true,
            fontSize: AppConstants.gameActionButtonFontSize,
            leading: AppIcons.styledExit(size: 28, iconSize: 18),
            showLabel: showLabels,
            onPressed: appModel.running ? appModel.stop : null,
          ),
        ),
        const SizedBox(width: AppConstants.sectionGapS),
        Expanded(
          child: Builder(
            builder: (buttonContext) => RoundedButton(
              l10n.savePgn,
              backgroundColor: surfaceColor,
              borderColor: theme.panelBorder,
              textColor: theme.foreground,
              menuHeight: true,
              fontSize: AppConstants.gameActionButtonFontSize,
              leading: AppIcons.styledSavedGames(size: 28, iconSize: 18),
              showLabel: showLabels,
              onPressed: live.finished.isEmpty
                  ? null
                  : () async {
                      final location = await getSaveLocation(
                        suggestedName: 'akhara.pgn',
                      );
                      if (location == null) return;
                      try {
                        await File(location.path).writeAsString(live.pgn);
                      } catch (e) {
                        if (buttonContext.mounted) {
                          showStatusOverlay(buttonContext, '$e');
                        }
                      }
                    },
            ),
          ),
        ),
      ],
    );
  }
}

/// Maharajah_ui's MoveList (move_list.dart) for the game on the board: its
/// panel, the moves numbered as its entries are, the result after a finished
/// game. While a position is looked back at, its move is marked and the moves
/// after it are faded, as in a browsed finished game there.
class _LiveMoveList extends StatefulWidget {
  const _LiveMoveList({
    required this.game,
    required this.position,
    required this.browsing,
  });

  final LiveGame game;
  final int position;
  final bool browsing;

  @override
  State<_LiveMoveList> createState() => _LiveMoveListState();
}

class _LiveMoveListState extends State<_LiveMoveList> {
  final _scrollController = ScrollController();
  final _currentKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// "12. Nf3" for White's moves, the move alone for Black's, as Maharajah_ui
  /// lists them; a game whose start has Black to move opens with "1... e5".
  List<String> _entries() {
    final game = widget.game;
    final fields = game.startFen.split(' ');
    final blackStarts = fields.elementAtOrNull(1) == 'b';
    final firstNumber = int.tryParse(fields.elementAtOrNull(5) ?? '') ?? 1;
    return [
      for (final (i, move) in game.moves.indexed)
        if ((i + (blackStarts ? 1 : 0)).isEven)
          '${firstNumber + (i + (blackStarts ? 1 : 0)) ~/ 2}. ${move.san}'
        else if (i == 0)
          '$firstNumber... ${move.san}'
        else
          move.san,
    ];
  }

  void _scroll() {
    if (!_scrollController.hasClients) return;
    final current = _currentKey.currentContext;
    if (widget.browsing && current != null) {
      Scrollable.ensureVisible(
        current,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
      Scrollable.ensureVisible(
        current,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
      );
      return;
    }
    _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.select((AppModel model) => model.theme);
    WidgetsBinding.instance.addPostFrameCallback((_) => _scroll());
    final style = TextStyle(
      fontSize: AppConstants.gameMoveListFontSize,
      fontFamily: 'Montserrat',
      color: theme.foregroundStrong,
    );
    final entries = _entries();
    final result = widget.game.finished?.result;
    final widgets = <Widget>[
      for (final (index, entry) in entries.indexed)
        if (widget.browsing && index == widget.position - 1)
          Container(
            key: _currentKey,
            padding: const EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              color: kPlaybackPauseAccent.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: kPlaybackPauseAccent.withValues(alpha: 0.5),
              ),
            ),
            child: Text(
              entry,
              softWrap: false,
              style: style.copyWith(fontWeight: FontWeight.w700),
            ),
          )
        else if (index >= widget.position)
          Opacity(
            opacity: 0.45,
            child: Text(entry, softWrap: false, style: style),
          )
        else
          Text(entry, softWrap: false, style: style),
      if (result != null) Text(result, style: style),
    ];

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(
          Radius.circular(AppConstants.gamePanelCornerRadius),
        ),
        color: _tournamentSurface(theme, theme.panelBackground),
        boxShadow: panelShadows,
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: const BorderRadius.all(
          Radius.circular(AppConstants.gamePanelCornerRadius),
        ),
        border: Border.all(
          color: theme.panelEdge,
          width: AppConstants.adaptivePanelBorderWidth(context),
        ),
      ),
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.gameMoveListPaddingHorizontal,
              vertical: AppConstants.gameMoveListPaddingVertical,
            ),
            child: SizedBox(
              width: double.infinity,
              child: Wrap(spacing: 10, runSpacing: 6, children: widgets),
            ),
          ),
          if (entries.isEmpty && result == null)
            Positioned.fill(
              child: IgnorePointer(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      l10n.moveListEmpty,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: AppConstants.gameMoveListFontSize - 1,
                        fontFamily: 'Montserrat',
                        color: theme.mutedText.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
