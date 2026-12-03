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
}
