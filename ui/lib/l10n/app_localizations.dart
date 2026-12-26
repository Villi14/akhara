// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('ja'),
    Locale('ko'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
  ];

  /// No description provided for @boardSection.
  ///
  /// In en, this message translates to:
  /// **'Board'**
  String get boardSection;

  /// No description provided for @piecesSection.
  ///
  /// In en, this message translates to:
  /// **'Pieces'**
  String get piecesSection;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @classic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get classic;

  /// No description provided for @contrast.
  ///
  /// In en, this message translates to:
  /// **'Contrast'**
  String get contrast;

  /// No description provided for @cream.
  ///
  /// In en, this message translates to:
  /// **'Cream'**
  String get cream;

  /// No description provided for @docs.
  ///
  /// In en, this message translates to:
  /// **'Docs'**
  String get docs;

  /// No description provided for @emerald.
  ///
  /// In en, this message translates to:
  /// **'Emerald'**
  String get emerald;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystemDefault;

  /// No description provided for @lavender.
  ///
  /// In en, this message translates to:
  /// **'Lavender'**
  String get lavender;

  /// No description provided for @mahogany.
  ///
  /// In en, this message translates to:
  /// **'Mahogany'**
  String get mahogany;

  /// No description provided for @mainMenuGames.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get mainMenuGames;

  /// No description provided for @midnight.
  ///
  /// In en, this message translates to:
  /// **'Midnight'**
  String get midnight;

  /// No description provided for @mint.
  ///
  /// In en, this message translates to:
  /// **'Mint'**
  String get mint;

  /// No description provided for @mist.
  ///
  /// In en, this message translates to:
  /// **'Mist'**
  String get mist;

  /// No description provided for @moveHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Move History'**
  String get moveHistoryTitle;

  /// No description provided for @moveListEmpty.
  ///
  /// In en, this message translates to:
  /// **'Moves will appear here'**
  String get moveListEmpty;

  /// No description provided for @ocean.
  ///
  /// In en, this message translates to:
  /// **'Ocean'**
  String get ocean;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @paper.
  ///
  /// In en, this message translates to:
  /// **'Paper'**
  String get paper;

  /// No description provided for @quickSelect.
  ///
  /// In en, this message translates to:
  /// **'Quick Select'**
  String get quickSelect;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @resetAllSettings.
  ///
  /// In en, this message translates to:
  /// **'Reset all settings'**
  String get resetAllSettings;

  /// No description provided for @resetSettingsMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reset all settings to their defaults?'**
  String get resetSettingsMessage;

  /// No description provided for @resetSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Settings?'**
  String get resetSettingsTitle;

  /// No description provided for @rosewood.
  ///
  /// In en, this message translates to:
  /// **'Rosewood'**
  String get rosewood;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @sky.
  ///
  /// In en, this message translates to:
  /// **'Sky'**
  String get sky;

  /// No description provided for @slate.
  ///
  /// In en, this message translates to:
  /// **'Slate'**
  String get slate;

  /// No description provided for @uiSection.
  ///
  /// In en, this message translates to:
  /// **'UI'**
  String get uiSection;

  /// No description provided for @walnut.
  ///
  /// In en, this message translates to:
  /// **'Walnut'**
  String get walnut;

  /// No description provided for @wood.
  ///
  /// In en, this message translates to:
  /// **'Oak'**
  String get wood;

  /// No description provided for @engines.
  ///
  /// In en, this message translates to:
  /// **'Engines'**
  String get engines;

  /// No description provided for @engine.
  ///
  /// In en, this message translates to:
  /// **'Engine'**
  String get engine;

  /// No description provided for @tournament.
  ///
  /// In en, this message translates to:
  /// **'Tournament'**
  String get tournament;

  /// No description provided for @liveGames.
  ///
  /// In en, this message translates to:
  /// **'Live games'**
  String get liveGames;

  /// No description provided for @addEngine.
  ///
  /// In en, this message translates to:
  /// **'Add engine'**
  String get addEngine;

  /// No description provided for @noEnginesYet.
  ///
  /// In en, this message translates to:
  /// **'No engines yet: add one with \"Add engine\".'**
  String get noEnginesYet;

  /// No description provided for @selectEngineHint.
  ///
  /// In en, this message translates to:
  /// **'Select an engine on the left to edit it.'**
  String get selectEngineHint;

  /// No description provided for @noCommand.
  ///
  /// In en, this message translates to:
  /// **'no command'**
  String get noCommand;

  /// No description provided for @engineName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get engineName;

  /// No description provided for @engineCommand.
  ///
  /// In en, this message translates to:
  /// **'Command (executable and arguments)'**
  String get engineCommand;

  /// No description provided for @engineDirectory.
  ///
  /// In en, this message translates to:
  /// **'Working directory'**
  String get engineDirectory;

  /// No description provided for @engineOwnTimeControl.
  ///
  /// In en, this message translates to:
  /// **'Own time control'**
  String get engineOwnTimeControl;

  /// No description provided for @engineOwnTimeControlHint.
  ///
  /// In en, this message translates to:
  /// **'Seconds + increment; empty = the tournament\'s · nodes=100000'**
  String get engineOwnTimeControlHint;

  /// No description provided for @engineRestart.
  ///
  /// In en, this message translates to:
  /// **'New process every game'**
  String get engineRestart;

  /// No description provided for @engineRestartSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start the engine afresh for each game'**
  String get engineRestartSubtitle;

  /// No description provided for @nnue.
  ///
  /// In en, this message translates to:
  /// **'NNUE'**
  String get nnue;

  /// No description provided for @nnueOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get nnueOnSubtitle;

  /// No description provided for @nnueOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off: plays as \"{name}\"'**
  String nnueOffSubtitle(String name);

  /// No description provided for @readOptions.
  ///
  /// In en, this message translates to:
  /// **'Read options from the engine'**
  String get readOptions;

  /// No description provided for @readOptionsAgain.
  ///
  /// In en, this message translates to:
  /// **'Read options again'**
  String get readOptionsAgain;

  /// No description provided for @readingOptions.
  ///
  /// In en, this message translates to:
  /// **'Reading options…'**
  String get readingOptions;

  /// No description provided for @uciOptions.
  ///
  /// In en, this message translates to:
  /// **'UCI options'**
  String get uciOptions;

  /// No description provided for @uciOptionsHint.
  ///
  /// In en, this message translates to:
  /// **'Changed options (*) are sent to the engine. After changing VariantPath, read the options again.'**
  String get uciOptionsHint;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @removeEngineTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove engine?'**
  String get removeEngineTitle;

  /// No description provided for @removeEngineMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} will be removed from the list and from the tournament.'**
  String removeEngineMessage(String name);

  /// No description provided for @choose.
  ///
  /// In en, this message translates to:
  /// **'Choose…'**
  String get choose;

  /// No description provided for @akharaBinary.
  ///
  /// In en, this message translates to:
  /// **'akhara binary'**
  String get akharaBinary;

  /// No description provided for @akharaBinaryAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Empty = found automatically'**
  String get akharaBinaryAutomatic;

  /// No description provided for @akharaUsing.
  ///
  /// In en, this message translates to:
  /// **'Using {path}'**
  String akharaUsing(String path);

  /// No description provided for @akharaNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found: choose the akhara binary'**
  String get akharaNotFound;

  /// No description provided for @playingEngines.
  ///
  /// In en, this message translates to:
  /// **'Engines in play order'**
  String get playingEngines;

  /// No description provided for @playingEnginesHint.
  ///
  /// In en, this message translates to:
  /// **'Tap an engine to add it or take it out. The gear opens its settings; the copy button adds a second one to set up differently.'**
  String get playingEnginesHint;

  /// No description provided for @noEnginesForTournament.
  ///
  /// In en, this message translates to:
  /// **'No engines yet: add them under Engines.'**
  String get noEnginesForTournament;

  /// No description provided for @ownTimeControlValue.
  ///
  /// In en, this message translates to:
  /// **'Own time control {tc}'**
  String ownTimeControlValue(String tc);

  /// No description provided for @format.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get format;

  /// No description provided for @roundRobin.
  ///
  /// In en, this message translates to:
  /// **'Round robin'**
  String get roundRobin;

  /// No description provided for @gauntlet.
  ///
  /// In en, this message translates to:
  /// **'Gauntlet'**
  String get gauntlet;

  /// No description provided for @roundRobinHint.
  ///
  /// In en, this message translates to:
  /// **'Every engine plays every other.'**
  String get roundRobinHint;

  /// No description provided for @gauntletHint.
  ///
  /// In en, this message translates to:
  /// **'The first engine plays each of the others; the others do not play each other.'**
  String get gauntletHint;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @gameSettings.
  ///
  /// In en, this message translates to:
  /// **'Game settings'**
  String get gameSettings;

  /// No description provided for @games.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get games;

  /// No description provided for @engineSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the gear on an engine to set it up here: strength, NNUE, other options.'**
  String get engineSettingsHint;

  /// No description provided for @rounds.
  ///
  /// In en, this message translates to:
  /// **'Rounds'**
  String get rounds;

  /// No description provided for @gamesAtOnce.
  ///
  /// In en, this message translates to:
  /// **'Games at once'**
  String get gamesAtOnce;

  /// No description provided for @event.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get event;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @timeControl.
  ///
  /// In en, this message translates to:
  /// **'Time control'**
  String get timeControl;

  /// No description provided for @timeControlHint.
  ///
  /// In en, this message translates to:
  /// **'Seconds + increment, e.g. 10+0.1'**
  String get timeControlHint;

  /// No description provided for @timeMargin.
  ///
  /// In en, this message translates to:
  /// **'Margin (ms)'**
  String get timeMargin;

  /// No description provided for @openings.
  ///
  /// In en, this message translates to:
  /// **'Openings'**
  String get openings;

  /// No description provided for @openingsFile.
  ///
  /// In en, this message translates to:
  /// **'FEN / EPD file'**
  String get openingsFile;

  /// No description provided for @openingsFileHint.
  ///
  /// In en, this message translates to:
  /// **'Empty = the orthodox start'**
  String get openingsFileHint;

  /// No description provided for @gameVariant.
  ///
  /// In en, this message translates to:
  /// **'Game'**
  String get gameVariant;

  /// No description provided for @akharaGame.
  ///
  /// In en, this message translates to:
  /// **'Akhara: the 17 pieces'**
  String get akharaGame;

  /// No description provided for @variantHint.
  ///
  /// In en, this message translates to:
  /// **'Another game is judged by Fairy-Stockfish\'s rules; UCI engines get UCI_Variant (and VariantPath), xboard engines “variant NAME”'**
  String get variantHint;

  /// No description provided for @variantFile.
  ///
  /// In en, this message translates to:
  /// **'Variants file'**
  String get variantFile;

  /// No description provided for @variantFileHint.
  ///
  /// In en, this message translates to:
  /// **'A variants.ini; its games join the list'**
  String get variantFileHint;

  /// No description provided for @randomOrder.
  ///
  /// In en, this message translates to:
  /// **'Random order'**
  String get randomOrder;

  /// No description provided for @randomOrderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle the openings once, by the seed'**
  String get randomOrderSubtitle;

  /// No description provided for @seed.
  ///
  /// In en, this message translates to:
  /// **'Seed'**
  String get seed;

  /// No description provided for @seedHint.
  ///
  /// In en, this message translates to:
  /// **'Empty = random'**
  String get seedHint;

  /// No description provided for @adjudication.
  ///
  /// In en, this message translates to:
  /// **'Adjudication'**
  String get adjudication;

  /// No description provided for @adjudicationHint.
  ///
  /// In en, this message translates to:
  /// **'0 = off. Scores in centipawns.'**
  String get adjudicationHint;

  /// No description provided for @drawFromMove.
  ///
  /// In en, this message translates to:
  /// **'Draw from move'**
  String get drawFromMove;

  /// No description provided for @drawMoves.
  ///
  /// In en, this message translates to:
  /// **'Draw: moves'**
  String get drawMoves;

  /// No description provided for @drawScore.
  ///
  /// In en, this message translates to:
  /// **'Draw: |score|'**
  String get drawScore;

  /// No description provided for @resignMoves.
  ///
  /// In en, this message translates to:
  /// **'Resign: moves'**
  String get resignMoves;

  /// No description provided for @resignScore.
  ///
  /// In en, this message translates to:
  /// **'Resign: score'**
  String get resignScore;

  /// No description provided for @maxMoves.
  ///
  /// In en, this message translates to:
  /// **'Max moves'**
  String get maxMoves;

  /// No description provided for @sprt.
  ///
  /// In en, this message translates to:
  /// **'SPRT'**
  String get sprt;

  /// No description provided for @sprtSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Two engines; the rounds are the upper bound'**
  String get sprtSubtitle;

  /// No description provided for @sprtGain.
  ///
  /// In en, this message translates to:
  /// **'Gain'**
  String get sprtGain;

  /// No description provided for @sprtNoRegression.
  ///
  /// In en, this message translates to:
  /// **'No regression'**
  String get sprtNoRegression;

  /// No description provided for @sprtGainHint.
  ///
  /// In en, this message translates to:
  /// **'Is the first engine stronger than the second? For a change meant to add strength.'**
  String get sprtGainHint;

  /// No description provided for @sprtNoRegressionHint.
  ///
  /// In en, this message translates to:
  /// **'Is the first engine no weaker than the second? For a fix or a clean-up.'**
  String get sprtNoRegressionHint;

  /// No description provided for @pgnFile.
  ///
  /// In en, this message translates to:
  /// **'Append games to'**
  String get pgnFile;

  /// No description provided for @pgnFileHint.
  ///
  /// In en, this message translates to:
  /// **'Empty = none; Live games can save them too'**
  String get pgnFileHint;

  /// No description provided for @tournamentRunning.
  ///
  /// In en, this message translates to:
  /// **'A tournament is running.'**
  String get tournamentRunning;

  /// No description provided for @problemNoAkhara.
  ///
  /// In en, this message translates to:
  /// **'akhara binary not found: set its path in Settings.'**
  String get problemNoAkhara;

  /// No description provided for @problemTooFewEngines.
  ///
  /// In en, this message translates to:
  /// **'Select at least two engines.'**
  String get problemTooFewEngines;

  /// No description provided for @problemSameName.
  ///
  /// In en, this message translates to:
  /// **'Two selected engines have the same name.'**
  String get problemSameName;

  /// No description provided for @problemSprtNeedsTwo.
  ///
  /// In en, this message translates to:
  /// **'SPRT needs exactly two engines.'**
  String get problemSprtNeedsTwo;

  /// No description provided for @problemMixedProtocols.
  ///
  /// In en, this message translates to:
  /// **'Every engine must speak the same protocol: set all of them to UCI or all to xboard.'**
  String get problemMixedProtocols;

  /// No description provided for @noTournamentYet.
  ///
  /// In en, this message translates to:
  /// **'No tournament yet: set one up under Tournament.'**
  String get noTournamentYet;

  /// No description provided for @statusRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get statusRunning;

  /// No description provided for @statusStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting'**
  String get statusStarting;

  /// No description provided for @statusFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get statusFinished;

  /// No description provided for @statusStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get statusStopped;

  /// No description provided for @statusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get statusPaused;

  /// No description provided for @statusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get statusFailed;

  /// No description provided for @gamesProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} games'**
  String gamesProgress(int done, String total);

  /// No description provided for @seedValue.
  ///
  /// In en, this message translates to:
  /// **'Seed {seed}'**
  String seedValue(int seed);

  /// No description provided for @gameAndRound.
  ///
  /// In en, this message translates to:
  /// **'Game {number} · round {round}'**
  String gameAndRound(int number, String round);

  /// No description provided for @startPosition.
  ///
  /// In en, this message translates to:
  /// **'Start position'**
  String get startPosition;

  /// No description provided for @moveInfo.
  ///
  /// In en, this message translates to:
  /// **'Move {number}: {san} ({ms} ms)'**
  String moveInfo(int number, String san, int ms);

  /// No description provided for @standings.
  ///
  /// In en, this message translates to:
  /// **'Standings'**
  String get standings;

  /// No description provided for @pointsShort.
  ///
  /// In en, this message translates to:
  /// **'Pts'**
  String get pointsShort;

  /// No description provided for @winDrawLossShort.
  ///
  /// In en, this message translates to:
  /// **'W-D-L'**
  String get winDrawLossShort;

  /// No description provided for @sprtAccepted.
  ///
  /// In en, this message translates to:
  /// **'{hypothesis} accepted'**
  String sprtAccepted(String hypothesis);

  /// No description provided for @finishedGames.
  ///
  /// In en, this message translates to:
  /// **'Finished games'**
  String get finishedGames;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @pauseTournament.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pauseTournament;

  /// No description provided for @resumeTournament.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resumeTournament;

  /// No description provided for @savePgn.
  ///
  /// In en, this message translates to:
  /// **'Save PGN'**
  String get savePgn;

  /// No description provided for @startTournament.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startTournament;

  /// No description provided for @skipOnboarding.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipOnboarding;

  /// No description provided for @onboardingTabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get onboardingTabOverview;

  /// No description provided for @onboardingTabPieces.
  ///
  /// In en, this message translates to:
  /// **'Pieces'**
  String get onboardingTabPieces;

  /// No description provided for @onboardingSectionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Sections'**
  String get onboardingSectionsLabel;

  /// No description provided for @onboardingOverviewHighlightsTitle.
  ///
  /// In en, this message translates to:
  /// **'What to expect'**
  String get onboardingOverviewHighlightsTitle;

  /// No description provided for @onboardingPieceKnightLeaps.
  ///
  /// In en, this message translates to:
  /// **'Knight leaps'**
  String get onboardingPieceKnightLeaps;

  /// No description provided for @rulesAtAGlance.
  ///
  /// In en, this message translates to:
  /// **'Rules At A Glance'**
  String get rulesAtAGlance;

  /// No description provided for @learnAkhara.
  ///
  /// In en, this message translates to:
  /// **'Learn Akhara'**
  String get learnAkhara;

  /// No description provided for @guideFeaturePieces.
  ///
  /// In en, this message translates to:
  /// **'17 pieces'**
  String get guideFeaturePieces;

  /// No description provided for @guideFeatureEngines.
  ///
  /// In en, this message translates to:
  /// **'UCI · xboard'**
  String get guideFeatureEngines;

  /// No description provided for @guideFeatureLive.
  ///
  /// In en, this message translates to:
  /// **'Live standings'**
  String get guideFeatureLive;

  /// No description provided for @guideOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'An arena where chess engines play each other.'**
  String get guideOverviewTitle;

  /// No description provided for @guideOverviewBody.
  ///
  /// In en, this message translates to:
  /// **'Akhara runs matches and tournaments between UCI or xboard engines, on the 17-piece base or any Fairy-Stockfish variant; it does not play itself. The referee checks every move — Fairy-Stockfish is built into it and judges each variant by its own rules — and you watch the games live and keep them as PGN.'**
  String get guideOverviewBody;

  /// No description provided for @guideHighlightOne.
  ///
  /// In en, this message translates to:
  /// **'Add an engine once under Engines, UCI or xboard: Akhara reads its options and keeps your settings.'**
  String get guideHighlightOne;

  /// No description provided for @guideHighlightTwo.
  ///
  /// In en, this message translates to:
  /// **'Set up a round robin or a gauntlet under Tournament and press Start.'**
  String get guideHighlightTwo;

  /// No description provided for @guideHighlightThree.
  ///
  /// In en, this message translates to:
  /// **'Follow every game under Live games: board, clocks, standings with Elo, and the PGN to save.'**
  String get guideHighlightThree;

  /// No description provided for @guidePiecesTitle.
  ///
  /// In en, this message translates to:
  /// **'Seventeen pieces from three simple parts.'**
  String get guidePiecesTitle;

  /// No description provided for @guidePiecesBody.
  ///
  /// In en, this message translates to:
  /// **'Orthogonally a piece moves not at all, one step (W) or any distance (R); diagonally not at all, one step (F) or any distance (B); and it leaps like a knight (N) or not. 3 × 3 × 2 − 1 = 17: the king, queen, rook, bishop and knight, and twelve more.'**
  String get guidePiecesBody;

  /// No description provided for @guidePieceOrthStep.
  ///
  /// In en, this message translates to:
  /// **'One step orthogonally (W)'**
  String get guidePieceOrthStep;

  /// No description provided for @guidePieceOrthSlide.
  ///
  /// In en, this message translates to:
  /// **'Any distance orthogonally (R)'**
  String get guidePieceOrthSlide;

  /// No description provided for @guidePieceDiagStep.
  ///
  /// In en, this message translates to:
  /// **'One step diagonally (F)'**
  String get guidePieceDiagStep;

  /// No description provided for @guidePieceDiagSlide.
  ///
  /// In en, this message translates to:
  /// **'Any distance diagonally (B)'**
  String get guidePieceDiagSlide;

  /// No description provided for @guidePieceKnight.
  ///
  /// In en, this message translates to:
  /// **'Leaps like a knight (N)'**
  String get guidePieceKnight;

  /// No description provided for @guidePieceRoyal.
  ///
  /// In en, this message translates to:
  /// **'Royal: must never be left in check'**
  String get guidePieceRoyal;

  /// No description provided for @guidePieceLetter.
  ///
  /// In en, this message translates to:
  /// **'FEN letter {letter}'**
  String guidePieceLetter(String letter);

  /// No description provided for @guideStepsAndSlides.
  ///
  /// In en, this message translates to:
  /// **'Steps and slides'**
  String get guideStepsAndSlides;

  /// No description provided for @guideRuleOne.
  ///
  /// In en, this message translates to:
  /// **'Otherwise the rules of chess: check, checkmate, stalemate and repetition work as usual.'**
  String get guideRuleOne;

  /// No description provided for @guideRuleTwo.
  ///
  /// In en, this message translates to:
  /// **'A side that does not start with the orthodox army plays variant rules: no castling, pawns also promote to A, C and M, and each pawn may make one double step from any rank.'**
  String get guideRuleTwo;

  /// No description provided for @guideRuleThree.
  ///
  /// In en, this message translates to:
  /// **'Pawns never promote to the nine new pieces; with them on the board the fifty-move and insufficient-material rules are off.'**
  String get guideRuleThree;

  /// No description provided for @guideEnginesTitle.
  ///
  /// In en, this message translates to:
  /// **'Add an engine once, use it in every tournament.'**
  String get guideEnginesTitle;

  /// No description provided for @guideEnginesBody.
  ///
  /// In en, this message translates to:
  /// **'An engine is a program that speaks UCI or xboard. Akhara starts it as a separate process, reads the options it offers, sends the ones you change and replaces it if it fails.'**
  String get guideEnginesBody;

  /// No description provided for @guideEnginesStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'Adding an engine'**
  String get guideEnginesStepsTitle;

  /// No description provided for @guideEnginesStepOne.
  ///
  /// In en, this message translates to:
  /// **'Press Add engine and choose the engine\'s program file: Akhara finds out its protocol (UCI or xboard), its name and its options. If it needs arguments, add them to the command.'**
  String get guideEnginesStepOne;

  /// No description provided for @guideEnginesStepTwo.
  ///
  /// In en, this message translates to:
  /// **'The options (UCI option, xboard feature option) appear below, and those you change are marked with *. Read options again asks the engine anew.'**
  String get guideEnginesStepTwo;

  /// No description provided for @guideEnginesStepThree.
  ///
  /// In en, this message translates to:
  /// **'Fairy-Stockfish learns the 17 pieces from a variant file: set VariantPath to akhara17.ini and UCI_Variant to akhara17sides, then read the options again. Over xboard, set VariantPath the same way and Variant to akhara17sides.'**
  String get guideEnginesStepThree;

  /// No description provided for @guideEnginesStepFour.
  ///
  /// In en, this message translates to:
  /// **'An engine can have its own time control, start afresh for every game, or play with NNUE off under its own name.'**
  String get guideEnginesStepFour;

  /// No description provided for @guideTournamentTitle.
  ///
  /// In en, this message translates to:
  /// **'A tournament in two steps.'**
  String get guideTournamentTitle;

  /// No description provided for @guideTournamentBody.
  ///
  /// In en, this message translates to:
  /// **'First the format and the engines that play, then the settings of the games. Start turns gold once the setup is ready.'**
  String get guideTournamentBody;

  /// No description provided for @guideTournamentEnginesTitle.
  ///
  /// In en, this message translates to:
  /// **'Format and engines'**
  String get guideTournamentEnginesTitle;

  /// No description provided for @guideTournamentEnginesOne.
  ///
  /// In en, this message translates to:
  /// **'Round robin: every engine plays every other. Gauntlet: the first engine plays each of the others.'**
  String get guideTournamentEnginesOne;

  /// No description provided for @guideTournamentEnginesTwo.
  ///
  /// In en, this message translates to:
  /// **'Tap an engine to bring it in or take it out. The gear opens its settings beside the list; the copy button adds a second one with other settings, for example without NNUE.'**
  String get guideTournamentEnginesTwo;

  /// No description provided for @guideTournamentGamesGame.
  ///
  /// In en, this message translates to:
  /// **'Game: the 17-piece base or any Fairy-Stockfish variant, built in or from a variants.ini. Fairy-Stockfish judges it by its rules, and the engines are told the game: UCI_Variant and VariantPath, or xboard\'s variant.'**
  String get guideTournamentGamesGame;

  /// No description provided for @guideTournamentGamesOne.
  ///
  /// In en, this message translates to:
  /// **'Rounds, and how many games run at once.'**
  String get guideTournamentGamesOne;

  /// No description provided for @guideTournamentGamesTwo.
  ///
  /// In en, this message translates to:
  /// **'Time control in seconds + increment, e.g. 10+0.1.'**
  String get guideTournamentGamesTwo;

  /// No description provided for @guideTournamentGamesThree.
  ///
  /// In en, this message translates to:
  /// **'Openings: Akhara\'s own, the armies of the 17 pieces, or a FEN or EPD file, in order or shuffled by the seed.'**
  String get guideTournamentGamesThree;

  /// No description provided for @guideTournamentGamesFour.
  ///
  /// In en, this message translates to:
  /// **'Adjudication ends clear games early: a draw or a resignation once the scores agree for a number of moves.'**
  String get guideTournamentGamesFour;

  /// No description provided for @guideTournamentGamesFive.
  ///
  /// In en, this message translates to:
  /// **'SPRT with two engines stops the match as soon as the test decides.'**
  String get guideTournamentGamesFive;

  /// No description provided for @guideLiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Watch every game as it is played.'**
  String get guideLiveTitle;

  /// No description provided for @guideLiveBody.
  ///
  /// In en, this message translates to:
  /// **'Live games shows the running tournament: the board of the game you pick, both clocks, the moves, and the standings as they change.'**
  String get guideLiveBody;

  /// No description provided for @guideLiveResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Standings and results'**
  String get guideLiveResultsTitle;

  /// No description provided for @guideLiveResultsOne.
  ///
  /// In en, this message translates to:
  /// **'Standings give points, wins-draws-losses and Elo with its error; with SPRT a bar shows how far the test has come.'**
  String get guideLiveResultsOne;

  /// No description provided for @guideLiveResultsTwo.
  ///
  /// In en, this message translates to:
  /// **'Finished games collect in a table; tap one to replay it on the board.'**
  String get guideLiveResultsTwo;

  /// No description provided for @guideLiveResultsThree.
  ///
  /// In en, this message translates to:
  /// **'Pause holds the tournament and Stop ends it; Save PGN keeps the finished games.'**
  String get guideLiveResultsThree;

  /// No description provided for @guideLiveKeysTitle.
  ///
  /// In en, this message translates to:
  /// **'Keyboard'**
  String get guideLiveKeysTitle;

  /// No description provided for @guideLiveKeysOne.
  ///
  /// In en, this message translates to:
  /// **'← and → step through the moves; Home and End jump to the start and to the last move.'**
  String get guideLiveKeysOne;

  /// No description provided for @guideLiveKeysTwo.
  ///
  /// In en, this message translates to:
  /// **'Space stops the board on the current move, or follows the game again.'**
  String get guideLiveKeysTwo;

  /// No description provided for @engineProtocol.
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get engineProtocol;

  /// No description provided for @engineVariant.
  ///
  /// In en, this message translates to:
  /// **'Variant'**
  String get engineVariant;

  /// No description provided for @engineVariantHint.
  ///
  /// In en, this message translates to:
  /// **'xboard: sent as “variant NAME” before every game'**
  String get engineVariantHint;

  /// No description provided for @onboardingTabProtocols.
  ///
  /// In en, this message translates to:
  /// **'Protocols'**
  String get onboardingTabProtocols;

  /// No description provided for @guideProtocolsTitle.
  ///
  /// In en, this message translates to:
  /// **'The commands between Akhara and an engine.'**
  String get guideProtocolsTitle;

  /// No description provided for @guideProtocolsBody.
  ///
  /// In en, this message translates to:
  /// **'Each engine speaks UCI or xboard (CECP), as set in its Protocol; moves go both ways in coordinates (e2e4, e7e8q, e1g1). Every command of both protocols: a filled dot marks what Akhara uses, a hollow one what it does not.'**
  String get guideProtocolsBody;

  /// No description provided for @guideTermsTab.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get guideTermsTab;

  /// No description provided for @guideTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'The words of engine matches, in plain language.'**
  String get guideTermsTitle;

  /// No description provided for @guideTermsBody.
  ///
  /// In en, this message translates to:
  /// **'What the settings, the standings and the test bar mean, and the chess rules that end a game.'**
  String get guideTermsBody;

  /// No description provided for @termSprt.
  ///
  /// In en, this message translates to:
  /// **'Sequential probability ratio test: a match of two engines that stops as soon as the result is clear, instead of after a fixed number of games.'**
  String get termSprt;

  /// No description provided for @termHypotheses.
  ///
  /// In en, this message translates to:
  /// **'The two answers the test chooses between. H0: the first engine is stronger than the second by elo0 only; H1: by elo1.'**
  String get termHypotheses;

  /// No description provided for @termBounds.
  ///
  /// In en, this message translates to:
  /// **'The bounds, in Elo, for the first engine. [0, 5] asks whether a new version gains; [-5, 0], whether it is no weaker. The closer the bounds, the more games it takes.'**
  String get termBounds;

  /// No description provided for @termErrors.
  ///
  /// In en, this message translates to:
  /// **'The accepted chances of a wrong verdict: alpha, of taking H1 when H0 is true; beta, of taking H0 when H1 is true. 0.05 is 5%.'**
  String get termErrors;

  /// No description provided for @termLlr.
  ///
  /// In en, this message translates to:
  /// **'Log-likelihood ratio: how strongly the games speak for H1 against H0. At the upper bound H1 is accepted, at the lower one H0; with alpha and beta of 0.05 they are ±2.94. The bar in Live games shows it.'**
  String get termLlr;

  /// No description provided for @termRounds.
  ///
  /// In en, this message translates to:
  /// **'With SPRT, the most the match can last. If they run out before a bound is reached, the test has no verdict.'**
  String get termRounds;

  /// No description provided for @termElo.
  ///
  /// In en, this message translates to:
  /// **'Difference in strength, worked out from the score: 0 is an even 50%, +100 about 64%, +200 about 76%. In the standings, against the engine\'s opponents in this tournament.'**
  String get termElo;

  /// No description provided for @termMargin.
  ///
  /// In en, this message translates to:
  /// **'The error of the Elo, at 95% confidence. While it is larger than the Elo itself, the result does not yet show who is stronger.'**
  String get termMargin;

  /// No description provided for @termWdl.
  ///
  /// In en, this message translates to:
  /// **'Wins, draws and losses. A win is 1 point, a draw ½.'**
  String get termWdl;

  /// No description provided for @termLos.
  ///
  /// In en, this message translates to:
  /// **'Likelihood of superiority: the chance that the engine is stronger than its opponents, from its wins and losses. The akhara command line prints it.'**
  String get termLos;

  /// No description provided for @termTimeControl.
  ///
  /// In en, this message translates to:
  /// **'The time each engine has. 10+0.1 is 10 seconds for the game and 0.1 more for every move.'**
  String get termTimeControl;

  /// No description provided for @termTimeMargin.
  ///
  /// In en, this message translates to:
  /// **'How far an engine may overstep its clock before it loses on time.'**
  String get termTimeMargin;

  /// No description provided for @termOpenings.
  ///
  /// In en, this message translates to:
  /// **'Positions the games start from, so that they differ. Each is played twice with colours swapped, so neither engine gains from it.'**
  String get termOpenings;

  /// No description provided for @termAdjudication.
  ///
  /// In en, this message translates to:
  /// **'Ending a game early by the engines\' own scores: a draw when both see equality, a loss for the one that sees its position as lost.'**
  String get termAdjudication;

  /// No description provided for @termCp.
  ///
  /// In en, this message translates to:
  /// **'Centipawn, a hundredth of a pawn: a score of 150 is an advantage of a pawn and a half.'**
  String get termCp;

  /// No description provided for @termNnue.
  ///
  /// In en, this message translates to:
  /// **'A small neural network an engine evaluates positions with, on the processor. Without it the engine uses its hand-written evaluation, if it has one.'**
  String get termNnue;

  /// No description provided for @termDepthName.
  ///
  /// In en, this message translates to:
  /// **'Depth'**
  String get termDepthName;

  /// No description provided for @termDepth.
  ///
  /// In en, this message translates to:
  /// **'How many plies ahead the engine has searched. A ply is a move by one side.'**
  String get termDepth;

  /// No description provided for @termFen.
  ///
  /// In en, this message translates to:
  /// **'A position in one line of text: the pieces, the side to move, castling rights. EPD is the same with notes added, used for lists of openings.'**
  String get termFen;

  /// No description provided for @termPgn.
  ///
  /// In en, this message translates to:
  /// **'Text format for games: the players, the result and the moves. Every chess program reads it.'**
  String get termPgn;

  /// No description provided for @termsChessTitle.
  ///
  /// In en, this message translates to:
  /// **'Chess rules'**
  String get termsChessTitle;

  /// No description provided for @termStalemateName.
  ///
  /// In en, this message translates to:
  /// **'Stalemate'**
  String get termStalemateName;

  /// No description provided for @termStalemate.
  ///
  /// In en, this message translates to:
  /// **'The side to move has no legal move and is not in check: a draw.'**
  String get termStalemate;

  /// No description provided for @termRepetitionName.
  ///
  /// In en, this message translates to:
  /// **'Threefold repetition'**
  String get termRepetitionName;

  /// No description provided for @termRepetition.
  ///
  /// In en, this message translates to:
  /// **'The same position occurs for the third time: a draw.'**
  String get termRepetition;

  /// No description provided for @termFiftyName.
  ///
  /// In en, this message translates to:
  /// **'Fifty-move rule'**
  String get termFiftyName;

  /// No description provided for @termFifty.
  ///
  /// In en, this message translates to:
  /// **'Fifty moves by each side without a capture or a pawn move: a draw.'**
  String get termFifty;

  /// No description provided for @termMaterialName.
  ///
  /// In en, this message translates to:
  /// **'Insufficient material'**
  String get termMaterialName;

  /// No description provided for @termMaterial.
  ///
  /// In en, this message translates to:
  /// **'Neither side has the pieces left to checkmate, for example king against king: a draw.'**
  String get termMaterial;

  /// No description provided for @termPromotionName.
  ///
  /// In en, this message translates to:
  /// **'Promotion'**
  String get termPromotionName;

  /// No description provided for @termPromotion.
  ///
  /// In en, this message translates to:
  /// **'A pawn that reaches the last rank becomes another piece.'**
  String get termPromotion;

  /// No description provided for @termCastlingName.
  ///
  /// In en, this message translates to:
  /// **'Castling'**
  String get termCastlingName;

  /// No description provided for @termCastling.
  ///
  /// In en, this message translates to:
  /// **'The king and a rook move together, if neither has moved, nothing stands between them and the king does not pass through check.'**
  String get termCastling;

  /// No description provided for @termEnPassantName.
  ///
  /// In en, this message translates to:
  /// **'En passant'**
  String get termEnPassantName;

  /// No description provided for @termEnPassant.
  ///
  /// In en, this message translates to:
  /// **'A pawn that has just made a double step can be captured as if it had made a single one, on the very next move only.'**
  String get termEnPassant;

  /// No description provided for @protoUciToEngine.
  ///
  /// In en, this message translates to:
  /// **'UCI: to the engine'**
  String get protoUciToEngine;

  /// No description provided for @protoUciFromEngine.
  ///
  /// In en, this message translates to:
  /// **'UCI: from the engine'**
  String get protoUciFromEngine;

  /// No description provided for @protoXboardToEngine.
  ///
  /// In en, this message translates to:
  /// **'xboard: to the engine'**
  String get protoXboardToEngine;

  /// No description provided for @protoXboardFromEngine.
  ///
  /// In en, this message translates to:
  /// **'xboard: from the engine'**
  String get protoXboardFromEngine;

  /// No description provided for @protoXboardFeatures.
  ///
  /// In en, this message translates to:
  /// **'xboard: features'**
  String get protoXboardFeatures;

  /// No description provided for @protoUci1.
  ///
  /// In en, this message translates to:
  /// **'switch to UCI; the engine answers id, option and uciok'**
  String get protoUci1;

  /// No description provided for @protoUci2.
  ///
  /// In en, this message translates to:
  /// **'extra information from the engine'**
  String get protoUci2;

  /// No description provided for @protoUci3.
  ///
  /// In en, this message translates to:
  /// **'wait until the engine is ready (readyok)'**
  String get protoUci3;

  /// No description provided for @protoUci4.
  ///
  /// In en, this message translates to:
  /// **'set an option; Akhara sends the ones you changed'**
  String get protoUci4;

  /// No description provided for @protoUci5.
  ///
  /// In en, this message translates to:
  /// **'register a copy-protected engine'**
  String get protoUci5;

  /// No description provided for @protoUci6.
  ///
  /// In en, this message translates to:
  /// **'the next position is from a new game'**
  String get protoUci6;

  /// No description provided for @protoUci7.
  ///
  /// In en, this message translates to:
  /// **'the position; Akhara sends fen and every move from the start'**
  String get protoUci7;

  /// No description provided for @protoUci8.
  ///
  /// In en, this message translates to:
  /// **'search with both clocks and increments in milliseconds'**
  String get protoUci8;

  /// No description provided for @protoUci9.
  ///
  /// In en, this message translates to:
  /// **'moves until the next time control'**
  String get protoUci9;

  /// No description provided for @protoUci10.
  ///
  /// In en, this message translates to:
  /// **'search to a depth, a number of nodes or a mate'**
  String get protoUci10;

  /// No description provided for @protoUci11.
  ///
  /// In en, this message translates to:
  /// **'search exactly this long'**
  String get protoUci11;

  /// No description provided for @protoUci12.
  ///
  /// In en, this message translates to:
  /// **'search until stop'**
  String get protoUci12;

  /// No description provided for @protoUci13.
  ///
  /// In en, this message translates to:
  /// **'search only these moves'**
  String get protoUci13;

  /// No description provided for @protoUci14.
  ///
  /// In en, this message translates to:
  /// **'think on the opponent\'s time'**
  String get protoUci14;

  /// No description provided for @protoUci15.
  ///
  /// In en, this message translates to:
  /// **'stop the search now'**
  String get protoUci15;

  /// No description provided for @protoUci16.
  ///
  /// In en, this message translates to:
  /// **'the opponent played the expected move'**
  String get protoUci16;

  /// No description provided for @protoUci17.
  ///
  /// In en, this message translates to:
  /// **'exit; Akhara stops the process half a second later'**
  String get protoUci17;

  /// No description provided for @protoUci18.
  ///
  /// In en, this message translates to:
  /// **'the engine\'s name and author'**
  String get protoUci18;

  /// No description provided for @protoUci19.
  ///
  /// In en, this message translates to:
  /// **'end of the handshake'**
  String get protoUci19;

  /// No description provided for @protoUci20.
  ///
  /// In en, this message translates to:
  /// **'answer to isready'**
  String get protoUci20;

  /// No description provided for @protoUci21.
  ///
  /// In en, this message translates to:
  /// **'an option: check, spin, combo, string or button'**
  String get protoUci21;

  /// No description provided for @protoUci22.
  ///
  /// In en, this message translates to:
  /// **'the move; the referee checks it'**
  String get protoUci22;

  /// No description provided for @protoUci23.
  ///
  /// In en, this message translates to:
  /// **'the expected reply; ignored'**
  String get protoUci23;

  /// No description provided for @protoUci24.
  ///
  /// In en, this message translates to:
  /// **'the evaluation; the last one before the move counts for adjudication'**
  String get protoUci24;

  /// No description provided for @protoUci25.
  ///
  /// In en, this message translates to:
  /// **'marks the score as a bound; the mark is ignored'**
  String get protoUci25;

  /// No description provided for @protoUci26.
  ///
  /// In en, this message translates to:
  /// **'search depth'**
  String get protoUci26;

  /// No description provided for @protoUci27.
  ///
  /// In en, this message translates to:
  /// **'time, nodes and speed'**
  String get protoUci27;

  /// No description provided for @protoUci28.
  ///
  /// In en, this message translates to:
  /// **'the principal variation(s)'**
  String get protoUci28;

  /// No description provided for @protoUci29.
  ///
  /// In en, this message translates to:
  /// **'the move searched now'**
  String get protoUci29;

  /// No description provided for @protoUci30.
  ///
  /// In en, this message translates to:
  /// **'hash use, tablebase hits, CPU load'**
  String get protoUci30;

  /// No description provided for @protoUci31.
  ///
  /// In en, this message translates to:
  /// **'free text'**
  String get protoUci31;

  /// No description provided for @protoUci32.
  ///
  /// In en, this message translates to:
  /// **'refutations and the lines being searched'**
  String get protoUci32;

  /// No description provided for @protoUci33.
  ///
  /// In en, this message translates to:
  /// **'copy protection and registration status'**
  String get protoUci33;

  /// No description provided for @protoXb1.
  ///
  /// In en, this message translates to:
  /// **'switch to xboard mode'**
  String get protoXb1;

  /// No description provided for @protoXb2.
  ///
  /// In en, this message translates to:
  /// **'protocol version; Akhara sends 2 and waits 2 s for features; none: version 1'**
  String get protoXb2;

  /// No description provided for @protoXb3.
  ///
  /// In en, this message translates to:
  /// **'answer to a feature; Akhara accepts every one'**
  String get protoXb3;

  /// No description provided for @protoXb4.
  ///
  /// In en, this message translates to:
  /// **'new game from the start position'**
  String get protoXb4;

  /// No description provided for @protoXb5.
  ///
  /// In en, this message translates to:
  /// **'play this variant'**
  String get protoXb5;

  /// No description provided for @protoXb6.
  ///
  /// In en, this message translates to:
  /// **'make the moves given, do not think; Akhara keeps a version 2 engine here'**
  String get protoXb6;

  /// No description provided for @protoXb7.
  ///
  /// In en, this message translates to:
  /// **'think and move for the side to move'**
  String get protoXb7;

  /// No description provided for @protoXb8.
  ///
  /// In en, this message translates to:
  /// **'play the other side and wait'**
  String get protoXb8;

  /// No description provided for @protoXb9.
  ///
  /// In en, this message translates to:
  /// **'protocol 1: set the side to move and the engine\'s side'**
  String get protoXb9;

  /// No description provided for @protoXb10.
  ///
  /// In en, this message translates to:
  /// **'time control; Akhara sends level 0 MIN:SS INC'**
  String get protoXb10;

  /// No description provided for @protoXb11.
  ///
  /// In en, this message translates to:
  /// **'fixed seconds per move / fixed depth'**
  String get protoXb11;

  /// No description provided for @protoXb12.
  ///
  /// In en, this message translates to:
  /// **'count time in nodes'**
  String get protoXb12;

  /// No description provided for @protoXb13.
  ///
  /// In en, this message translates to:
  /// **'own and opponent\'s clock in centiseconds'**
  String get protoXb13;

  /// No description provided for @protoXb14.
  ///
  /// In en, this message translates to:
  /// **'the opponent\'s move; SAN after san=1'**
  String get protoXb14;

  /// No description provided for @protoXb15.
  ///
  /// In en, this message translates to:
  /// **'move now'**
  String get protoXb15;

  /// No description provided for @protoXb16.
  ///
  /// In en, this message translates to:
  /// **'wait for pong N'**
  String get protoXb16;

  /// No description provided for @protoXb17.
  ///
  /// In en, this message translates to:
  /// **'the opponent offers a draw'**
  String get protoXb17;

  /// No description provided for @protoXb18.
  ///
  /// In en, this message translates to:
  /// **'the game is over'**
  String get protoXb18;

  /// No description provided for @protoXb19.
  ///
  /// In en, this message translates to:
  /// **'set the position; Akhara sends it when the start is not orthodox'**
  String get protoXb19;

  /// No description provided for @protoXb20.
  ///
  /// In en, this message translates to:
  /// **'protocol 1: set up a position piece by piece'**
  String get protoXb20;

  /// No description provided for @protoXb21.
  ///
  /// In en, this message translates to:
  /// **'a hint / the book moves'**
  String get protoXb21;

  /// No description provided for @protoXb22.
  ///
  /// In en, this message translates to:
  /// **'take back one / two moves'**
  String get protoXb22;

  /// No description provided for @protoXb23.
  ///
  /// In en, this message translates to:
  /// **'pondering on / off; Akhara sends easy'**
  String get protoXb23;

  /// No description provided for @protoXb24.
  ///
  /// In en, this message translates to:
  /// **'thinking output on / off; Akhara sends post'**
  String get protoXb24;

  /// No description provided for @protoXb25.
  ///
  /// In en, this message translates to:
  /// **'analysis mode and leaving it'**
  String get protoXb25;

  /// No description provided for @protoXb26.
  ///
  /// In en, this message translates to:
  /// **'about the opponent and the chess server'**
  String get protoXb26;

  /// No description provided for @protoXb27.
  ///
  /// In en, this message translates to:
  /// **'halt and continue'**
  String get protoXb27;

  /// No description provided for @protoXb28.
  ///
  /// In en, this message translates to:
  /// **'memory, threads, endgame tables'**
  String get protoXb28;

  /// No description provided for @protoXb29.
  ///
  /// In en, this message translates to:
  /// **'set an option; Akhara sends the ones you changed, a check box as 1 or 0'**
  String get protoXb29;

  /// No description provided for @protoXb30.
  ///
  /// In en, this message translates to:
  /// **'analysis and board-highlight extras'**
  String get protoXb30;

  /// No description provided for @protoXb31.
  ///
  /// In en, this message translates to:
  /// **'exit'**
  String get protoXb31;

  /// No description provided for @protoXb32.
  ///
  /// In en, this message translates to:
  /// **'the engine\'s features; see below'**
  String get protoXb32;

  /// No description provided for @protoXb33.
  ///
  /// In en, this message translates to:
  /// **'the move: coordinates, O-O or SAN; Akhara translates it'**
  String get protoXb33;

  /// No description provided for @protoXb34.
  ///
  /// In en, this message translates to:
  /// **'thinking output: score in centipawns, 100000+N is mate in N'**
  String get protoXb34;

  /// No description provided for @protoXb35.
  ///
  /// In en, this message translates to:
  /// **'answer to ping'**
  String get protoXb35;

  /// No description provided for @protoXb36.
  ///
  /// In en, this message translates to:
  /// **'the engine resigns and loses'**
  String get protoXb36;

  /// No description provided for @protoXb37.
  ///
  /// In en, this message translates to:
  /// **'a result claim; instead of a move it loses as a false claim'**
  String get protoXb37;

  /// No description provided for @protoXb38.
  ///
  /// In en, this message translates to:
  /// **'offers a draw; ignored'**
  String get protoXb38;

  /// No description provided for @protoXb39.
  ///
  /// In en, this message translates to:
  /// **'the engine refuses a move the referee accepted; it loses'**
  String get protoXb39;

  /// No description provided for @protoXb40.
  ///
  /// In en, this message translates to:
  /// **'a command the engine does not know; ignored'**
  String get protoXb40;

  /// No description provided for @protoXb41.
  ///
  /// In en, this message translates to:
  /// **'answer to hint'**
  String get protoXb41;

  /// No description provided for @protoXb42.
  ///
  /// In en, this message translates to:
  /// **'messages and questions to the user'**
  String get protoXb42;

  /// No description provided for @protoXb43.
  ///
  /// In en, this message translates to:
  /// **'messages on a chess server'**
  String get protoXb43;

  /// No description provided for @protoXb44.
  ///
  /// In en, this message translates to:
  /// **'board highlights and a variant\'s setup for the GUI'**
  String get protoXb44;

  /// No description provided for @protoXb45.
  ///
  /// In en, this message translates to:
  /// **'1: the engine answers ping'**
  String get protoXb45;

  /// No description provided for @protoXb46.
  ///
  /// In en, this message translates to:
  /// **'1: setboard instead of edit'**
  String get protoXb46;

  /// No description provided for @protoXb47.
  ///
  /// In en, this message translates to:
  /// **'1: moves arrive as usermove MOVE'**
  String get protoXb47;

  /// No description provided for @protoXb48.
  ///
  /// In en, this message translates to:
  /// **'1: moves in SAN both ways'**
  String get protoXb48;

  /// No description provided for @protoXb49.
  ///
  /// In en, this message translates to:
  /// **'the engine\'s name'**
  String get protoXb49;

  /// No description provided for @protoXb50.
  ///
  /// In en, this message translates to:
  /// **'one option, e.g. Hash -spin 16 1 1024'**
  String get protoXb50;

  /// No description provided for @protoXb51.
  ///
  /// In en, this message translates to:
  /// **'0: a new process for every game'**
  String get protoXb51;

  /// No description provided for @protoXb52.
  ///
  /// In en, this message translates to:
  /// **'0: wait longer, 1: the features are complete'**
  String get protoXb52;

  /// No description provided for @protoXb53.
  ///
  /// In en, this message translates to:
  /// **'0: no time and otim; Akhara sends them anyway'**
  String get protoXb53;

  /// No description provided for @protoXb54.
  ///
  /// In en, this message translates to:
  /// **'which of these commands the engine knows'**
  String get protoXb54;

  /// No description provided for @protoXb55.
  ///
  /// In en, this message translates to:
  /// **'whether it wants white/black, ics and name'**
  String get protoXb55;

  /// No description provided for @protoXb56.
  ///
  /// In en, this message translates to:
  /// **'signals the engine expects'**
  String get protoXb56;

  /// No description provided for @protoXb57.
  ///
  /// In en, this message translates to:
  /// **'the variants the engine plays'**
  String get protoXb57;

  /// No description provided for @protoXb58.
  ///
  /// In en, this message translates to:
  /// **'which of these settings the engine takes'**
  String get protoXb58;

  /// No description provided for @protoXb59.
  ///
  /// In en, this message translates to:
  /// **'whether the engine knows these extras'**
  String get protoXb59;

  /// No description provided for @evalWhiteBetter.
  ///
  /// In en, this message translates to:
  /// **'White is better'**
  String get evalWhiteBetter;

  /// No description provided for @evalBlackBetter.
  ///
  /// In en, this message translates to:
  /// **'Black is better'**
  String get evalBlackBetter;

  /// No description provided for @evalLevel.
  ///
  /// In en, this message translates to:
  /// **'Equal'**
  String get evalLevel;

  /// No description provided for @evalDepth.
  ///
  /// In en, this message translates to:
  /// **'depth {depth}'**
  String evalDepth(int depth);

  /// No description provided for @evalSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String evalSeconds(String seconds);

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @aboutLicenseTitle.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get aboutLicenseTitle;

  /// About: Akhara's own license (GPL-3).
  ///
  /// In en, this message translates to:
  /// **'Akhara is free software under the GNU General Public License, version 3. You may use, study, share and change it; copies and changed versions stay under the same license. It comes with no warranty.'**
  String get aboutLicenseBody;

  /// No description provided for @thirdPartyLicenses.
  ///
  /// In en, this message translates to:
  /// **'Third-party licenses'**
  String get thirdPartyLicenses;

  /// No description provided for @contributors.
  ///
  /// In en, this message translates to:
  /// **'Contributors'**
  String get contributors;

  /// No description provided for @contributorAuthor.
  ///
  /// In en, this message translates to:
  /// **'author'**
  String get contributorAuthor;

  /// No description provided for @contributorNotation.
  ///
  /// In en, this message translates to:
  /// **'the FEN notation for unmoved pawns and promotions'**
  String get contributorNotation;

  /// No description provided for @contributorFairyStockfish.
  ///
  /// In en, this message translates to:
  /// **'Fairy-Stockfish, built into the referee'**
  String get contributorFairyStockfish;

  /// No description provided for @contributorConsultant.
  ///
  /// In en, this message translates to:
  /// **'consultant'**
  String get contributorConsultant;

  /// No description provided for @reportProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get reportProblem;

  /// No description provided for @reportProblemBody.
  ///
  /// In en, this message translates to:
  /// **'Write to {address}: what you did, what happened and what you expected. If it happened in a game, send its PGN as well: “Write with PGN” puts the games of the last tournament into the letter, or attach the file saved with “Save PGN”.'**
  String reportProblemBody(String address);

  /// No description provided for @writeLetter.
  ///
  /// In en, this message translates to:
  /// **'Write a letter'**
  String get writeLetter;

  /// No description provided for @writeLetterWithPgn.
  ///
  /// In en, this message translates to:
  /// **'Write with PGN'**
  String get writeLetterWithPgn;

  /// No description provided for @mailBodyTemplate.
  ///
  /// In en, this message translates to:
  /// **'What I did:\n\nWhat happened:\n\nWhat I expected:\n'**
  String get mailBodyTemplate;

  /// No description provided for @mailPgnInClipboard.
  ///
  /// In en, this message translates to:
  /// **'The PGN is too long for the letter: it is in the clipboard, paste it below “PGN:”.'**
  String get mailPgnInClipboard;

  /// No description provided for @mailNoClient.
  ///
  /// In en, this message translates to:
  /// **'No mail app opened: the address {address} is in the clipboard.'**
  String mailNoClient(String address);

  /// No description provided for @endCheckmate.
  ///
  /// In en, this message translates to:
  /// **'Checkmate'**
  String get endCheckmate;

  /// No description provided for @endResignAdjudicated.
  ///
  /// In en, this message translates to:
  /// **'Adjudication: {engine} reported a lost position'**
  String endResignAdjudicated(String engine);

  /// No description provided for @endIllegalMove.
  ///
  /// In en, this message translates to:
  /// **'{engine} made an illegal move: {move}'**
  String endIllegalMove(String engine, String move);

  /// No description provided for @endTime.
  ///
  /// In en, this message translates to:
  /// **'{engine} ran out of time'**
  String endTime(String engine);

  /// No description provided for @endFailure.
  ///
  /// In en, this message translates to:
  /// **'{engine} stopped working'**
  String endFailure(String engine);

  /// No description provided for @endResigned.
  ///
  /// In en, this message translates to:
  /// **'{engine} resigned'**
  String endResigned(String engine);

  /// No description provided for @endFalseClaim.
  ///
  /// In en, this message translates to:
  /// **'{engine} claimed a result the rules do not give: {claim}'**
  String endFalseClaim(String engine, String claim);

  /// No description provided for @endVariantRule.
  ///
  /// In en, this message translates to:
  /// **'The game\'s own rule'**
  String get endVariantRule;

  /// No description provided for @causeFirstMove.
  ///
  /// In en, this message translates to:
  /// **'It failed at its first move: it probably does not know this game or this start position.'**
  String get causeFirstMove;

  /// No description provided for @causeIllegal.
  ///
  /// In en, this message translates to:
  /// **'Usually a setting that does not fit this game, or a bug in the engine.'**
  String get causeIllegal;

  /// No description provided for @causeTime.
  ///
  /// In en, this message translates to:
  /// **'If it is late by only a few milliseconds, raise the time margin.'**
  String get causeTime;

  /// No description provided for @causeFailure.
  ///
  /// In en, this message translates to:
  /// **'Check the engine\'s command and its files.'**
  String get causeFailure;

  /// No description provided for @causeFalseClaim.
  ///
  /// In en, this message translates to:
  /// **'The engine counts the rules of this game differently from Akhara.'**
  String get causeFalseClaim;

  /// No description provided for @warnNoVariant.
  ///
  /// In en, this message translates to:
  /// **'{engine} does not list {game} among the games it plays.'**
  String warnNoVariant(String engine, String game);

  /// No description provided for @warnOtherVariant.
  ///
  /// In en, this message translates to:
  /// **'{engine} is set to play {value}, not {game}: check the variant in its settings.'**
  String warnOtherVariant(String engine, String value, String game);

  /// No description provided for @warnNoChess960.
  ///
  /// In en, this message translates to:
  /// **'{engine} does not know Chess960 castling (it has no UCI_Chess960 option).'**
  String warnNoChess960(String engine);

  /// No description provided for @warnFailures.
  ///
  /// In en, this message translates to:
  /// **'Second failure running: {ending}.'**
  String warnFailures(String ending);

  /// No description provided for @warnHeld.
  ///
  /// In en, this message translates to:
  /// **'Go on, or stop the tournament?'**
  String get warnHeld;

  /// No description provided for @tryIt.
  ///
  /// In en, this message translates to:
  /// **'Try it'**
  String get tryIt;

  /// No description provided for @mode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get mode;

  /// No description provided for @modeQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick match'**
  String get modeQuick;

  /// No description provided for @modeExact.
  ///
  /// In en, this message translates to:
  /// **'Exact comparison'**
  String get modeExact;

  /// No description provided for @modeNewVersion.
  ///
  /// In en, this message translates to:
  /// **'New version'**
  String get modeNewVersion;

  /// No description provided for @modeQuickHint.
  ///
  /// In en, this message translates to:
  /// **'Four games for each pair of engines, one at a time: see who plays better.'**
  String get modeQuickHint;

  /// No description provided for @modeExactHint.
  ///
  /// In en, this message translates to:
  /// **'200 games for each pair: the difference in strength to about ±40 Elo.'**
  String get modeExactHint;

  /// No description provided for @modeNewVersionHint.
  ///
  /// In en, this message translates to:
  /// **'Two engines, the new version first: the match stops by itself once the answer is clear.'**
  String get modeNewVersionHint;

  /// No description provided for @modeOwnHint.
  ///
  /// In en, this message translates to:
  /// **'Your own settings. A mode replaces the rounds, adjudication and SPRT.'**
  String get modeOwnHint;

  /// No description provided for @advanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advanced;

  /// No description provided for @advancedHint.
  ///
  /// In en, this message translates to:
  /// **'Adjudication, SPRT, time margin, PGN file'**
  String get advancedHint;

  /// No description provided for @openingsBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Built-in openings'**
  String get openingsBuiltIn;

  /// No description provided for @openingsPieces17.
  ///
  /// In en, this message translates to:
  /// **'Armies of the 17 pieces'**
  String get openingsPieces17;

  /// No description provided for @openingsHint.
  ///
  /// In en, this message translates to:
  /// **'Each opening is played twice with colours swapped. Without openings engines often repeat one game.'**
  String get openingsHint;

  /// No description provided for @openingsNone.
  ///
  /// In en, this message translates to:
  /// **'This game has no built-in openings. Without a file engines often repeat one game.'**
  String get openingsNone;

  /// No description provided for @problemEngineTimeControl.
  ///
  /// In en, this message translates to:
  /// **'An engine\'s own time control is wrong: write seconds + increment, with a point, e.g. 10+0.1.'**
  String get problemEngineTimeControl;

  /// No description provided for @problemTimeControl.
  ///
  /// In en, this message translates to:
  /// **'Time control: write seconds + increment, with a point, e.g. 10+0.1.'**
  String get problemTimeControl;

  /// No description provided for @problemSeed.
  ///
  /// In en, this message translates to:
  /// **'Seed: a whole number of up to 19 digits, or empty.'**
  String get problemSeed;

  /// No description provided for @problemOpeningsFile.
  ///
  /// In en, this message translates to:
  /// **'Openings: choose a file that exists, or other openings.'**
  String get problemOpeningsFile;

  /// No description provided for @problemSprtBounds.
  ///
  /// In en, this message translates to:
  /// **'SPRT: elo0 must be less than elo1, alpha and beta between 0 and 0.5.'**
  String get problemSprtBounds;

  /// No description provided for @estimate.
  ///
  /// In en, this message translates to:
  /// **'Games: {games} · about {time}'**
  String estimate(String games, String time);

  /// No description provided for @estimateUpTo.
  ///
  /// In en, this message translates to:
  /// **'Games: up to {games} · at most about {time}'**
  String estimateUpTo(String games, String time);

  /// No description provided for @durationSeconds.
  ///
  /// In en, this message translates to:
  /// **'{n} s'**
  String durationSeconds(String n);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String durationMinutes(String n);

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'{n} h'**
  String durationHours(String n);

  /// No description provided for @durationDays.
  ///
  /// In en, this message translates to:
  /// **'{n} d'**
  String durationDays(String n);

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tournaments yet. Every tournament is kept here from its first finished game.'**
  String get historyEmpty;

  /// No description provided for @historyError.
  ///
  /// In en, this message translates to:
  /// **'The tournament could not be kept'**
  String get historyError;

  /// No description provided for @removeTournamentTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove tournament?'**
  String get removeTournamentTitle;

  /// No description provided for @removeTournamentMessage.
  ///
  /// In en, this message translates to:
  /// **'The tournament of {date} and its games will be deleted.'**
  String removeTournamentMessage(String date);

  /// No description provided for @statusInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Interrupted'**
  String get statusInterrupted;

  /// No description provided for @guideLiveResultsFour.
  ///
  /// In en, this message translates to:
  /// **'History in the main menu keeps every tournament with its standings, settings and games, also after the app is closed.'**
  String get guideLiveResultsFour;

  /// No description provided for @limitClock.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get limitClock;

  /// No description provided for @limitNodes.
  ///
  /// In en, this message translates to:
  /// **'Nodes per move'**
  String get limitNodes;

  /// No description provided for @limitNodesHint.
  ///
  /// In en, this message translates to:
  /// **'No clock: each engine searches this many positions for every move, so the results do not depend on how busy the computer is. UCI engines only.'**
  String get limitNodesHint;

  /// No description provided for @nodesValue.
  ///
  /// In en, this message translates to:
  /// **'{nodes} nodes per move'**
  String nodesValue(String nodes);

  /// No description provided for @estimateGames.
  ///
  /// In en, this message translates to:
  /// **'Games: {games}'**
  String estimateGames(String games);

  /// No description provided for @estimateGamesUpTo.
  ///
  /// In en, this message translates to:
  /// **'Games: up to {games}'**
  String estimateGamesUpTo(String games);

  /// No description provided for @problemNodesNeedUci.
  ///
  /// In en, this message translates to:
  /// **'Nodes per move need UCI engines: xboard has no such limit. Choose a clock.'**
  String get problemNodesNeedUci;

  /// No description provided for @warnPgnUnwritten.
  ///
  /// In en, this message translates to:
  /// **'Cannot write {file}: is the disk full? The games are kept and will be written as soon as it works.'**
  String warnPgnUnwritten(String file);

  /// No description provided for @warnPgnIncomplete.
  ///
  /// In en, this message translates to:
  /// **'{file} is incomplete: the last games could not be written. Save the PGN with the button below or from History.'**
  String warnPgnIncomplete(String file);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'ja',
    'ko',
    'pl',
    'pt',
    'ru',
    'tr',
    'uk',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
