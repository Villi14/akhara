// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get boardSection => 'Board';

  @override
  String get piecesSection => 'Pieces';

  @override
  String get cancel => 'Cancel';

  @override
  String get classic => 'Classic';

  @override
  String get contrast => 'Contrast';

  @override
  String get cream => 'Cream';

  @override
  String get docs => 'Docs';

  @override
  String get emerald => 'Emerald';

  @override
  String get language => 'Language';

  @override
  String get languageSystemDefault => 'System default';

  @override
  String get lavender => 'Lavender';

  @override
  String get mahogany => 'Mahogany';

  @override
  String get mainMenuGames => 'Games';

  @override
  String get midnight => 'Midnight';

  @override
  String get mint => 'Mint';

  @override
  String get mist => 'Mist';

  @override
  String get moveHistoryTitle => 'Move History';

  @override
  String get moveListEmpty => 'Moves will appear here';

  @override
  String get ocean => 'Ocean';

  @override
  String get options => 'Options';

  @override
  String get paper => 'Paper';

  @override
  String get quickSelect => 'Quick Select';

  @override
  String get reset => 'Reset';

  @override
  String get resetAllSettings => 'Reset all settings';

  @override
  String get resetSettingsMessage =>
      'Are you sure you want to reset all settings to their defaults?';

  @override
  String get resetSettingsTitle => 'Reset Settings?';

  @override
  String get rosewood => 'Rosewood';

  @override
  String get settings => 'Settings';

  @override
  String get sky => 'Sky';

  @override
  String get slate => 'Slate';

  @override
  String get uiSection => 'UI';

  @override
  String get walnut => 'Walnut';

  @override
  String get wood => 'Oak';

  @override
  String get engines => 'Engines';

  @override
  String get engine => 'Engine';

  @override
  String get tournament => 'Tournament';

  @override
  String get liveGames => 'Live games';

  @override
  String get addEngine => 'Add engine';

  @override
  String get noEnginesYet => 'No engines yet: add one with \"Add engine\".';

  @override
  String get selectEngineHint => 'Select an engine on the left to edit it.';

  @override
  String get noCommand => 'no command';

  @override
  String get engineName => 'Name';

  @override
  String get engineCommand => 'Command (executable and arguments)';

  @override
  String get engineDirectory => 'Working directory';

  @override
  String get engineOwnTimeControl => 'Own time control';

  @override
  String get engineOwnTimeControlHint =>
      'Seconds + increment; empty = the tournament\'s · nodes=100000';

  @override
  String get engineRestart => 'New process every game';

  @override
  String get engineRestartSubtitle => 'Start the engine afresh for each game';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'On';

  @override
  String nnueOffSubtitle(String name) {
    return 'Off: plays as \"$name\"';
  }

  @override
  String get readOptions => 'Read options from the engine';

  @override
  String get readOptionsAgain => 'Read options again';

  @override
  String get readingOptions => 'Reading options…';

  @override
  String get uciOptions => 'UCI options';

  @override
  String get uciOptionsHint =>
      'Changed options (*) are sent to the engine. After changing VariantPath, read the options again.';

  @override
  String get remove => 'Remove';

  @override
  String get removeEngineTitle => 'Remove engine?';

  @override
  String removeEngineMessage(String name) {
    return '$name will be removed from the list and from the tournament.';
  }

  @override
  String get choose => 'Choose…';

  @override
  String get akharaBinary => 'akhara binary';

  @override
  String get akharaBinaryAutomatic => 'Empty = found automatically';

  @override
  String akharaUsing(String path) {
    return 'Using $path';
  }

  @override
  String get akharaNotFound => 'Not found: choose the akhara binary';

  @override
  String get playingEngines => 'Engines in play order';

  @override
  String get playingEnginesHint =>
      'Tap an engine to add it or take it out. The gear opens its settings; the copy button adds a second one to set up differently.';

  @override
  String get noEnginesForTournament =>
      'No engines yet: add them under Engines.';

  @override
  String ownTimeControlValue(String tc) {
    return 'Own time control $tc';
  }

  @override
  String get format => 'Format';

  @override
  String get roundRobin => 'Round robin';

  @override
  String get gauntlet => 'Gauntlet';

  @override
  String get roundRobinHint => 'Every engine plays every other.';

  @override
  String get gauntletHint =>
      'The first engine plays each of the others; the others do not play each other.';

  @override
  String get next => 'Next';

  @override
  String get gameSettings => 'Game settings';

  @override
  String get games => 'Games';

  @override
  String get engineSettingsHint =>
      'Tap the gear on an engine to set it up here: strength, NNUE, other options.';

  @override
  String get rounds => 'Rounds';

  @override
  String get gamesAtOnce => 'Games at once';

  @override
  String get event => 'Event';

  @override
  String get time => 'Time';

  @override
  String get timeControl => 'Time control';

  @override
  String get timeControlHint => 'Seconds + increment, e.g. 10+0.1';

  @override
  String get timeMargin => 'Margin (ms)';

  @override
  String get openings => 'Openings';

  @override
  String get openingsFile => 'FEN / EPD file';

  @override
  String get openingsFileHint => 'Empty = the orthodox start';

  @override
  String get gameVariant => 'Game';

  @override
  String get akharaGame => 'Akhara: the 17 pieces';

  @override
  String get variantHint =>
      'Another game is judged by Fairy-Stockfish\'s rules; UCI engines get UCI_Variant (and VariantPath), xboard engines “variant NAME”';

  @override
  String get variantFile => 'Variants file';

  @override
  String get variantFileHint => 'A variants.ini; its games join the list';

  @override
  String get randomOrder => 'Random order';

  @override
  String get randomOrderSubtitle => 'Shuffle the openings once, by the seed';

  @override
  String get seed => 'Seed';

  @override
  String get seedHint => 'Empty = random';

  @override
  String get adjudication => 'Adjudication';

  @override
  String get adjudicationHint => '0 = off. Scores in centipawns.';

  @override
  String get drawFromMove => 'Draw from move';

  @override
  String get drawMoves => 'Draw: moves';

  @override
  String get drawScore => 'Draw: |score|';

  @override
  String get resignMoves => 'Resign: moves';

  @override
  String get resignScore => 'Resign: score';

  @override
  String get maxMoves => 'Max moves';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'Two engines; the rounds are the upper bound';

  @override
  String get sprtGain => 'Gain';

  @override
  String get sprtNoRegression => 'No regression';

  @override
  String get sprtGainHint =>
      'Is the first engine stronger than the second? For a change meant to add strength.';

  @override
  String get sprtNoRegressionHint =>
      'Is the first engine no weaker than the second? For a fix or a clean-up.';

  @override
  String get pgnFile => 'Append games to';

  @override
  String get pgnFileHint => 'Empty = none; Live games can save them too';

  @override
  String get tournamentRunning => 'A tournament is running.';

  @override
  String get problemNoAkhara =>
      'akhara binary not found: set its path in Settings.';

  @override
  String get problemTooFewEngines => 'Select at least two engines.';

  @override
  String get problemSameName => 'Two selected engines have the same name.';

  @override
  String get problemSprtNeedsTwo => 'SPRT needs exactly two engines.';

  @override
  String get problemMixedProtocols =>
      'Every engine must speak the same protocol: set all of them to UCI or all to xboard.';

  @override
  String get noTournamentYet =>
      'No tournament yet: set one up under Tournament.';

  @override
  String get statusRunning => 'Running';

  @override
  String get statusStarting => 'Starting';

  @override
  String get statusFinished => 'Finished';

  @override
  String get statusStopped => 'Stopped';

  @override
  String get statusPaused => 'Paused';

  @override
  String get statusFailed => 'Failed';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total games';
  }

  @override
  String seedValue(int seed) {
    return 'Seed $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'Game $number · round $round';
  }

  @override
  String get startPosition => 'Start position';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'Move $number: $san ($ms ms)';
  }

  @override
  String get standings => 'Standings';

  @override
  String get pointsShort => 'Pts';

  @override
  String get winDrawLossShort => 'W-D-L';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis accepted';
  }

  @override
  String get finishedGames => 'Finished games';

  @override
  String get stop => 'Stop';

  @override
  String get pauseTournament => 'Pause';

  @override
  String get resumeTournament => 'Resume';

  @override
  String get savePgn => 'Save PGN';

  @override
  String get startTournament => 'Start';

  @override
  String get skipOnboarding => 'Skip';

  @override
  String get onboardingTabOverview => 'Overview';

  @override
  String get onboardingTabPieces => 'Pieces';

  @override
  String get onboardingSectionsLabel => 'Sections';

  @override
  String get onboardingOverviewHighlightsTitle => 'What to expect';

  @override
  String get onboardingPieceKnightLeaps => 'Knight leaps';

  @override
  String get rulesAtAGlance => 'Rules At A Glance';

  @override
  String get learnAkhara => 'Learn Akhara';

  @override
  String get guideFeaturePieces => '17 pieces';

  @override
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => 'Live standings';

  @override
  String get guideOverviewTitle =>
      'An arena where chess engines play each other.';

  @override
  String get guideOverviewBody =>
      'Akhara runs matches and tournaments between UCI or xboard engines, on the 17-piece base or any Fairy-Stockfish variant; it does not play itself. The referee checks every move — Fairy-Stockfish is built into it and judges each variant by its own rules — and you watch the games live and keep them as PGN.';

  @override
  String get guideHighlightOne =>
      'Add an engine once under Engines, UCI or xboard: Akhara reads its options and keeps your settings.';

  @override
  String get guideHighlightTwo =>
      'Set up a round robin or a gauntlet under Tournament and press Start.';

  @override
  String get guideHighlightThree =>
      'Follow every game under Live games: board, clocks, standings with Elo, and the PGN to save.';

  @override
  String get guidePiecesTitle => 'Seventeen pieces from three simple parts.';

  @override
  String get guidePiecesBody =>
      'Orthogonally a piece moves not at all, one step (W) or any distance (R); diagonally not at all, one step (F) or any distance (B); and it leaps like a knight (N) or not. 3 × 3 × 2 − 1 = 17: the king, queen, rook, bishop and knight, and twelve more.';

  @override
  String get guidePieceOrthStep => 'One step orthogonally (W)';

  @override
  String get guidePieceOrthSlide => 'Any distance orthogonally (R)';

  @override
  String get guidePieceDiagStep => 'One step diagonally (F)';

  @override
  String get guidePieceDiagSlide => 'Any distance diagonally (B)';

  @override
  String get guidePieceKnight => 'Leaps like a knight (N)';

  @override
  String get guidePieceRoyal => 'Royal: must never be left in check';

  @override
  String guidePieceLetter(String letter) {
    return 'FEN letter $letter';
  }

  @override
  String get guideStepsAndSlides => 'Steps and slides';

  @override
  String get guideRuleOne =>
      'Otherwise the rules of chess: check, checkmate, stalemate and repetition work as usual.';

  @override
  String get guideRuleTwo =>
      'A side that does not start with the orthodox army plays variant rules: no castling, pawns also promote to A, C and M, and each pawn may make one double step from any rank.';

  @override
  String get guideRuleThree =>
      'Pawns never promote to the nine new pieces; with them on the board the fifty-move and insufficient-material rules are off.';

  @override
  String get guideEnginesTitle =>
      'Add an engine once, use it in every tournament.';

  @override
  String get guideEnginesBody =>
      'An engine is a program that speaks UCI or xboard. Akhara starts it as a separate process, reads the options it offers, sends the ones you change and replaces it if it fails.';

  @override
  String get guideEnginesStepsTitle => 'Adding an engine';

  @override
  String get guideEnginesStepOne =>
      'Press Add engine and choose the engine\'s program file: Akhara finds out its protocol (UCI or xboard), its name and its options. If it needs arguments, add them to the command.';

  @override
  String get guideEnginesStepTwo =>
      'The options (UCI option, xboard feature option) appear below, and those you change are marked with *. Read options again asks the engine anew.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish learns the 17 pieces from a variant file: set VariantPath to akhara17.ini and UCI_Variant to akhara17sides, then read the options again. Over xboard, set VariantPath the same way and Variant to akhara17sides.';

  @override
  String get guideEnginesStepFour =>
      'An engine can have its own time control, start afresh for every game, or play with NNUE off under its own name.';

  @override
  String get guideTournamentTitle => 'A tournament in two steps.';

  @override
  String get guideTournamentBody =>
      'First the format and the engines that play, then the settings of the games. Start turns gold once the setup is ready.';

  @override
  String get guideTournamentEnginesTitle => 'Format and engines';

  @override
  String get guideTournamentEnginesOne =>
      'Round robin: every engine plays every other. Gauntlet: the first engine plays each of the others.';

  @override
  String get guideTournamentEnginesTwo =>
      'Tap an engine to bring it in or take it out. The gear opens its settings beside the list; the copy button adds a second one with other settings, for example without NNUE.';

  @override
  String get guideTournamentGamesGame =>
      'Game: the 17-piece base or any Fairy-Stockfish variant, built in or from a variants.ini. Fairy-Stockfish judges it by its rules, and the engines are told the game: UCI_Variant and VariantPath, or xboard\'s variant.';

  @override
  String get guideTournamentGamesOne =>
      'Rounds, and how many games run at once.';

  @override
  String get guideTournamentGamesTwo =>
      'Time control in seconds + increment, e.g. 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Openings: Akhara\'s own, the armies of the 17 pieces, or a FEN or EPD file, in order or shuffled by the seed.';

  @override
  String get guideTournamentGamesFour =>
      'Adjudication ends clear games early: a draw or a resignation once the scores agree for a number of moves.';

  @override
  String get guideTournamentGamesFive =>
      'SPRT with two engines stops the match as soon as the test decides.';

  @override
  String get guideLiveTitle => 'Watch every game as it is played.';

  @override
  String get guideLiveBody =>
      'Live games shows the running tournament: the board of the game you pick, both clocks, the moves, and the standings as they change.';

  @override
  String get guideLiveResultsTitle => 'Standings and results';

  @override
  String get guideLiveResultsOne =>
      'Standings give points, wins-draws-losses and Elo with its error; with SPRT a bar shows how far the test has come.';

  @override
  String get guideLiveResultsTwo =>
      'Finished games collect in a table; tap one to replay it on the board.';

  @override
  String get guideLiveResultsThree =>
      'Pause holds the tournament and Stop ends it; Save PGN keeps the finished games.';

  @override
  String get guideLiveKeysTitle => 'Keyboard';

  @override
  String get guideLiveKeysOne =>
      '← and → step through the moves; Home and End jump to the start and to the last move.';

  @override
  String get guideLiveKeysTwo =>
      'Space stops the board on the current move, or follows the game again.';

  @override
  String get engineProtocol => 'Protocol';

  @override
  String get engineVariant => 'Variant';

  @override
  String get engineVariantHint =>
      'xboard: sent as “variant NAME” before every game';

  @override
  String get onboardingTabProtocols => 'Protocols';

  @override
  String get guideProtocolsTitle =>
      'The commands between Akhara and an engine.';

  @override
  String get guideProtocolsBody =>
      'Each engine speaks UCI or xboard (CECP), as set in its Protocol; moves go both ways in coordinates (e2e4, e7e8q, e1g1). Every command of both protocols: a filled dot marks what Akhara uses, a hollow one what it does not.';

  @override
  String get guideTermsTab => 'Terms';

  @override
  String get guideTermsTitle =>
      'The words of engine matches, in plain language.';

  @override
  String get guideTermsBody =>
      'What the settings, the standings and the test bar mean, and the chess rules that end a game.';

  @override
  String get termSprt =>
      'Sequential probability ratio test: a match of two engines that stops as soon as the result is clear, instead of after a fixed number of games.';

  @override
  String get termHypotheses =>
      'The two answers the test chooses between. H0: the first engine is stronger than the second by elo0 only; H1: by elo1.';

  @override
  String get termBounds =>
      'The bounds, in Elo, for the first engine. [0, 5] asks whether a new version gains; [-5, 0], whether it is no weaker. The closer the bounds, the more games it takes.';

  @override
  String get termErrors =>
      'The accepted chances of a wrong verdict: alpha, of taking H1 when H0 is true; beta, of taking H0 when H1 is true. 0.05 is 5%.';

  @override
  String get termLlr =>
      'Log-likelihood ratio: how strongly the games speak for H1 against H0. At the upper bound H1 is accepted, at the lower one H0; with alpha and beta of 0.05 they are ±2.94. The bar in Live games shows it.';

  @override
  String get termRounds =>
      'With SPRT, the most the match can last. If they run out before a bound is reached, the test has no verdict.';

  @override
  String get termElo =>
      'Difference in strength, worked out from the score: 0 is an even 50%, +100 about 64%, +200 about 76%. In the standings, against the engine\'s opponents in this tournament.';

  @override
  String get termMargin =>
      'The error of the Elo, at 95% confidence. While it is larger than the Elo itself, the result does not yet show who is stronger.';

  @override
  String get termWdl => 'Wins, draws and losses. A win is 1 point, a draw ½.';

  @override
  String get termLos =>
      'Likelihood of superiority: the chance that the engine is stronger than its opponents, from its wins and losses. The akhara command line prints it.';

  @override
  String get termTimeControl =>
      'The time each engine has. 10+0.1 is 10 seconds for the game and 0.1 more for every move.';

  @override
  String get termTimeMargin =>
      'How far an engine may overstep its clock before it loses on time.';

  @override
  String get termOpenings =>
      'Positions the games start from, so that they differ. Each is played twice with colours swapped, so neither engine gains from it.';

  @override
  String get termAdjudication =>
      'Ending a game early by the engines\' own scores: a draw when both see equality, a loss for the one that sees its position as lost.';

  @override
  String get termCp =>
      'Centipawn, a hundredth of a pawn: a score of 150 is an advantage of a pawn and a half.';

  @override
  String get termNnue =>
      'A small neural network an engine evaluates positions with, on the processor. Without it the engine uses its hand-written evaluation, if it has one.';

  @override
  String get termDepthName => 'Depth';

  @override
  String get termDepth =>
      'How many plies ahead the engine has searched. A ply is a move by one side.';

  @override
  String get termFen =>
      'A position in one line of text: the pieces, the side to move, castling rights. EPD is the same with notes added, used for lists of openings.';

  @override
  String get termPgn =>
      'Text format for games: the players, the result and the moves. Every chess program reads it.';

  @override
  String get termsChessTitle => 'Chess rules';

  @override
  String get termStalemateName => 'Stalemate';

  @override
  String get termStalemate =>
      'The side to move has no legal move and is not in check: a draw.';

  @override
  String get termRepetitionName => 'Threefold repetition';

  @override
  String get termRepetition =>
      'The same position occurs for the third time: a draw.';

  @override
  String get termFiftyName => 'Fifty-move rule';

  @override
  String get termFifty =>
      'Fifty moves by each side without a capture or a pawn move: a draw.';

  @override
  String get termMaterialName => 'Insufficient material';

  @override
  String get termMaterial =>
      'Neither side has the pieces left to checkmate, for example king against king: a draw.';

  @override
  String get termPromotionName => 'Promotion';

  @override
  String get termPromotion =>
      'A pawn that reaches the last rank becomes another piece.';

  @override
  String get termCastlingName => 'Castling';

  @override
  String get termCastling =>
      'The king and a rook move together, if neither has moved, nothing stands between them and the king does not pass through check.';

  @override
  String get termEnPassantName => 'En passant';

  @override
  String get termEnPassant =>
      'A pawn that has just made a double step can be captured as if it had made a single one, on the very next move only.';

  @override
  String get protoUciToEngine => 'UCI: to the engine';

  @override
  String get protoUciFromEngine => 'UCI: from the engine';

  @override
  String get protoXboardToEngine => 'xboard: to the engine';

  @override
  String get protoXboardFromEngine => 'xboard: from the engine';

  @override
  String get protoXboardFeatures => 'xboard: features';

  @override
  String get protoUci1 =>
      'switch to UCI; the engine answers id, option and uciok';

  @override
  String get protoUci2 => 'extra information from the engine';

  @override
  String get protoUci3 => 'wait until the engine is ready (readyok)';

  @override
  String get protoUci4 => 'set an option; Akhara sends the ones you changed';

  @override
  String get protoUci5 => 'register a copy-protected engine';

  @override
  String get protoUci6 => 'the next position is from a new game';

  @override
  String get protoUci7 =>
      'the position; Akhara sends fen and every move from the start';

  @override
  String get protoUci8 =>
      'search with both clocks and increments in milliseconds';

  @override
  String get protoUci9 => 'moves until the next time control';

  @override
  String get protoUci10 => 'search to a depth, a number of nodes or a mate';

  @override
  String get protoUci11 => 'search exactly this long';

  @override
  String get protoUci12 => 'search until stop';

  @override
  String get protoUci13 => 'search only these moves';

  @override
  String get protoUci14 => 'think on the opponent\'s time';

  @override
  String get protoUci15 => 'stop the search now';

  @override
  String get protoUci16 => 'the opponent played the expected move';

  @override
  String get protoUci17 => 'exit; Akhara stops the process half a second later';

  @override
  String get protoUci18 => 'the engine\'s name and author';

  @override
  String get protoUci19 => 'end of the handshake';

  @override
  String get protoUci20 => 'answer to isready';

  @override
  String get protoUci21 => 'an option: check, spin, combo, string or button';

  @override
  String get protoUci22 => 'the move; the referee checks it';

  @override
  String get protoUci23 => 'the expected reply; ignored';

  @override
  String get protoUci24 =>
      'the evaluation; the last one before the move counts for adjudication';

  @override
  String get protoUci25 => 'marks the score as a bound; the mark is ignored';

  @override
  String get protoUci26 => 'search depth';

  @override
  String get protoUci27 => 'time, nodes and speed';

  @override
  String get protoUci28 => 'the principal variation(s)';

  @override
  String get protoUci29 => 'the move searched now';

  @override
  String get protoUci30 => 'hash use, tablebase hits, CPU load';

  @override
  String get protoUci31 => 'free text';

  @override
  String get protoUci32 => 'refutations and the lines being searched';

  @override
  String get protoUci33 => 'copy protection and registration status';

  @override
  String get protoXb1 => 'switch to xboard mode';

  @override
  String get protoXb2 =>
      'protocol version; Akhara sends 2 and waits 2 s for features; none: version 1';

  @override
  String get protoXb3 => 'answer to a feature; Akhara accepts every one';

  @override
  String get protoXb4 => 'new game from the start position';

  @override
  String get protoXb5 => 'play this variant';

  @override
  String get protoXb6 =>
      'make the moves given, do not think; Akhara keeps a version 2 engine here';

  @override
  String get protoXb7 => 'think and move for the side to move';

  @override
  String get protoXb8 => 'play the other side and wait';

  @override
  String get protoXb9 =>
      'protocol 1: set the side to move and the engine\'s side';

  @override
  String get protoXb10 => 'time control; Akhara sends level 0 MIN:SS INC';

  @override
  String get protoXb11 => 'fixed seconds per move / fixed depth';

  @override
  String get protoXb12 => 'count time in nodes';

  @override
  String get protoXb13 => 'own and opponent\'s clock in centiseconds';

  @override
  String get protoXb14 => 'the opponent\'s move; SAN after san=1';

  @override
  String get protoXb15 => 'move now';

  @override
  String get protoXb16 => 'wait for pong N';

  @override
  String get protoXb17 => 'the opponent offers a draw';

  @override
  String get protoXb18 => 'the game is over';

  @override
  String get protoXb19 =>
      'set the position; Akhara sends it when the start is not orthodox';

  @override
  String get protoXb20 => 'protocol 1: set up a position piece by piece';

  @override
  String get protoXb21 => 'a hint / the book moves';

  @override
  String get protoXb22 => 'take back one / two moves';

  @override
  String get protoXb23 => 'pondering on / off; Akhara sends easy';

  @override
  String get protoXb24 => 'thinking output on / off; Akhara sends post';

  @override
  String get protoXb25 => 'analysis mode and leaving it';

  @override
  String get protoXb26 => 'about the opponent and the chess server';

  @override
  String get protoXb27 => 'halt and continue';

  @override
  String get protoXb28 => 'memory, threads, endgame tables';

  @override
  String get protoXb29 =>
      'set an option; Akhara sends the ones you changed, a check box as 1 or 0';

  @override
  String get protoXb30 => 'analysis and board-highlight extras';

  @override
  String get protoXb31 => 'exit';

  @override
  String get protoXb32 => 'the engine\'s features; see below';

  @override
  String get protoXb33 =>
      'the move: coordinates, O-O or SAN; Akhara translates it';

  @override
  String get protoXb34 =>
      'thinking output: score in centipawns, 100000+N is mate in N';

  @override
  String get protoXb35 => 'answer to ping';

  @override
  String get protoXb36 => 'the engine resigns and loses';

  @override
  String get protoXb37 =>
      'a result claim; instead of a move it loses as a false claim';

  @override
  String get protoXb38 => 'offers a draw; ignored';

  @override
  String get protoXb39 =>
      'the engine refuses a move the referee accepted; it loses';

  @override
  String get protoXb40 => 'a command the engine does not know; ignored';

  @override
  String get protoXb41 => 'answer to hint';

  @override
  String get protoXb42 => 'messages and questions to the user';

  @override
  String get protoXb43 => 'messages on a chess server';

  @override
  String get protoXb44 => 'board highlights and a variant\'s setup for the GUI';

  @override
  String get protoXb45 => '1: the engine answers ping';

  @override
  String get protoXb46 => '1: setboard instead of edit';

  @override
  String get protoXb47 => '1: moves arrive as usermove MOVE';

  @override
  String get protoXb48 => '1: moves in SAN both ways';

  @override
  String get protoXb49 => 'the engine\'s name';

  @override
  String get protoXb50 => 'one option, e.g. Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: a new process for every game';

  @override
  String get protoXb52 => '0: wait longer, 1: the features are complete';

  @override
  String get protoXb53 => '0: no time and otim; Akhara sends them anyway';

  @override
  String get protoXb54 => 'which of these commands the engine knows';

  @override
  String get protoXb55 => 'whether it wants white/black, ics and name';

  @override
  String get protoXb56 => 'signals the engine expects';

  @override
  String get protoXb57 => 'the variants the engine plays';

  @override
  String get protoXb58 => 'which of these settings the engine takes';

  @override
  String get protoXb59 => 'whether the engine knows these extras';

  @override
  String get evalWhiteBetter => 'White is better';

  @override
  String get evalBlackBetter => 'Black is better';

  @override
  String get evalLevel => 'Equal';

  @override
  String evalDepth(int depth) {
    return 'depth $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get about => 'About';

  @override
  String get aboutLicenseTitle => 'License';

  @override
  String get aboutLicenseBody =>
      'Akhara is free software under the GNU General Public License, version 3. You may use, study, share and change it; copies and changed versions stay under the same license. It comes with no warranty.';

  @override
  String get thirdPartyLicenses => 'Third-party licenses';

  @override
  String get contributors => 'Contributors';

  @override
  String get contributorAuthor => 'author';

  @override
  String get contributorNotation =>
      'the FEN notation for unmoved pawns and promotions';

  @override
  String get contributorFairyStockfish =>
      'Fairy-Stockfish, built into the referee';

  @override
  String get contributorConsultant => 'consultant';

  @override
  String get reportProblem => 'Report a problem';

  @override
  String reportProblemBody(String address) {
    return 'Write to $address: what you did, what happened and what you expected. If it happened in a game, send its PGN as well: “Write with PGN” puts the games of the last tournament into the letter, or attach the file saved with “Save PGN”.';
  }

  @override
  String get writeLetter => 'Write a letter';

  @override
  String get writeLetterWithPgn => 'Write with PGN';

  @override
  String get mailBodyTemplate =>
      'What I did:\n\nWhat happened:\n\nWhat I expected:\n';

  @override
  String get mailPgnInClipboard =>
      'The PGN is too long for the letter: it is in the clipboard, paste it below “PGN:”.';

  @override
  String mailNoClient(String address) {
    return 'No mail app opened: the address $address is in the clipboard.';
  }

  @override
  String get endCheckmate => 'Checkmate';

  @override
  String endResignAdjudicated(String engine) {
    return 'Adjudication: $engine reported a lost position';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine made an illegal move: $move';
  }

  @override
  String endTime(String engine) {
    return '$engine ran out of time';
  }

  @override
  String endFailure(String engine) {
    return '$engine stopped working';
  }

  @override
  String endResigned(String engine) {
    return '$engine resigned';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine claimed a result the rules do not give: $claim';
  }

  @override
  String get endVariantRule => 'The game\'s own rule';

  @override
  String get causeFirstMove =>
      'It failed at its first move: it probably does not know this game or this start position.';

  @override
  String get causeIllegal =>
      'Usually a setting that does not fit this game, or a bug in the engine.';

  @override
  String get causeTime =>
      'If it is late by only a few milliseconds, raise the time margin.';

  @override
  String get causeFailure => 'Check the engine\'s command and its files.';

  @override
  String get causeFalseClaim =>
      'The engine counts the rules of this game differently from Akhara.';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine does not list $game among the games it plays.';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine is set to play $value, not $game: check the variant in its settings.';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine does not know Chess960 castling (it has no UCI_Chess960 option).';
  }

  @override
  String warnFailures(String ending) {
    return 'Second failure running: $ending.';
  }

  @override
  String get warnHeld => 'Go on, or stop the tournament?';

  @override
  String get tryIt => 'Try it';

  @override
  String get mode => 'Mode';

  @override
  String get modeQuick => 'Quick match';

  @override
  String get modeExact => 'Exact comparison';

  @override
  String get modeNewVersion => 'New version';

  @override
  String get modeQuickHint =>
      'Four games for each pair of engines, one at a time: see who plays better.';

  @override
  String get modeExactHint =>
      '200 games for each pair: the difference in strength to about ±40 Elo.';

  @override
  String get modeNewVersionHint =>
      'Two engines, the new version first: the match stops by itself once the answer is clear.';

  @override
  String get modeOwnHint =>
      'Your own settings. A mode replaces the rounds, adjudication and SPRT.';

  @override
  String get advanced => 'Advanced';

  @override
  String get advancedHint => 'Adjudication, SPRT, time margin, PGN file';

  @override
  String get openingsBuiltIn => 'Built-in openings';

  @override
  String get openingsPieces17 => 'Armies of the 17 pieces';

  @override
  String get openingsHint =>
      'Each opening is played twice with colours swapped. Without openings engines often repeat one game.';

  @override
  String get openingsNone =>
      'This game has no built-in openings. Without a file engines often repeat one game.';

  @override
  String get problemEngineTimeControl =>
      'An engine\'s own time control is wrong: write seconds + increment, with a point, e.g. 10+0.1.';

  @override
  String get problemTimeControl =>
      'Time control: write seconds + increment, with a point, e.g. 10+0.1.';

  @override
  String get problemSeed =>
      'Seed: a whole number of up to 19 digits, or empty.';

  @override
  String get problemOpeningsFile =>
      'Openings: choose a file that exists, or other openings.';

  @override
  String get problemSprtBounds =>
      'SPRT: elo0 must be less than elo1, alpha and beta between 0 and 0.5.';

  @override
  String estimate(String games, String time) {
    return 'Games: $games · about $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return 'Games: up to $games · at most about $time';
  }

  @override
  String durationSeconds(String n) {
    return '$n s';
  }

  @override
  String durationMinutes(String n) {
    return '$n min';
  }

  @override
  String durationHours(String n) {
    return '$n h';
  }

  @override
  String durationDays(String n) {
    return '$n d';
  }

  @override
  String get history => 'History';

  @override
  String get historyEmpty =>
      'No tournaments yet. Every tournament is kept here from its first finished game.';

  @override
  String get historyError => 'The tournament could not be kept';

  @override
  String get removeTournamentTitle => 'Remove tournament?';

  @override
  String removeTournamentMessage(String date) {
    return 'The tournament of $date and its games will be deleted.';
  }

  @override
  String get statusInterrupted => 'Interrupted';

  @override
  String get guideLiveResultsFour =>
      'History in the main menu keeps every tournament with its standings, settings and games, also after the app is closed.';

  @override
  String get limitClock => 'Clock';

  @override
  String get limitNodes => 'Nodes per move';

  @override
  String get limitNodesHint =>
      'No clock: each engine searches this many positions for every move, so the results do not depend on how busy the computer is. UCI engines only.';

  @override
  String nodesValue(String nodes) {
    return '$nodes nodes per move';
  }

  @override
  String estimateGames(String games) {
    return 'Games: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return 'Games: up to $games';
  }

  @override
  String get problemNodesNeedUci =>
      'Nodes per move need UCI engines: xboard has no such limit. Choose a clock.';

  @override
  String warnPgnUnwritten(String file) {
    return 'Cannot write $file: is the disk full? The games are kept and will be written as soon as it works.';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file is incomplete: the last games could not be written. Save the PGN with the button below or from History.';
  }
}
