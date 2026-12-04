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
      'Seconds + increment; empty = the tournament\'s';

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
  String get guideFeatureEngines => 'UCI engines';

  @override
  String get guideFeatureLive => 'Live standings';

  @override
  String get guideOverviewTitle =>
      'An arena where chess engines play each other.';

  @override
  String get guideOverviewBody =>
      'Akhara runs matches and tournaments between UCI engines on the 17-piece base; it does not play itself. The referee checks every move, and you watch the games live and keep them as PGN.';

  @override
  String get guideHighlightOne =>
      'Add an engine once under Engines: Akhara reads its UCI options and keeps your settings.';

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
      'An engine is a program that speaks UCI. Akhara starts it as a separate process, reads the options it offers, sends the ones you change and replaces it if it fails.';

  @override
  String get guideEnginesStepsTitle => 'Adding an engine';

  @override
  String get guideEnginesStepOne =>
      'Press Add engine and fill in the name and the command: the executable and its arguments, plus a working directory if it needs one.';

  @override
  String get guideEnginesStepTwo =>
      'Press Read options from the engine: its UCI options appear below, and those you change are marked with *.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish learns the 17 pieces from a variant file: set VariantPath to akhara17.ini and UCI_Variant to akhara17, then read the options again.';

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
  String get guideTournamentGamesOne =>
      'Rounds, and how many games run at once.';

  @override
  String get guideTournamentGamesTwo =>
      'Time control in seconds + increment, e.g. 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Openings from a FEN or EPD file, in order or shuffled by the seed; empty is the orthodox start.';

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
}
