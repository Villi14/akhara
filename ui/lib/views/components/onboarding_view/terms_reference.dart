import '../../../l10n/app_localizations.dart';
import 'onboarding_models.dart';

/// The guide's glossary: the terms of the settings, the standings and the SPRT
/// bar, then the chess rules that end a game. A term the app already names in
/// its own screens keeps that name here.
List<OnboardingSectionData> termsReference(AppLocalizations l10n) => [
  _section(l10n.sprt, [
    ('SPRT', l10n.termSprt),
    ('H0, H1', l10n.termHypotheses),
    ('elo0, elo1', l10n.termBounds),
    ('alpha, beta', l10n.termErrors),
    ('LLR', l10n.termLlr),
    (l10n.rounds, l10n.termRounds),
  ]),
  _section(l10n.guideLiveResultsTitle, [
    ('Elo', l10n.termElo),
    ('±', l10n.termMargin),
    (l10n.winDrawLossShort, l10n.termWdl),
    ('LOS', l10n.termLos),
  ]),
  _section(l10n.tournament, [
    (l10n.roundRobin, l10n.roundRobinHint),
    (l10n.gauntlet, l10n.gauntletHint),
    (l10n.timeControl, l10n.termTimeControl),
    (l10n.timeMargin, l10n.termTimeMargin),
    (l10n.openings, l10n.termOpenings),
    (l10n.adjudication, l10n.termAdjudication),
  ]),
  _section(l10n.engines, [
    ('cp', l10n.termCp),
    (l10n.termDepthName, l10n.termDepth),
    ('NNUE', l10n.termNnue),
    ('FEN, EPD', l10n.termFen),
    ('PGN', l10n.termPgn),
  ]),
  _section(l10n.termsChessTitle, [
    (l10n.termStalemateName, l10n.termStalemate),
    (l10n.termRepetitionName, l10n.termRepetition),
    (l10n.termFiftyName, l10n.termFifty),
    (l10n.termMaterialName, l10n.termMaterial),
    (l10n.termPromotionName, l10n.termPromotion),
    (l10n.termCastlingName, l10n.termCastling),
    (l10n.termEnPassantName, l10n.termEnPassant),
  ]),
];

OnboardingSectionData _section(String title, List<(String, String)> terms) =>
    OnboardingSectionData(
      title: title,
      leads: [for (final (term, _) in terms) term],
      bullets: [for (final (_, meaning) in terms) meaning],
    );
