// History: the tournaments played (Maharajah_ui's saved-games cards), and the selected
// one's standings, SPRT and settings; Save PGN copies its games.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:file_selector/file_selector.dart';
import 'package:intl/intl.dart';
import 'package:maharajah_shared_ui/model/app_colors.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_icons.dart';
import 'package:maharajah_shared_ui/views/components/shared/custom_alert_dialog.dart';
import 'package:maharajah_shared_ui/views/components/shared/menu_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/selectable_card.dart';
import 'package:maharajah_shared_ui/views/components/shared/status_overlay.dart';
import 'package:provider/provider.dart';

import '../core/history.dart';
import '../core/protocol.dart';
import '../core/settings.dart';
import '../l10n/app_localizations.dart';
import '../model/app_model.dart';
import 'components/live_view/game_ending.dart';
import 'components/live_view/results_cards.dart';
import 'components/shared/settings_rows.dart';
import 'components/shared/split_screen.dart';

String _statusText(AppLocalizations l10n, TournamentStatus status) =>
    switch (status) {
      TournamentStatus.running => l10n.statusRunning,
      TournamentStatus.finished => l10n.statusFinished,
      TournamentStatus.stopped => l10n.statusStopped,
      TournamentStatus.failed => l10n.statusFailed,
      TournamentStatus.interrupted => l10n.statusInterrupted,
    };

String _date(BuildContext context, DateTime time) =>
    DateFormat.yMMMd(Localizations.localeOf(context).toString())
        .add_Hm()
        .format(time);

class HistoryView extends StatefulWidget {
  const HistoryView({super.key});

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {
  /// The record shown; null is the newest.
  String? _selected;
  String? _error;
  late final TournamentHistory _history = context.read<AppModel>().history;

  @override
  void initState() {
    super.initState();
    _history.load().catchError((Object e) {
      if (mounted) setState(() => _error = '$e');
    });
  }

  Future<void> _confirmRemove(
    BuildContext cardContext,
    TournamentRecord record,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showCustomAlertDialog<bool>(
      context: context,
      title: l10n.removeTournamentTitle,
      message: l10n.removeTournamentMessage(_date(context, record.started)),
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
    try {
      await _history.remove(record);
    } catch (e) {
      if (cardContext.mounted) showStatusOverlay(cardContext, '$e');
    }
  }

  Future<void> _savePgn(
    BuildContext buttonContext,
    TournamentRecord record,
  ) async {
    final location = await getSaveLocation(
      suggestedName: 'akhara-${record.id}.pgn',
    );
    if (location == null) return;
    try {
      await _history.pgn(record).copy(location.path);
    } catch (e) {
      if (buttonContext.mounted) showStatusOverlay(buttonContext, '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.select((AppModel model) => model.theme);
    return ListenableBuilder(
      listenable: _history,
      builder: (context, _) {
        final records = _history.records;
        final shown =
            records.where((r) => r.id == _selected).firstOrNull ??
            records.firstOrNull;
        final error = _error ?? _history.error;
        return SplitScreen(
          title: l10n.history,
          trailing: SizedBox(
            width: 200 * desktopButtonScale(context),
            child: Builder(
              builder: (buttonContext) => RoundedButton(
                l10n.savePgn,
                height: 44 * desktopButtonScale(context),
                maxLines: 1,
                leading: AppIcons.styledSavedGames(
                  size: 30 * desktopButtonScale(context),
                  iconSize: 18 * desktopButtonScale(context),
                ),
                leadingGap: 7,
                horizontalPadding: 10,
                padVertically: false,
                backgroundColor: theme.panelBackground,
                borderColor: theme.panelBorder,
                onPressed: shown == null
                    ? null
                    : () => _savePgn(buttonContext, shown),
              ),
            ),
          ),
          left: SettingsSection(
            title: l10n.history,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (error != null)
                  SettingsRowFrame(
                    showDivider: false,
                    child: SettingsRowLabel(l10n.historyError, error: error),
                  ),
                if (records.isEmpty)
                  SettingsRowLabel(l10n.historyEmpty, dimmed: true),
                for (final (i, r) in records.indexed) ...[
                  if (i > 0) const SizedBox(height: AppConstants.sectionGapS),
                  Builder(
                    builder: (cardContext) => _RecordCard(
                      record: r,
                      selected: r.id == shown?.id,
                      onTap: () => setState(() => _selected = r.id),
                      onRemove: _history.isRunning(r)
                          ? null
                          : () => _confirmRemove(cardContext, r),
                    ),
                  ),
                ],
              ],
            ),
          ),
          right: shown == null
              ? const SizedBox.shrink()
              : _RecordDetails(key: ValueKey(shown.id), record: shown),
        );
      },
    );
  }
}

/// A tournament in the list: who played, when, how it ended and how many games.
class _RecordCard extends StatelessWidget {
  const _RecordCard({
    required this.record,
    required this.selected,
    required this.onTap,
    required this.onRemove,
  });

  final TournamentRecord record;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = context.select((AppModel model) => model.theme);
    return SelectableCard(
      theme: theme,
      selected: selected,
      onTap: onTap,
      actions: [
        if (onRemove != null)
          CardActionButton(
            onPressed: onRemove!,
            icon: AppIcons.styledSavedGameDelete(),
          ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            record.engines.map((e) => e.name).join(' – '),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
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
            '${_date(context, record.started)} · '
            '${_statusText(l10n, record.status)} · '
            '${record.games}/${record.totalGames}',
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

class _RecordDetails extends StatelessWidget {
  const _RecordDetails({super.key, required this.record});

  final TournamentRecord record;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final r = record;
    final openings = switch (r.openings) {
      '' => l10n.startPosition,
      'builtin:base17' => l10n.openingsPieces17,
      final o when o.startsWith('builtin:') => l10n.openingsBuiltIn,
      final path => path.split(RegExp(r'[/\\]')).last,
    };
    final rows = [
      (
        l10n.format,
        switch (r.format) {
          TournamentFormat.roundRobin => l10n.roundRobin,
          TournamentFormat.gauntlet => l10n.gauntlet,
        },
      ),
      (l10n.gameVariant, r.variant.isEmpty ? l10n.akharaGame : r.variant),
      (
        l10n.timeControl,
        [
          timeControlText(l10n, r.tc),
          for (final e in r.engines)
            if (e.tc.isNotEmpty) '${e.name}: ${timeControlText(l10n, e.tc)}',
        ].join(' · '),
      ),
      (l10n.openings, openings),
      if (r.seed != null) (l10n.seed, '${r.seed}'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StandingsCard(
          ranked: Standing.ranked(r.standings),
          titleSize: 16,
          bodySize: 14,
        ),
        if (r.sprt case final sprt?) ...[
          const SizedBox(height: AppConstants.sectionGapM),
          SprtCard(sprt: sprt, titleSize: 16, bodySize: 14),
        ],
        const SizedBox(height: AppConstants.sectionGapL),
        SettingsSection(
          title: l10n.gameSettings,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (r.error.isNotEmpty)
                SettingsRowFrame(
                  child: SettingsRowLabel(l10n.statusFailed, error: r.error),
                ),
              for (final (i, (label, value)) in rows.indexed)
                SettingsRowFrame(
                  showDivider: i < rows.length - 1,
                  child: SettingsRowLabel(label, subtitle: value),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
