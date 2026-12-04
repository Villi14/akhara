// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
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
  /// **'Seconds + increment; empty = the tournament\'s'**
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
  /// **'UCI engines'**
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
  /// **'Akhara runs matches and tournaments between UCI engines on the 17-piece base; it does not play itself. The referee checks every move, and you watch the games live and keep them as PGN.'**
  String get guideOverviewBody;

  /// No description provided for @guideHighlightOne.
  ///
  /// In en, this message translates to:
  /// **'Add an engine once under Engines: Akhara reads its UCI options and keeps your settings.'**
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
  /// **'An engine is a program that speaks UCI. Akhara starts it as a separate process, reads the options it offers, sends the ones you change and replaces it if it fails.'**
  String get guideEnginesBody;

  /// No description provided for @guideEnginesStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'Adding an engine'**
  String get guideEnginesStepsTitle;

  /// No description provided for @guideEnginesStepOne.
  ///
  /// In en, this message translates to:
  /// **'Press Add engine and fill in the name and the command: the executable and its arguments, plus a working directory if it needs one.'**
  String get guideEnginesStepOne;

  /// No description provided for @guideEnginesStepTwo.
  ///
  /// In en, this message translates to:
  /// **'Press Read options from the engine: its UCI options appear below, and those you change are marked with *.'**
  String get guideEnginesStepTwo;

  /// No description provided for @guideEnginesStepThree.
  ///
  /// In en, this message translates to:
  /// **'Fairy-Stockfish learns the 17 pieces from a variant file: set VariantPath to akhara17.ini and UCI_Variant to akhara17, then read the options again.'**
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
  /// **'Openings from a FEN or EPD file, in order or shuffled by the seed; empty is the orthodox start.'**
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
