// The running (or last) tournament in Maharajah_ui's TournamentView panels
// (tournament_view.dart). Left of the board the tournament: status,
// standings, SPRT, Stop and Save PGN. Right of it the game on the board: which
// game, the clocks (Timers / TimerWidget), the playback bar
// (TournamentPlaybackBar), the move history (MoveList, its evaluation graph
// over the moves). Along the bottom every game, running and finished: a tap
// shows one on the board.

import 'dart:io';
import 'dart:math';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/services.dart';
import 'package:maharajah_shared_ui/logic/platform_support.dart';
import 'package:maharajah_shared_ui/model/app_colors.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_icons.dart';
import 'package:maharajah_shared_ui/views/components/shared/background_glows.dart';
import 'package:maharajah_shared_ui/views/components/shared/bottom_padding.dart';
import 'package:maharajah_shared_ui/views/components/shared/compact_layout.dart';
import 'package:maharajah_shared_ui/views/components/shared/eval_graph.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_segmented_control.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_style.dart';
import 'package:maharajah_shared_ui/views/components/shared/menu_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/panel_shadow.dart';
import 'package:maharajah_shared_ui/views/components/shared/screen_header.dart';
import 'package:maharajah_shared_ui/views/components/shared/status_overlay.dart';
import 'package:provider/provider.dart';

import '../core/live_tournament.dart';
import '../core/protocol.dart';
import '../l10n/app_localizations.dart';
import '../model/app_model.dart';
import '../model/live_constants.dart';
import 'components/board/fen_board.dart';
import 'components/chess_view/chess_view_history_controls.dart';
import 'components/live_view/game_ending.dart';
import 'components/live_view/ticking.dart';

class LiveView extends StatefulWidget {
  const LiveView({super.key});

  @override
  State<LiveView> createState() => _LiveViewState();
}

/// [style], made smaller when [text] at that size takes more than [count]
/// lines of [width] (down to 60%; past that the text is cut).
TextStyle _fitLines(
  BuildContext context,
  String text,
  TextStyle style,
  int count,
  double width,
) {
  final full = DefaultTextStyle.of(context).style.merge(style);
  final size = full.fontSize;
  if (size == null || !width.isFinite) return style;
  bool fits(double fontSize) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: full.copyWith(fontSize: fontSize),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: count,
    )..layout(maxWidth: width);
    final over = painter.didExceedMaxLines;
    painter.dispose();
    return !over;
  }

  for (var scale = 1.0; scale > 0.6; scale -= 0.05) {
    if (fits(size * scale)) return style.copyWith(fontSize: size * scale);
  }
  return style.copyWith(fontSize: size * 0.6);
}

/// An engine's name: a long one goes on a second line, and only one that
/// [maxLines] cannot hold gets smaller.
class _EngineName extends StatelessWidget {
  const _EngineName(
    this.name, {
    required this.style,
    this.textAlign,
    this.maxLines = 2,
  });

  final String name;
  final TextStyle style;
  final TextAlign? textAlign;

  final int maxLines;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Text(
      name,
      style: _fitLines(context, name, style, maxLines, constraints.maxWidth),
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
    ),
  );
}

class _LiveViewState extends State<LiveView> {
  // Maharajah_ui's TournamentView sizes.
  static const double _compactPanelPadding = 12;
  static const double _compactCardTitleSize = 16;
  static const double _compactBodySize = 14;

  /// The game on the board; null follows the lowest running game.
  int? _shownGame;

  /// Whether [_shownGame] was picked in the finished games.
  bool _shownFinished = false;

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

  /// The game on the board: a finished one picked in the list, else the
  /// running one picked above the board, else the lowest running one.
  LiveGame? _shown(LiveTournament live, List<LiveGame> boards) {
    if (_shownFinished) {
      final picked = live.finished
          .where((g) => g.number == _shownGame)
          .firstOrNull;
      if (picked != null) return picked;
    }
    return boards.where((g) => g.number == _shownGame).firstOrNull ??
        boards.firstOrNull;
  }

  void _pick(int number, {required bool finished}) => setState(() {
    _shownGame = number;
    _shownFinished = finished;
    _ply = null;
  });

  /// The playback bar's keys: arrows step through the moves, Home and End go
  /// to the start and back to the game as it stands, Space pauses / follows.
  Map<ShortcutActivator, VoidCallback> _keys(LiveGame? game) {
    if (game == null) return const {};
    final position = _position(game);
    final end = game.moves.length;
    final paused = _browsing(game) && game.finished == null;
    return {
      const SingleActivator(LogicalKeyboardKey.arrowLeft): () {
        if (position > 0) _showPly(game, position - 1);
      },
      const SingleActivator(LogicalKeyboardKey.arrowRight): () {
        if (position < end) _showPly(game, position + 1);
      },
      const SingleActivator(LogicalKeyboardKey.home): () => _showPly(game, 0),
      const SingleActivator(LogicalKeyboardKey.end): () => _showPly(game, null),
      const SingleActivator(LogicalKeyboardKey.space): () {
        if (game.finished == null) _showPly(game, paused ? null : position);
      },
    };
  }

  Widget _layout(BuildContext context, AppModel appModel, LiveTournament live) {
    final l10n = AppLocalizations.of(context)!;
    final boards = _boards(live);
    final shown = _shown(live, boards);
    final position = shown == null ? 0 : _position(shown);
    final lastPlayed = position == 0 ? null : shown!.moves[position - 1];
    final board = shown == null
        ? const SizedBox.shrink()
        : FenBoard(
            fen: shown.fenAt(position),
            game: live.game,
            lastMove: lastPlayed?.uci,
            inCheck: lastPlayed?.givesCheck ?? false,
            theme: appModel.boardTheme,
            pieceTheme: appModel.pieceTheme,
          );
    final parts = _Parts(this, context, appModel, live, boards, shown);

    return CallbackShortcuts(
      bindings: _keys(shown),
      child: Focus(
        autofocus: true,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final scale = MediaQuery.textScalerOf(context).scale(1.0);
            if (!useWideLayout(context)) {
              return ShadowRoom(
                child: SingleChildScrollView(
                  clipBehavior: Clip.none,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ScreenHeader(
                        title: l10n.liveGames,
                        onBack: () => Navigator.pop(context),
                        desktop: false,
                      ),
                      SizedBox(
                        height: AppConstants.screenHeaderContentGap * scale,
                      ),
                      board,
                      SizedBox(
                        height: AppConstants.tournamentMobileSectionGap * scale,
                      ),
                      ...parts.combined(),
                      const SizedBox(height: AppConstants.sectionGapM),
                      _LiveButtons(appModel: appModel, live: live),
                      const BottomPadding(),
                    ],
                  ),
                ),
              );
            }

            // Four parts at every size, as an editor's window is laid out:
            // the tournament (left), the board, the game (right), the
            // finished games along the bottom filling the rest. Every part
            // grows with the window: the board (it only shows the game) takes
            // the height above the list, which keeps a quarter of it; the
            // columns split the width beside the board.
            final small = constraints.maxWidth < 1200;
            final gap = small
                ? AppConstants.sectionGapM
                : AppConstants.sectionGapXL;
            final headerHeight =
                (AppConstants.desktopBoardHeaderHeight +
                    AppConstants.screenHeaderContentGap) *
                scale;
            final height = constraints.maxHeight - headerHeight;
            final topHeight = max(
              0.0,
              height * (1 - LiveConstants.liveFinishedShare) -
                  AppConstants.sectionGapM,
            );
            final boardSize = max(
              0.0,
              min(
                topHeight,
                constraints.maxWidth -
                    2 * (LiveConstants.liveSidebarMinWidth + gap),
              ),
            );
            final side = max(
              LiveConstants.liveSidebarMinWidth,
              (constraints.maxWidth - boardSize) / 2 - gap,
            );
            final width = boardSize + 2 * (side + gap);

            Widget column(List<Widget> children) => SizedBox(
              width: side,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            );

            return SafeArea(
              child: Center(
                child: SizedBox(
                  width: width,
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
                      SizedBox(
                        height: topHeight,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // the tables, scrolling when there are many
                            // engines; under them, always in sight, where the
                            // tournament and the game on the board are, and
                            // the buttons
                            column([
                              Expanded(
                                child: _scroll([
                                  ...parts.tournament(withFinished: false),
                                ]),
                              ),
                              const SizedBox(height: AppConstants.sectionGapM),
                              ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxHeight: topHeight * 0.3,
                                ),
                                child: parts.summary(),
                              ),
                              const SizedBox(height: AppConstants.sectionGapM),
                              _LiveButtons(appModel: appModel, live: live),
                            ]),
                            SizedBox(width: gap),
                            SizedBox(
                              width: boardSize,
                              child: Align(
                                alignment: Alignment.topCenter,
                                child: SizedBox.square(
                                  dimension: boardSize,
                                  child: board,
                                ),
                              ),
                            ),
                            SizedBox(width: gap),
                            column(parts.game(expandMoves: true)),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppConstants.sectionGapM),
                      Expanded(child: parts.finishedStrip()),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  static Widget _scroll(List<Widget> children) => ShadowRoom(
    child: ListView(
      clipBehavior: Clip.none,
      padding: const EdgeInsets.only(bottom: AppConstants.sectionGapS),
      children: children,
    ),
  );

  /// The tournament's state: status, how many games are done, the seed, an
  /// error; with [shown], the picker of the running games and what the game
  /// on the board is at.
  Widget _summaryPanel(
    BuildContext context,
    AppModel appModel,
    LiveTournament live,
    List<LiveGame> boards,
    LiveGame? shown,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final theme = appModel.theme;
    final statusText = live.done
        ? (live.cancelled
              ? l10n.statusStopped
              : live.error != null
              ? l10n.statusFailed
              : l10n.statusFinished)
        : appModel.paused
        ? l10n.statusPaused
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
    // On the wide page the panel keeps one height while the tournament runs,
    // so the clocks, the playback bar and the moves under it stay in place:
    // every text keeps its lines.
    final steady = useWideLayout(context);
    final finishedText = finished == null
        ? null
        : '${finished.result} · ${gameEndingText(l10n, shown!)}';
    final cause = finished == null ? null : gameEndingCause(l10n, shown!);
    // akhara waits for an answer: on the wide page, whose panel is low, the question
    // takes the place of the game (its end is in the list below)
    final held = appModel.paused && live.warnings.any((w) => w.held);
    const alert = TextStyle(
      color: AppColors.engineUnavailable,
      fontSize: _compactBodySize,
    );
    Widget lines(String text, TextStyle style, int count) {
      if (!steady) return Text(text, style: style);
      return Stack(
        children: [
          Opacity(
            opacity: 0,
            child: Text(List.filled(count, ' ').join('\n'), style: style),
          ),
          // A text longer than its lines gets smaller, not cut: "1-0 · resign
          // adjudication: Fairy-Stockfish (Skill 0) score -1027" took three.
          LayoutBuilder(
            builder: (context, constraints) => Text(
              text,
              style: _fitLines(
                context,
                text,
                style,
                count,
                constraints.maxWidth,
              ),
              maxLines: count,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      );
    }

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
      // a long error scrolls where the height is limited
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            lines(
              '$statusText · ${l10n.gamesProgress(live.finished.length, total)}',
              bodyStyle,
              1,
            ),
            if (held)
              Text(
                l10n.warnHeld,
                style: bodyStyle.copyWith(
                  color: theme.foreground,
                  fontWeight: FontWeight.w700,
                ),
              ),
            for (final warning in live.warnings) ...[
              const SizedBox(height: AppConstants.sectionGapS),
              Text(engineWarningText(l10n, warning, live), style: alert),
            ],
            if (live.seed != null)
              lines(l10n.seedValue(live.seed!), bodyStyle, 1),
            if (shown != null && !(held && steady)) ...[
              const SizedBox(height: AppConstants.sectionGapS),
              lines(
                l10n.gameAndRound(shown.number, shown.round),
                TextStyle(
                  color: theme.foreground,
                  fontSize: _compactBodySize,
                  fontWeight: FontWeight.w700,
                ),
                1,
              ),
              lines(
                finishedText ??
                    (last == null
                        ? l10n.startPosition
                        : l10n.moveInfo(
                            (shown.moves.length + 1) ~/ 2,
                            last.san,
                            last.timeMs,
                          )),
                bodyStyle,
                2,
              ),
              if (cause != null) Text(cause, style: bodyStyle),
            ],
            if (live.error != null) ...[
              const SizedBox(height: AppConstants.sectionGapS),
              Text(live.error!, style: alert),
            ],
          ],
        ),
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

/// The live page's blocks, laid out in one column (a phone, a narrow window)
/// or in the two beside the board: the tournament and the game on the board.
class _Parts {
  _Parts(
    this.state,
    this.context,
    this.appModel,
    this.live,
    this.boards,
    this.shown,
  );

  final _LiveViewState state;
  final BuildContext context;
  final AppModel appModel;
  final LiveTournament live;
  final List<LiveGame> boards;
  final LiveGame? shown;

  static const _titleSize = _LiveViewState._compactCardTitleSize;
  static const _bodySize = _LiveViewState._compactBodySize;

  /// What the tournament and the game on the board are at, in one panel.
  Widget summary() =>
      state._summaryPanel(context, appModel, live, boards, shown);

  /// Standings with the Elo, SPRT and (unless they have their own strip) the finished
  /// games.
  List<Widget> tournament({bool withFinished = true}) => [
    _StandingsCard(live: live, titleSize: _titleSize, bodySize: _bodySize),
    if (live.sprt case final sprt?) ...[
      const SizedBox(height: AppConstants.sectionGapM),
      _SprtCard(sprt: sprt, titleSize: _titleSize, bodySize: _bodySize),
    ],
    if (withFinished &&
        (live.finished.isNotEmpty || live.running.isNotEmpty)) ...[
      const SizedBox(height: AppConstants.sectionGapM),
      _finished(grid: false),
    ],
  ];

  Widget _finished({required bool grid}) => _FinishedGamesCard(
    live: live,
    shown: shown?.number,
    titleSize: _titleSize,
    grid: grid,
    onPick: (g) => state._pick(g.number, finished: g.finished != null),
  );

  /// The finished games along the bottom of the wide page, filling its height
  /// (the room is kept while there are none yet, so the board does not jump).
  Widget finishedStrip() => _finished(grid: true);

  /// The clocks, the playback bar and the moves of the game on the board;
  /// [expandMoves] lets the moves fill the rest of the column.
  List<Widget> _board({bool expandMoves = false, bool leadingGap = true}) {
    final game = shown;
    if (game == null) return const [];
    void pick(int ply) => state._showPly(
      game,
      game.finished == null && ply == game.moves.length ? null : ply,
    );
    final moves = _LiveMoveList(
      game: game,
      position: state._position(game),
      browsing: state._browsing(game),
      onPositionChanged: pick,
    );
    return [
      if (leadingGap) const SizedBox(height: AppConstants.sectionGapM),
      _Clocks(game: game, clock: live.clock, position: state._position(game)),
      const SizedBox(height: AppConstants.sectionGapS),
      EvalGraph(
        whiteShares: game.whiteShares,
        theme: appModel.theme,
        height: _graphHeight,
        position: state._position(game),
        onPositionChanged: pick,
      ),
      const SizedBox(height: AppConstants.sectionGapM),
      state._playbackBar(game),
      const SizedBox(height: AppConstants.sectionGapM),
      MoveHistorySectionHeader(theme: appModel.theme),
      const SizedBox(height: AppConstants.sectionGapS),
      if (expandMoves)
        Expanded(child: moves)
      else
        SizedBox(height: _moveListHeight, child: moves),
    ];
  }

  static const double _moveListHeight = 220;
  static const double _graphHeight = 56;

  /// The game on the board: the clocks, the playback bar, its moves filling
  /// the column.
  List<Widget> game({bool expandMoves = false}) =>
      _board(expandMoves: expandMoves, leadingGap: false);

  /// Everything one under the other: the game first, then the tournament.
  List<Widget> combined() => [
    summary(),
    ..._board(),
    const SizedBox(height: AppConstants.sectionGapM),
    ...tournament(),
  ];
}

/// The games being played, then the finished ones newest first: a tap shows
/// one on the board, and the one shown is marked. One under the other in a column, or with [grid] as a table
/// scrolling inside the card (the wide page's bottom panel).
class _FinishedGamesCard extends StatelessWidget {
  const _FinishedGamesCard({
    required this.live,
    required this.shown,
    required this.titleSize,
    required this.onPick,
    this.grid = false,
  });

  final LiveTournament live;
  final int? shown;
  final double titleSize;
  final ValueChanged<LiveGame> onPick;
  final bool grid;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.select((AppModel model) => model.theme);
    final games = [
      ...live.running.values.toList()
        ..sort((a, b) => a.number.compareTo(b.number)),
      ...live.finished.reversed,
    ];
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.games,
            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w700,
              color: theme.foreground,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          if (grid)
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.zero,
                itemCount: games.length,
                separatorBuilder: (_, _) => const SizedBox(height: 4),
                itemBuilder: (context, i) =>
                    _tableRow(context, theme, games[i]),
              ),
            )
          else
            for (final (i, g) in games.indexed) ...[
              if (i > 0) const SizedBox(height: 4),
              _row(theme, g),
            ],
        ],
      ),
    );
  }

  Widget _tappable(AppTheme theme, LiveGame g, Widget child) {
    final picked = g.number == shown;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onPick(g),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            color: _tournamentSurface(
              theme,
              theme.accent.withValues(alpha: picked ? 0.5 : 0.28),
            ),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: picked ? theme.selectedGold : const Color(0x00000000),
            ),
          ),
          child: child,
        ),
      ),
    );
  }

  TextStyle _style(AppTheme theme, LiveGame g, {bool strong = false}) {
    final picked = g.number == shown;
    return TextStyle(
      color: picked || strong ? theme.foreground : theme.mutedText,
      fontSize: 12,
      fontWeight: picked || strong ? FontWeight.w700 : FontWeight.w600,
      height: 1.2,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  /// A line of the bottom table: number, White, result, Black, how it ended;
  /// a long name takes two lines, another long cell gets smaller, not cut.
  Widget _tableRow(BuildContext context, AppTheme theme, LiveGame g) {
    final finished = g.finished;
    final style = _style(theme, g);
    final strong = _style(theme, g, strong: true);
    Widget cell(
      String text,
      TextStyle style, {
      AlignmentGeometry alignment = AlignmentDirectional.centerStart,
    }) => FittedBox(
      fit: BoxFit.scaleDown,
      alignment: alignment,
      child: Text(text, maxLines: 1, style: style),
    );
    final how = _how(context, g);
    return _tappable(
      theme,
      g,
      ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 20),
        child: Row(
          children: [
            SizedBox(width: 44, child: cell('#${g.number}', style)),
            Expanded(
              flex: 3,
              child: _EngineName(
                g.white,
                style: strong,
                textAlign: TextAlign.end,
              ),
            ),
            SizedBox(
              width: 76,
              child: cell(
                finished?.result ?? '*',
                strong,
                alignment: AlignmentDirectional.center,
              ),
            ),
            Expanded(flex: 3, child: _EngineName(g.black, style: strong)),
            const SizedBox(width: AppConstants.sectionGapM),
            Expanded(flex: 4, child: cell(how, style)),
          ],
        ),
      ),
    );
  }

  /// How a finished game ended; where a running one stands.
  static String _how(BuildContext context, LiveGame g) {
    final l10n = AppLocalizations.of(context)!;
    if (g.finished != null) return gameEndingText(l10n, g);
    final last = g.moves.lastOrNull;
    return last == null
        ? l10n.startPosition
        : l10n.moveInfo((g.moves.length + 1) ~/ 2, last.san, last.timeMs);
  }

  Widget _row(AppTheme theme, LiveGame g) {
    final style = _style(theme, g);
    return _tappable(
      theme,
      g,
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 28, child: Text('#${g.number}', style: style)),
          SizedBox(
            width: 52,
            child: Text(g.finished?.result ?? '*', style: style),
          ),
          Expanded(child: Text('${g.white} – ${g.black}', style: style)),
        ],
      ),
    );
  }
}

/// TournamentView's darkened panel surface.
Color _tournamentSurface(AppTheme theme, Color base) =>
    Color.alphaBlend(theme.surfaceShade, base);

/// The two players over Maharajah_ui's Timers (one TimerWidget per side, white
/// first), the side to move's clock running; under each clock what that
/// engine said about its last move up to the position on the board: the
/// depth and how long it thought. The evaluation is EvalGraph's, under both.
class _Clocks extends StatelessWidget {
  const _Clocks({
    required this.game,
    required this.clock,
    required this.position,
  });

  final LiveGame game;

  /// The tournament's clock (a fixed one in the tests).
  final DateTime Function() clock;

  /// How many moves the board shows.
  final int position;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.select((AppModel model) => model.theme);
    final lineHeight = MediaQuery.textScalerOf(context).scale(18);
    const dotSpace = 14.0;
    const slotPadding = EdgeInsets.symmetric(horizontal: 5, vertical: 4);
    // The amber Maharajah_ui marks the player to move with. Only the colour
    // tells: another weight would change the width of the name and make it
    // jump on every move.
    final toMoveColor = theme.legible(kPlaybackPauseAccent);
    // The plate and the frames at 15% of Maharajah_ui's strength: here the
    // side to move changes many times a second. The name keeps its full colour.
    const highlight = 0.15;
    TextStyle nameStyle(bool toMove) => TextStyle(
      color: toMove ? toMoveColor : theme.mutedText,
      fontSize: AppConstants.gamePlayerLabelFontSize,
      fontWeight: FontWeight.w700,
    );
    // Maharajah_ui's player label (_PlayerInlineLabel): both sides in the same
    // faint slot, the side to move an amber face with a hard lip under it. No
    // fade: engines move faster than one would run.
    BoxDecoration nameSlot(bool toMove) => BoxDecoration(
      color: Color.alphaBlend(
        toMove
            ? kPlaybackPauseAccent.withValues(alpha: 0.22 * highlight)
            : theme.foreground.withValues(alpha: 0.04),
        theme.panelBackground.withValues(alpha: 1),
      ),
      borderRadius: BorderRadius.circular(AppConstants.gameControlButtonRadius),
      border: Border.all(
        color: toMove
            ? kPlaybackPauseAccent.withValues(alpha: 0.7 * highlight)
            : theme.foreground.withValues(alpha: 0.08),
      ),
      boxShadow: [
        if (toMove)
          BoxShadow(
            color: shiftLightness(
              kPlaybackPauseAccent,
              -0.32,
            ).withValues(alpha: highlight),
            offset: const Offset(0, 2),
          ),
      ],
    );
    // As many lines for both names as the longer one needs to keep its size:
    // the same height for both sides. Three at most, in the narrow column.
    int nameLines(BuildContext context, double width) {
      final nameWidth =
          (width - AppConstants.timersGap) / 2 -
          dotSpace -
          slotPadding.horizontal -
          2; // the border
      final style = nameStyle(true);
      bool fits(int lines) => [game.white, game.black].every(
        (name) =>
            _fitLines(context, name, style, lines, nameWidth).fontSize ==
            style.fontSize,
      );
      return fits(1)
          ? 1
          : fits(2)
          ? 2
          : 3;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final lines = nameLines(context, constraints.maxWidth);
        return Ticking(
          builder: (context) {
            final (whiteMs, blackMs) = game.clocksAt(clock());
            Widget side(bool white) {
              final toMove = game.finished == null && game.whiteToMove == white;
              final last = game.lastMoveOf(white: white, count: position);
              final depth = last == null ? null : game.moves[last].score?.depth;
              return Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // fixed heights: the lines under the clock would otherwise
                    // move everything below on every move
                    Container(
                      height: lineHeight * lines + slotPadding.vertical + 2,
                      padding: slotPadding,
                      decoration: nameSlot(toMove),
                      child: Row(
                        children: [
                          _sideDot(theme, white),
                          const SizedBox(width: dotSpace - 10),
                          Expanded(
                            child: _EngineName(
                              white ? game.white : game.black,
                              style: nameStyle(toMove),
                              maxLines: lines,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 40,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            AppConstants.timerBorderRadius,
                          ),
                          color: theme.panelBackground,
                          // painted inside the box: a wider one moves nothing
                          border: Border.all(
                            color: toMove
                                ? toMoveColor.withValues(alpha: highlight)
                                : theme.panelBorder,
                            width: toMove
                                ? AppConstants.timerBorderWidth
                                : AppConstants.adaptivePanelBorderWidth(
                                    context,
                                  ),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            formatClock(white ? whiteMs : blackMs),
                            style: TextStyle(
                              color: theme.foreground,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      height: lineHeight,
                      child: last == null
                          ? const SizedBox.shrink()
                          : FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                [
                                  if (depth != null) l10n.evalDepth(depth),
                                  l10n.evalSeconds(
                                    formatSeconds(game.moves[last].timeMs),
                                  ),
                                ].join(' · '),
                                maxLines: 1,
                                style: TextStyle(
                                  color: theme.mutedText,
                                  fontSize: 12,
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
      },
    );
  }
}

Widget _sideDot(AppTheme theme, bool white) => Container(
  width: 10,
  height: 10,
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    color: white ? AppColors.white : AppColors.black,
    border: Border.all(color: theme.panelBorder),
  ),
);

/// "4.45" for a think time; whole tenths past ten seconds.
String formatSeconds(int ms) => (ms / 1000).toStringAsFixed(ms < 10000 ? 2 : 1);

/// The standings in TournamentResultsCompactCard's panel: one line per
/// engine, best first. The Elo and its margin have a second table under the
/// first: beside the points they left the names too little room.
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
    final e = s.elo?.round();
    return e == null ? '–' : '${e >= 0 ? '+' : ''}$e';
  }

  static String _margin(Standing s) =>
      s.elo == null || s.margin == null ? '–' : '±${s.margin!.round()}';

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
            child: i == 1
                ? _EngineName(
                    c,
                    style: style(strong: !header, header: header),
                  )
                : FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerEnd,
                    child: Text(
                      c,
                      maxLines: 1,
                      textAlign: TextAlign.end,
                      style: style(header: header),
                    ),
                  ),
          ),
      ],
    );

    Widget table(List<String> titles, List<String> Function(Standing) cells) =>
        Table(
          // the numbers beside the middle of a name on two lines
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          columnWidths: const {
            0: IntrinsicColumnWidth(),
            1: FlexColumnWidth(),
            2: IntrinsicColumnWidth(),
            3: IntrinsicColumnWidth(),
          },
          children: [
            row(['#', l10n.engine, ...titles], header: true),
            for (final (i, s) in ranked.indexed)
              row(['${i + 1}', s.name, ...cells(s)]),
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
          table([
            l10n.pointsShort,
            l10n.winDrawLossShort,
          ], (s) => [_points(s.points), '${s.wins}-${s.draws}-${s.losses}']),
          const SizedBox(height: AppConstants.sectionGapS),
          table(const ['Elo', '±'], (s) => [_elo(s), _margin(s)]),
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

/// TournamentView's Restart / Exit row as Pause / Stop / Save PGN: Stop on a
/// red face like every destructive button; Pause turns into Resume on a green
/// face while the tournament is held. One under the other at every size, so
/// every label fits on one line (owner, 2026-12-04).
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
    final stop = MenuButton(
      l10n.stop,
      faceColor: appModel.running ? GamePalette.danger : null,
      backgroundColor: surfaceColor,
      borderColor: theme.panelBorder,
      textColor: theme.foreground,
      fontSize: AppConstants.gameActionButtonFontSize,
      leading: AppIcons.styledExit(size: 28, iconSize: 18),
      showLabel: showLabels,
      onPressed: appModel.running ? appModel.stop : null,
    );
    final paused = appModel.paused;
    final hold = MenuButton(
      paused ? l10n.resumeTournament : l10n.pauseTournament,
      faceColor: paused ? GamePalette.coinEmerald : null,
      backgroundColor: surfaceColor,
      borderColor: theme.panelBorder,
      textColor: theme.foreground,
      fontSize: AppConstants.gameActionButtonFontSize,
      leading: paused
          ? AppIcons.styledResume(size: 28, iconSize: 16)
          : AppIcons.styledPause(size: 28, iconSize: 16),
      showLabel: showLabels,
      onPressed: !appModel.running
          ? null
          : paused
          ? appModel.resume
          : appModel.pause,
    );
    final save = Builder(
      builder: (buttonContext) => MenuButton(
        l10n.savePgn,
        backgroundColor: surfaceColor,
        borderColor: theme.panelBorder,
        textColor: theme.foreground,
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
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        hold,
        const SizedBox(height: AppConstants.sectionGapS),
        stop,
        const SizedBox(height: AppConstants.sectionGapS),
        save,
      ],
    );
  }
}

/// The moves of the game on the board as a table, one full move a row:
/// number, White's move, Black's move. Under each move, on its own line, what
/// the engine that played it said: the evaluation from White's side, the
/// depth and how long it thought. A legend over the table says so. A tap on a
/// move shows the position after it; while the board looks back, the move it
/// stands on is marked and the later ones are dimmed.
class _LiveMoveList extends StatefulWidget {
  const _LiveMoveList({
    required this.game,
    required this.position,
    required this.browsing,
    required this.onPositionChanged,
  });

  final LiveGame game;
  final int position;
  final bool browsing;

  /// A tap on a move: the number of moves to show.
  final ValueChanged<int> onPositionChanged;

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

  /// One move on one line: its SAN, then the evaluation from White's side
  /// (the depth and the think time of the position on the board are under the
  /// clocks).
  Widget _cell(AppTheme theme, int index) {
    final game = widget.game;
    final move = game.moves[index];
    final current = widget.browsing && index == widget.position - 1;
    final later = index >= widget.position;
    final score = game.whiteScore(index);
    Widget content = FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            move.san,
            maxLines: 1,
            softWrap: false,
            style: TextStyle(
              fontSize: AppConstants.gameMoveListFontSize,
              fontFamily: 'Montserrat',
              fontWeight: current ? FontWeight.w700 : FontWeight.w600,
              color: theme.foregroundStrong,
            ),
          ),
          if (score != null) ...[
            const SizedBox(width: 6),
            Text(
              score.format(),
              maxLines: 1,
              style: TextStyle(
                fontSize: 12,
                color: theme.mutedText,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ],
      ),
    );
    if (later) content = Opacity(opacity: 0.45, child: content);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => widget.onPositionChanged(index + 1),
        child: Container(
          key: current ? _currentKey : null,
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
          decoration: current
              ? BoxDecoration(
                  color: kPlaybackPauseAccent.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: kPlaybackPauseAccent.withValues(alpha: 0.5),
                  ),
                )
              : null,
          child: content,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.select((AppModel model) => model.theme);
    WidgetsBinding.instance.addPostFrameCallback((_) => _scroll());
    final game = widget.game;
    final fields = game.startFen.split(' ');
    final blackStarts = fields.elementAtOrNull(1) == 'b';
    final firstNumber = int.tryParse(fields.elementAtOrNull(5) ?? '') ?? 1;
    final count = game.moves.length;
    final result = game.finished?.result;
    final numberStyle = TextStyle(
      fontSize: AppConstants.gameMoveListFontSize,
      fontFamily: 'Montserrat',
      color: theme.mutedText,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

    // the rows: a game whose start has Black to move opens with "1. … e5"
    final rows = <Widget>[];
    for (var i = blackStarts ? -1 : 0; i < count; i += 2) {
      final number = firstNumber + (i + (blackStarts ? 1 : 0)) ~/ 2;
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 1),
          child: Row(
            children: [
              SizedBox(width: 34, child: Text('$number.', style: numberStyle)),
              Expanded(
                child: i < 0
                    ? Padding(
                        padding: const EdgeInsetsDirectional.only(start: 5),
                        child: Text('…', style: numberStyle),
                      )
                    : _cell(theme, i),
              ),
              Expanded(
                child: i + 1 < count
                    ? _cell(theme, i + 1)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
    }
    if (result != null) {
      rows.add(
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(
            result,
            style: numberStyle.copyWith(
              color: theme.foregroundStrong,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      );
    }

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
      child: count == 0 && result == null
          ? Center(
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
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.gameMoveListPaddingHorizontal,
                      vertical: AppConstants.gameMoveListPaddingVertical,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: rows,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
