// How a game ended and what akhara warns of, in the user's language: who did what, and
// for an engine's own failure the likely cause. By the stable codes of docs/PROTOCOL.md.

import '../../../core/live_tournament.dart';
import '../../../core/protocol.dart';
import '../../../core/settings.dart';
import '../../../l10n/app_localizations.dart';

/// akhara's detail without the engine's name before it ("Fish: engine exited").
String _detailOf(GameFinished end, String engine) =>
    end.detail.startsWith('$engine: ')
    ? end.detail.substring(engine.length + 2)
    : end.detail;

/// A time control as the user reads it: "10+0.1", "100000 nodes per move".
String timeControlText(AppLocalizations l10n, String tc) {
  final nodes = parseTimeControl(tc)?.nodes ?? 0;
  return nodes > 0 ? l10n.nodesValue('$nodes') : tc;
}

/// Who did what at the end of the finished [game]; akhara's own words for a code this
/// app does not know.
String gameEndingText(AppLocalizations l10n, LiveGame game) {
  final end = game.finished!;
  final loser = end.result == '1-0' ? game.black : game.white;
  String detailed(String text) {
    final detail = _detailOf(end, loser);
    return detail.isEmpty ? text : '$text: $detail';
  }

  return switch (end.termination) {
    'checkmate' => l10n.endCheckmate,
    'stalemate' => l10n.termStalemateName,
    'repetition' => l10n.termRepetitionName,
    'fifty_moves' => l10n.termFiftyName,
    'insufficient_material' => l10n.termMaterialName,
    'adjudicated_draw' => l10n.adjudication,
    'adjudicated_resign' => l10n.endResignAdjudicated(loser),
    'max_moves' => l10n.maxMoves,
    'illegal_move' => l10n.endIllegalMove(loser, end.detail),
    'time_forfeit' => l10n.endTime(loser),
    'engine_failure' => detailed(l10n.endFailure(loser)),
    'resignation' => l10n.endResigned(loser),
    'false_claim' => l10n.endFalseClaim(loser, _detailOf(end, loser)),
    'variant_rule' => detailed(l10n.endVariantRule),
    _ => detailed(end.reason),
  };
}

/// The likely cause when the loser of the finished [game] failed rather than was
/// outplayed; null for any other end.
String? gameEndingCause(AppLocalizations l10n, LiveGame game) {
  final end = game.finished!;
  final moved = game.lastMoveOf(white: end.result == '0-1') != null;
  return switch (end.termination) {
    'illegal_move' => moved ? l10n.causeIllegal : l10n.causeFirstMove,
    'time_forfeit' => l10n.causeTime,
    'engine_failure' => l10n.causeFailure,
    'false_claim' => l10n.causeFalseClaim,
    _ => null,
  };
}

/// What akhara warns of; for repeated failures also how the engine's last game ended.
String engineWarningText(
  AppLocalizations l10n,
  EngineWarning warning,
  LiveTournament live,
) {
  final engine = warning.engine;
  switch (warning.kind) {
    case EngineWarningKind.noVariant:
      return l10n.warnNoVariant(engine, warning.game);
    case EngineWarningKind.otherVariant:
      return l10n.warnOtherVariant(engine, warning.value, warning.game);
    case EngineWarningKind.noChess960:
      return l10n.warnNoChess960(engine);
    case EngineWarningKind.pgnUnwritten:
      return l10n.warnPgnUnwritten(warning.value);
    case EngineWarningKind.pgnIncomplete:
      return l10n.warnPgnIncomplete(warning.value);
    case EngineWarningKind.repeatedFailures:
      final last = live.finished
          .where((g) => g.white == engine || g.black == engine)
          .lastOrNull;
      if (last == null) return engine;
      return [
        l10n.warnFailures(gameEndingText(l10n, last)),
        ?gameEndingCause(l10n, last),
      ].join(' ');
  }
}
