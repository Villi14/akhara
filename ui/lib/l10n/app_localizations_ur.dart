// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get boardSection => 'بورڈ';

  @override
  String get piecesSection => 'مہرے';

  @override
  String get cancel => 'منسوخ';

  @override
  String get classic => 'کلاسک';

  @override
  String get contrast => 'کنٹراسٹ';

  @override
  String get cream => 'کریم';

  @override
  String get docs => 'دستاویزات';

  @override
  String get emerald => 'زمرد';

  @override
  String get language => 'زبان';

  @override
  String get languageSystemDefault => 'سسٹم کی زبان';

  @override
  String get lavender => 'لیونڈر';

  @override
  String get mahogany => 'مہوگنی';

  @override
  String get mainMenuGames => 'کھیل';

  @override
  String get midnight => 'نصف شب';

  @override
  String get mint => 'پودینہ';

  @override
  String get mist => 'دھند';

  @override
  String get moveHistoryTitle => 'چالوں کی فہرست';

  @override
  String get moveListEmpty => 'چالیں یہاں نظر آئیں گی';

  @override
  String get ocean => 'سمندر';

  @override
  String get options => 'اختیارات';

  @override
  String get paper => 'کاغذ';

  @override
  String get quickSelect => 'فوری انتخاب';

  @override
  String get reset => 'ری سیٹ';

  @override
  String get resetAllSettings => 'تمام ترتیبات ری سیٹ کریں';

  @override
  String get resetSettingsMessage =>
      'کیا آپ واقعی تمام ترتیبات کو طے شدہ حالت پر لانا چاہتے ہیں؟';

  @override
  String get resetSettingsTitle => 'ترتیبات ری سیٹ کریں؟';

  @override
  String get rosewood => 'شیشم';

  @override
  String get settings => 'ترتیبات';

  @override
  String get sky => 'آسمان';

  @override
  String get slate => 'سلیٹ';

  @override
  String get uiSection => 'انٹرفیس';

  @override
  String get walnut => 'اخروٹ';

  @override
  String get wood => 'بلوط';

  @override
  String get engines => 'انجن';

  @override
  String get engine => 'انجن';

  @override
  String get tournament => 'ٹورنامنٹ';

  @override
  String get liveGames => 'براہِ راست کھیل';

  @override
  String get addEngine => 'انجن شامل کریں';

  @override
  String get noEnginesYet =>
      'ابھی کوئی انجن نہیں: «انجن شامل کریں» سے ایک شامل کریں۔';

  @override
  String get selectEngineHint => 'ترمیم کے لیے بائیں جانب سے انجن چنیں۔';

  @override
  String get noCommand => 'کوئی کمانڈ نہیں';

  @override
  String get engineName => 'نام';

  @override
  String get engineCommand => 'کمانڈ (پروگرام اور آرگیومنٹس)';

  @override
  String get engineDirectory => 'کام کا فولڈر';

  @override
  String get engineOwnTimeControl => 'اپنا وقت کنٹرول';

  @override
  String get engineOwnTimeControlHint =>
      'سیکنڈ + اضافہ؛ خالی = ٹورنامنٹ والا · nodes=100000';

  @override
  String get engineRestart => 'ہر کھیل میں نیا پروسیس';

  @override
  String get engineRestartSubtitle => 'ہر کھیل کے لیے انجن نئے سرے سے چلائیں';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'آن';

  @override
  String nnueOffSubtitle(String name) {
    return 'آف: «$name» کے طور پر کھیلتا ہے';
  }

  @override
  String get readOptions => 'انجن سے اختیارات پڑھیں';

  @override
  String get readOptionsAgain => 'اختیارات دوبارہ پڑھیں';

  @override
  String get readingOptions => 'اختیارات پڑھے جا رہے ہیں…';

  @override
  String get uciOptions => 'UCI اختیارات';

  @override
  String get uciOptionsHint =>
      'بدلے گئے اختیارات (*) انجن کو بھیجے جاتے ہیں۔ VariantPath بدلنے کے بعد اختیارات دوبارہ پڑھیں۔';

  @override
  String get remove => 'ہٹائیں';

  @override
  String get removeEngineTitle => 'انجن ہٹائیں؟';

  @override
  String removeEngineMessage(String name) {
    return '$name فہرست اور ٹورنامنٹ سے ہٹا دیا جائے گا۔';
  }

  @override
  String get choose => 'چنیں…';

  @override
  String get akharaBinary => 'akhara پروگرام';

  @override
  String get akharaBinaryAutomatic => 'خالی = خود بخود تلاش';

  @override
  String akharaUsing(String path) {
    return 'زیرِ استعمال $path';
  }

  @override
  String get akharaNotFound => 'نہیں ملا: akhara پروگرام چنیں';

  @override
  String get playingEngines => 'کھیل کی ترتیب میں انجن';

  @override
  String get playingEnginesHint =>
      'شامل کرنے یا نکالنے کے لیے انجن پر ٹیپ کریں۔ گیئر اس کی ترتیبات کھولتا ہے؛ کاپی بٹن مختلف ترتیب کے لیے دوسرا انجن شامل کرتا ہے۔';

  @override
  String get noEnginesForTournament =>
      'ابھی کوئی انجن نہیں: انہیں انجن میں شامل کریں۔';

  @override
  String ownTimeControlValue(String tc) {
    return 'اپنا وقت کنٹرول $tc';
  }

  @override
  String get format => 'طرز';

  @override
  String get roundRobin => 'راؤنڈ رابن';

  @override
  String get gauntlet => 'گانٹلیٹ';

  @override
  String get roundRobinHint => 'ہر انجن ہر دوسرے انجن سے کھیلتا ہے۔';

  @override
  String get gauntletHint =>
      'پہلا انجن باقی ہر انجن سے کھیلتا ہے؛ باقی آپس میں نہیں کھیلتے۔';

  @override
  String get next => 'آگے';

  @override
  String get gameSettings => 'کھیل کی ترتیبات';

  @override
  String get games => 'بازیاں';

  @override
  String get engineSettingsHint =>
      'انجن کو یہاں ترتیب دینے کے لیے اس کے گیئر پر ٹیپ کریں: طاقت، NNUE، دیگر اختیارات۔';

  @override
  String get rounds => 'راؤنڈ';

  @override
  String get gamesAtOnce => 'بیک وقت کھیل';

  @override
  String get event => 'تقریب';

  @override
  String get time => 'وقت';

  @override
  String get timeControl => 'وقت کنٹرول';

  @override
  String get timeControlHint => 'سیکنڈ + اضافہ، مثلاً 10+0.1';

  @override
  String get timeMargin => 'گنجائش (ms)';

  @override
  String get openings => 'اوپننگز';

  @override
  String get openingsFile => 'FEN / EPD فائل';

  @override
  String get openingsFileHint => 'خالی = معمول کی ابتدائی پوزیشن';

  @override
  String get gameVariant => 'کھیل';

  @override
  String get akharaGame => 'Akhara: 17 مہرے';

  @override
  String get variantHint =>
      'کسی دوسرے کھیل کا فیصلہ Fairy-Stockfish کے قواعد کرتے ہیں؛ UCI انجنوں کو UCI_Variant (اور VariantPath) ملتا ہے، xboard انجنوں کو “variant NAME”';

  @override
  String get variantFile => 'ویریئنٹ فائل';

  @override
  String get variantFileHint =>
      'ایک variants.ini؛ اس کے کھیل فہرست میں شامل ہوتے ہیں';

  @override
  String get randomOrder => 'بے ترتیب ترتیب';

  @override
  String get randomOrderSubtitle => 'سیڈ کے مطابق اوپننگز ایک بار ملائیں';

  @override
  String get seed => 'سیڈ';

  @override
  String get seedHint => 'خالی = بے ترتیب';

  @override
  String get adjudication => 'فیصلہ';

  @override
  String get adjudicationHint => '0 = بند۔ اندازے پیادے کے سوویں حصے میں۔';

  @override
  String get drawFromMove => 'اس چال سے برابری';

  @override
  String get drawMoves => 'برابری: چالیں';

  @override
  String get drawScore => 'برابری: |اندازہ|';

  @override
  String get resignMoves => 'ہار ماننا: چالیں';

  @override
  String get resignScore => 'ہار ماننا: اندازہ';

  @override
  String get maxMoves => 'زیادہ سے زیادہ چالیں';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'دو انجن؛ راؤنڈ بالائی حد ہیں';

  @override
  String get sprtGain => 'بہتری';

  @override
  String get sprtNoRegression => 'تنزلی نہیں';

  @override
  String get sprtGainHint =>
      'کیا پہلا انجن دوسرے سے مضبوط ہے؟ ایسی تبدیلی کے لیے جس سے طاقت بڑھنی چاہیے۔';

  @override
  String get sprtNoRegressionHint =>
      'کیا پہلا انجن دوسرے سے کمزور نہیں ہے؟ اصلاح یا سادگی کے لیے۔';

  @override
  String get pgnFile => 'کھیل یہاں شامل کریں';

  @override
  String get pgnFileHint =>
      'خالی = کہیں نہیں؛ براہِ راست کھیل بھی انہیں محفوظ کر سکتا ہے';

  @override
  String get tournamentRunning => 'ایک ٹورنامنٹ جاری ہے۔';

  @override
  String get problemNoAkhara =>
      'akhara پروگرام نہیں ملا: ترتیبات میں اس کا راستہ دیں۔';

  @override
  String get problemTooFewEngines => 'کم از کم دو انجن چنیں۔';

  @override
  String get problemSameName => 'دو چنے گئے انجنوں کا نام ایک ہے۔';

  @override
  String get problemSprtNeedsTwo => 'SPRT کے لیے ٹھیک دو انجن درکار ہیں۔';

  @override
  String get problemMixedProtocols =>
      'تمام انجن ایک ہی پروٹوکول بولیں: سب کو UCI یا سب کو xboard پر رکھیں۔';

  @override
  String get noTournamentYet =>
      'ابھی کوئی ٹورنامنٹ نہیں: ٹورنامنٹ میں ایک ترتیب دیں۔';

  @override
  String get statusRunning => 'جاری';

  @override
  String get statusStarting => 'شروع ہو رہا ہے';

  @override
  String get statusFinished => 'مکمل';

  @override
  String get statusStopped => 'روکا گیا';

  @override
  String get statusPaused => 'وقفے پر';

  @override
  String get statusFailed => 'ناکام';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total کھیل';
  }

  @override
  String seedValue(int seed) {
    return 'سیڈ $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'کھیل $number · راؤنڈ $round';
  }

  @override
  String get startPosition => 'ابتدائی پوزیشن';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'چال $number: $san ($ms ms)';
  }

  @override
  String get standings => 'جدول';

  @override
  String get pointsShort => 'پوائنٹ';

  @override
  String get winDrawLossShort => 'ج-ب-ہ';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis قبول';
  }

  @override
  String get finishedGames => 'کھیلے گئے کھیل';

  @override
  String get stop => 'روکیں';

  @override
  String get pauseTournament => 'وقفہ';

  @override
  String get resumeTournament => 'دوبارہ شروع';

  @override
  String get savePgn => 'PGN محفوظ کریں';

  @override
  String get startTournament => 'شروع کریں';

  @override
  String get skipOnboarding => 'چھوڑیں';

  @override
  String get onboardingTabOverview => 'جائزہ';

  @override
  String get onboardingTabPieces => 'مہرے';

  @override
  String get onboardingSectionsLabel => 'حصے';

  @override
  String get onboardingOverviewHighlightsTitle => 'کیا توقع رکھیں';

  @override
  String get onboardingPieceKnightLeaps => 'گھوڑے کی جست';

  @override
  String get rulesAtAGlance => 'ایک نظر میں قواعد';

  @override
  String get learnAkhara => 'Akhara کو جانیں';

  @override
  String get guideFeaturePieces => '17 مہرے';

  @override
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => 'براہِ راست درجہ بندی';

  @override
  String get guideOverviewTitle =>
      'ایک اکھاڑا جہاں شطرنج انجن آپس میں کھیلتے ہیں۔';

  @override
  String get guideOverviewBody =>
      'Akhara سترہ مہروں کی بنیاد پر یا کسی بھی Fairy-Stockfish ویریئنٹ میں UCI یا xboard انجنوں کے درمیان مقابلے اور ٹورنامنٹ چلاتا ہے؛ خود نہیں کھیلتا۔ ریفری ہر چال جانچتا ہے — اس میں Fairy-Stockfish شامل ہے جو ہر ویریئنٹ کا فیصلہ اس کے اپنے قواعد سے کرتا ہے — اور آپ کھیل براہِ راست دیکھتے اور انہیں PGN میں محفوظ کرتے ہیں۔';

  @override
  String get guideHighlightOne =>
      'انجن میں کسی انجن کو ایک بار شامل کریں، UCI یا xboard: Akhara اس کے اختیارات پڑھتا ہے اور آپ کی ترتیبات یاد رکھتا ہے۔';

  @override
  String get guideHighlightTwo =>
      'ٹورنامنٹ میں راؤنڈ رابن یا گانٹلیٹ ترتیب دیں اور شروع کریں دبائیں۔';

  @override
  String get guideHighlightThree =>
      'براہِ راست کھیل میں ہر کھیل دیکھیں: بورڈ، گھڑیاں، Elo کے ساتھ درجہ بندی، اور محفوظ کرنے کے لیے PGN۔';

  @override
  String get guidePiecesTitle => 'تین سادہ حصوں سے سترہ مہرے۔';

  @override
  String get guidePiecesBody =>
      'سیدھی سمت میں مہرہ بالکل نہیں چلتا، ایک خانہ (W) یا جتنا چاہے (R) چلتا ہے؛ ترچھا بالکل نہیں، ایک خانہ (F) یا جتنا چاہے (B)؛ اور گھوڑے کی طرح کودتا ہے (N) یا نہیں۔ 3 × 3 × 2 − 1 = 17: بادشاہ، وزیر، رخ، فیل اور گھوڑا، اور بارہ مزید۔';

  @override
  String get guidePieceOrthStep => 'سیدھی سمت میں ایک خانہ (W)';

  @override
  String get guidePieceOrthSlide => 'سیدھی سمت میں جتنا چاہے (R)';

  @override
  String get guidePieceDiagStep => 'ترچھا ایک خانہ (F)';

  @override
  String get guidePieceDiagSlide => 'ترچھا جتنا چاہے (B)';

  @override
  String get guidePieceKnight => 'گھوڑے کی طرح کودتا ہے (N)';

  @override
  String get guidePieceRoyal => 'شاہی: اسے کبھی شہ میں نہیں چھوڑا جا سکتا';

  @override
  String guidePieceLetter(String letter) {
    return 'FEN حرف $letter';
  }

  @override
  String get guideStepsAndSlides => 'ایک خانہ اور لمبی چالیں';

  @override
  String get guideRuleOne =>
      'باقی شطرنج کے قواعد: شہ، مات، پات اور تکرار حسبِ معمول۔';

  @override
  String get guideRuleTwo =>
      'جو فریق روایتی فوج سے شروع نہیں کرتا وہ ویریئنٹ قواعد سے کھیلتا ہے: کیسلنگ نہیں، پیادے A، C اور M میں بھی بدل سکتے ہیں، اور ہر پیادہ کسی بھی صف سے ایک بار دو خانے چل سکتا ہے۔';

  @override
  String get guideRuleThree =>
      'پیادے کبھی نو نئے مہروں میں نہیں بدلتے؛ جب وہ بورڈ پر ہوں تو پچاس چالوں اور ناکافی مواد کے قواعد لاگو نہیں ہوتے۔';

  @override
  String get guideEnginesTitle =>
      'انجن ایک بار شامل کریں، ہر ٹورنامنٹ میں استعمال کریں۔';

  @override
  String get guideEnginesBody =>
      'انجن ایک پروگرام ہے جو UCI یا xboard بولتا ہے۔ Akhara اسے الگ پروسیس میں چلاتا ہے، اس کے اختیارات پڑھتا ہے، آپ کے بدلے ہوئے بھیجتا ہے اور ناکام ہونے پر اسے بدل دیتا ہے۔';

  @override
  String get guideEnginesStepsTitle => 'انجن شامل کرنا';

  @override
  String get guideEnginesStepOne =>
      'انجن شامل کریں دبائیں اور انجن کی پروگرام فائل چنیں: Akhara اس کا پروٹوکول (UCI یا xboard)، نام اور اختیارات خود معلوم کر لیتا ہے۔ دلائل درکار ہوں تو کمانڈ میں شامل کریں۔';

  @override
  String get guideEnginesStepTwo =>
      'اختیارات (UCI option، xboard feature option) نیچے آتے ہیں، اور آپ کے بدلے ہوئے * سے نشان زد ہوتے ہیں۔ اختیارات دوبارہ پڑھیں انجن سے نئے سرے سے پوچھتا ہے۔';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish سترہ مہرے ایک ویریئنٹ فائل سے سیکھتا ہے: VariantPath میں akhara17.ini اور UCI_Variant میں akhara17sides رکھیں، پھر اختیارات دوبارہ پڑھیں۔ xboard میں: VariantPath اسی طرح، اور ویریئنٹ میں akhara17sides۔';

  @override
  String get guideEnginesStepFour =>
      'انجن کا اپنا وقت کنٹرول ہو سکتا ہے، وہ ہر کھیل میں نئے سرے سے شروع ہو سکتا ہے، یا NNUE بند کر کے اپنے نام سے کھیل سکتا ہے۔';

  @override
  String get guideTournamentTitle => 'دو مراحل میں ٹورنامنٹ۔';

  @override
  String get guideTournamentBody =>
      'پہلے فارمیٹ اور کھیلنے والے انجن، پھر کھیل کی ترتیبات۔ سب تیار ہوتے ہی شروع کریں سنہرا ہو جاتا ہے۔';

  @override
  String get guideTournamentEnginesTitle => 'فارمیٹ اور انجن';

  @override
  String get guideTournamentEnginesOne =>
      'راؤنڈ رابن: ہر انجن ہر دوسرے سے کھیلتا ہے۔ گانٹلیٹ: پہلا انجن باقی ہر ایک سے کھیلتا ہے۔';

  @override
  String get guideTournamentEnginesTwo =>
      'کسی انجن کو شامل کرنے یا نکالنے کے لیے اسے ٹیپ کریں۔ گیئر فہرست کے ساتھ اس کی ترتیبات کھولتا ہے؛ کاپی بٹن دوسری ترتیبات کے ساتھ، مثلاً بغیر NNUE، دوسرا انجن شامل کرتا ہے۔';

  @override
  String get guideTournamentGamesGame =>
      'کھیل: سترہ مہروں کی بنیاد یا کوئی بھی Fairy-Stockfish ویریئنٹ، اندرونی یا کسی variants.ini سے۔ اس کا فیصلہ Fairy-Stockfish کے قواعد کرتے ہیں، اور انجنوں کو کھیل بتایا جاتا ہے: UCI_Variant اور VariantPath، یا xboard میں variant۔';

  @override
  String get guideTournamentGamesOne =>
      'راؤنڈ، اور ایک وقت میں کتنے کھیل چلیں۔';

  @override
  String get guideTournamentGamesTwo =>
      'وقت کنٹرول سیکنڈ + اضافہ میں، مثلاً 10+0.1۔';

  @override
  String get guideTournamentGamesThree =>
      'اوپننگ: شامل اوپننگز، 17 مہروں کی صف بندیاں، یا FEN یا EPD فائل، ترتیب سے یا سیڈ سے ملا کر۔';

  @override
  String get guideTournamentGamesFour =>
      'فیصلہ واضح کھیلوں کو جلد ختم کرتا ہے: کچھ چالوں تک جائزے ملیں تو برابری یا ہار ماننا۔';

  @override
  String get guideTournamentGamesFive =>
      'دو انجنوں کے ساتھ SPRT ٹیسٹ کا فیصلہ ہوتے ہی مقابلہ روک دیتا ہے۔';

  @override
  String get guideLiveTitle => 'ہر کھیل کو چلتے ہوئے دیکھیں۔';

  @override
  String get guideLiveBody =>
      'براہِ راست کھیل جاری ٹورنامنٹ دکھاتا ہے: منتخب کھیل کا بورڈ، دونوں گھڑیاں، چالیں، اور بدلتی درجہ بندی۔';

  @override
  String get guideLiveResultsTitle => 'درجہ بندی اور نتائج';

  @override
  String get guideLiveResultsOne =>
      'درجہ بندی پوائنٹس، جیت-برابری-ہار اور غلطی کے ساتھ Elo دیتی ہے؛ SPRT میں ایک پٹی دکھاتی ہے کہ ٹیسٹ کتنا آگے بڑھا۔';

  @override
  String get guideLiveResultsTwo =>
      'ختم شدہ کھیل ایک جدول میں جمع ہوتے ہیں؛ بورڈ پر دوبارہ دیکھنے کے لیے کسی کو ٹیپ کریں۔';

  @override
  String get guideLiveResultsThree =>
      'وقفہ ٹورنامنٹ روکتا ہے اور روکیں اسے ختم کرتا ہے؛ PGN محفوظ کریں ختم شدہ کھیل رکھتا ہے۔';

  @override
  String get guideLiveKeysTitle => 'کی بورڈ';

  @override
  String get guideLiveKeysOne =>
      '← اور → سے چالیں آگے پیچھے کریں؛ Home اور End شروع اور آخری چال پر لے جاتے ہیں۔';

  @override
  String get guideLiveKeysTwo =>
      'اسپیس بورڈ کو موجودہ چال پر روکتا ہے، یا دوبارہ کھیل کے ساتھ چلتا ہے۔';

  @override
  String get engineProtocol => 'پروٹوکول';

  @override
  String get engineVariant => 'ویریئنٹ';

  @override
  String get engineVariantHint =>
      'xboard: ہر کھیل سے پہلے “variant NAME” کے طور پر بھیجا جاتا ہے';

  @override
  String get onboardingTabProtocols => 'پروٹوکولز';

  @override
  String get guideProtocolsTitle => 'Akhara اور انجن کے درمیان کمانڈز۔';

  @override
  String get guideProtocolsBody =>
      'ہر انجن اپنی پروٹوکول سیٹنگ کے مطابق UCI یا xboard (CECP) بولتا ہے؛ چالیں دونوں طرف کوآرڈینیٹس میں لکھی جاتی ہیں (e2e4، e7e8q، e1g1)۔ دونوں پروٹوکولز کی تمام کمانڈز: بھرا ہوا نقطہ یعنی Akhara اسے استعمال کرتا ہے، خالی یعنی نہیں۔';

  @override
  String get guideTermsTab => 'اصطلاحات';

  @override
  String get guideTermsTitle => 'انجن مقابلوں کے الفاظ، سادہ زبان میں۔';

  @override
  String get guideTermsBody =>
      'ترتیبات، درجہ بندی اور ٹیسٹ کی پٹی کا مطلب، اور شطرنج کے وہ قواعد جن سے کھیل ختم ہوتا ہے۔';

  @override
  String get termSprt =>
      'ترتیب وار امکانی تناسب کا ٹیسٹ: دو انجنوں کا مقابلہ جو مقررہ تعداد میں کھیلوں کے بعد نہیں بلکہ نتیجہ واضح ہوتے ہی رک جاتا ہے۔';

  @override
  String get termHypotheses =>
      'وہ دو جواب جن میں سے ٹیسٹ انتخاب کرتا ہے۔ H0: پہلا انجن دوسرے سے صرف elo0 جتنا مضبوط ہے؛ H1: elo1 جتنا۔';

  @override
  String get termBounds =>
      'پہلے انجن کے لیے Elo میں حدیں۔ ‎[0, 5]‎ پوچھتا ہے کہ نیا ورژن بہتر ہوا یا نہیں؛ ‎[-5, 0]‎ پوچھتا ہے کہ وہ کمزور تو نہیں۔ حدیں جتنی قریب ہوں، اتنے زیادہ کھیل درکار ہیں۔';

  @override
  String get termErrors =>
      'غلط فیصلے کے قبول کردہ امکانات: alpha، جب H0 درست ہو تو H1 ماننا؛ beta، جب H1 درست ہو تو H0 ماننا۔ 0.05 یعنی 5%۔';

  @override
  String get termLlr =>
      'لاگ امکانی تناسب: کھیل H0 کے مقابلے میں H1 کی کتنی تائید کرتے ہیں۔ اوپری حد پر H1 اور نچلی حد پر H0 قبول ہوتا ہے؛ alpha اور beta 0.05 ہوں تو یہ ‎±2.94‎ ہیں۔ براہِ راست کھیل کی پٹی اسے دکھاتی ہے۔';

  @override
  String get termRounds =>
      'SPRT میں مقابلے کی زیادہ سے زیادہ لمبائی۔ اگر حد تک پہنچنے سے پہلے ختم ہو جائیں تو ٹیسٹ کا کوئی فیصلہ نہیں۔';

  @override
  String get termElo =>
      'نتیجے سے نکالا گیا طاقت کا فرق: 0 یعنی برابر 50%، ‎+100‎ تقریباً 64%، ‎+200‎ تقریباً 76%۔ درجہ بندی میں، اس ٹورنامنٹ کے حریفوں کے مقابلے میں۔';

  @override
  String get termMargin =>
      '95% اعتماد پر Elo کی غلطی۔ جب تک یہ خود Elo سے بڑی ہو، نتیجہ نہیں بتاتا کہ کون مضبوط ہے۔';

  @override
  String get termWdl => 'جیت، برابری اور ہار۔ جیت کا 1 پوائنٹ، برابری کا ½۔';

  @override
  String get termLos =>
      'برتری کا امکان: جیت اور ہار کی بنیاد پر انجن کے اپنے حریفوں سے مضبوط ہونے کا امکان۔ اسے akhara کی کمانڈ لائن دکھاتی ہے۔';

  @override
  String get termTimeControl =>
      'ہر انجن کا وقت۔ ‎10+0.1‎ یعنی کھیل کے لیے 10 سیکنڈ اور ہر چال پر 0.1 سیکنڈ مزید۔';

  @override
  String get termTimeMargin =>
      'وقت پر ہارنے سے پہلے انجن اپنی گھڑی سے کتنا آگے جا سکتا ہے۔';

  @override
  String get termOpenings =>
      'وہ پوزیشنیں جن سے کھیل شروع ہوتے ہیں تاکہ کھیل مختلف ہوں۔ ہر ایک رنگ بدل کر دو بار کھیلی جاتی ہے، اس لیے کسی انجن کو فائدہ نہیں ہوتا۔';

  @override
  String get termAdjudication =>
      'انجنوں کے اپنے اندازوں سے کھیل جلد ختم کرنا: دونوں برابری دیکھیں تو برابر، جو اپنی پوزیشن ہاری ہوئی سمجھے اس کی ہار۔';

  @override
  String get termCp =>
      'سینٹی پان، پیادے کا سوواں حصہ: 150 کا اندازہ ڈیڑھ پیادے کی برتری ہے۔';

  @override
  String get termNnue =>
      'ایک چھوٹا نیورل نیٹ ورک جس سے انجن پروسیسر پر پوزیشن کا اندازہ لگاتا ہے۔ اس کے بغیر انجن ہاتھ سے لکھا اندازہ استعمال کرتا ہے، اگر اس کے پاس ہو۔';

  @override
  String get termDepthName => 'گہرائی';

  @override
  String get termDepth =>
      'انجن نے کتنی نیم چالیں آگے تک حساب کیا۔ نیم چال ایک فریق کی چال ہے۔';

  @override
  String get termFen =>
      'متن کی ایک سطر میں پوزیشن: مہرے، کس کی چال ہے، کیسلنگ کے حقوق۔ EPD وہی ہے، نوٹس کے ساتھ، اوپننگز کی فہرستوں کے لیے۔';

  @override
  String get termPgn =>
      'کھیلوں کا متنی فارمیٹ: کھلاڑی، نتیجہ اور چالیں۔ شطرنج کا ہر پروگرام اسے پڑھتا ہے۔';

  @override
  String get termsChessTitle => 'شطرنج کے قواعد';

  @override
  String get termStalemateName => 'پات';

  @override
  String get termStalemate =>
      'جس کی چال ہے اس کے پاس کوئی جائز چال نہیں اور اسے شہ بھی نہیں: برابر۔';

  @override
  String get termRepetitionName => 'تین بار تکرار';

  @override
  String get termRepetition => 'وہی پوزیشن تیسری بار آتی ہے: برابر۔';

  @override
  String get termFiftyName => 'پچاس چالوں کا قاعدہ';

  @override
  String get termFifty =>
      'مہرہ مارے بغیر اور پیادہ چلائے بغیر ہر فریق کی پچاس چالیں: برابر۔';

  @override
  String get termMaterialName => 'ناکافی مواد';

  @override
  String get termMaterial =>
      'کسی فریق کے پاس مات دینے کے مہرے نہیں بچے، مثلاً بادشاہ بمقابلہ بادشاہ: برابر۔';

  @override
  String get termPromotionName => 'ترقی';

  @override
  String get termPromotion =>
      'آخری صف تک پہنچنے والا پیادہ دوسرا مہرہ بن جاتا ہے۔';

  @override
  String get termCastlingName => 'کیسلنگ';

  @override
  String get termCastling =>
      'بادشاہ اور رخ ایک ساتھ چلتے ہیں، اگر دونوں پہلے نہ چلے ہوں، درمیان میں کچھ نہ ہو اور بادشاہ شہ والے خانے سے نہ گزرے۔';

  @override
  String get termEnPassantName => 'آن پاساں';

  @override
  String get termEnPassant =>
      'جو پیادہ ابھی دو خانے چلا ہو اسے یوں مارا جا سکتا ہے جیسے ایک خانہ چلا ہو، مگر صرف فوراً اگلی چال میں۔';

  @override
  String get protoUciToEngine => 'UCI: انجن کو';

  @override
  String get protoUciFromEngine => 'UCI: انجن سے';

  @override
  String get protoXboardToEngine => 'xboard: انجن کو';

  @override
  String get protoXboardFromEngine => 'xboard: انجن سے';

  @override
  String get protoXboardFeatures => 'xboard: features (خصوصیات)';

  @override
  String get protoUci1 =>
      'UCI پر جائیں؛ انجن id، option اور uciok سے جواب دیتا ہے';

  @override
  String get protoUci2 => 'انجن سے اضافی معلومات';

  @override
  String get protoUci3 => 'انجن کے تیار ہونے کا انتظار (readyok)';

  @override
  String get protoUci4 => 'آپشن سیٹ کریں؛ Akhara آپ کے بدلے ہوئے بھیجتا ہے';

  @override
  String get protoUci5 => 'محفوظ انجن کی رجسٹریشن';

  @override
  String get protoUci6 => 'اگلی پوزیشن نئے کھیل کی ہے';

  @override
  String get protoUci7 => 'پوزیشن؛ Akhara fen اور شروع سے تمام چالیں بھیجتا ہے';

  @override
  String get protoUci8 => 'دونوں گھڑیوں اور اضافوں کے ساتھ تلاش، ملی سیکنڈ میں';

  @override
  String get protoUci9 => 'اگلے ٹائم کنٹرول تک چالیں';

  @override
  String get protoUci10 => 'گہرائی، نوڈز کی تعداد یا مات تک تلاش';

  @override
  String get protoUci11 => 'بالکل اتنی دیر تلاش';

  @override
  String get protoUci12 => 'stop تک تلاش';

  @override
  String get protoUci13 => 'صرف ان چالوں میں تلاش';

  @override
  String get protoUci14 => 'حریف کے وقت میں سوچنا';

  @override
  String get protoUci15 => 'تلاش ابھی روکیں';

  @override
  String get protoUci16 => 'حریف نے متوقع چال چلی';

  @override
  String get protoUci17 =>
      'باہر نکلیں؛ Akhara آدھے سیکنڈ بعد پروسیس روک دیتا ہے';

  @override
  String get protoUci18 => 'انجن کا نام اور مصنف';

  @override
  String get protoUci19 => 'ہینڈ شیک کا اختتام';

  @override
  String get protoUci20 => 'isready کا جواب';

  @override
  String get protoUci21 => 'آپشن: check، spin، combo، string یا button';

  @override
  String get protoUci22 => 'چال؛ ریفری اسے جانچتا ہے';

  @override
  String get protoUci23 => 'متوقع جواب؛ نظرانداز';

  @override
  String get protoUci24 => 'قدر؛ فیصلے کے لیے چال سے پہلے کی آخری گنی جاتی ہے';

  @override
  String get protoUci25 => 'قدر کو حد کے طور پر نشان زد کرتا ہے؛ نشان نظرانداز';

  @override
  String get protoUci26 => 'تلاش کی گہرائی';

  @override
  String get protoUci27 => 'وقت، نوڈز اور رفتار';

  @override
  String get protoUci28 => 'بنیادی ویریئیشن (یا کئی)';

  @override
  String get protoUci29 => 'اس وقت تلاش ہونے والی چال';

  @override
  String get protoUci30 => 'ہیش کا استعمال، ٹیبل بیس ہٹس، CPU لوڈ';

  @override
  String get protoUci31 => 'آزاد متن';

  @override
  String get protoUci32 => 'تردیدیں اور زیرِ تلاش لائنیں';

  @override
  String get protoUci33 => 'تحفظ اور رجسٹریشن کی حالت';

  @override
  String get protoXb1 => 'xboard موڈ پر جائیں';

  @override
  String get protoXb2 =>
      'پروٹوکول ورژن؛ Akhara 2 بھیجتا ہے اور features کا 2 سیکنڈ انتظار کرتا ہے؛ نہ ملیں تو ورژن 1';

  @override
  String get protoXb3 => 'feature کا جواب؛ Akhara سب قبول کرتا ہے';

  @override
  String get protoXb4 => 'ابتدائی پوزیشن سے نیا کھیل';

  @override
  String get protoXb5 => 'یہ ویریئنٹ کھیلیں';

  @override
  String get protoXb6 =>
      'دی گئی چالیں چلیں، سوچیں نہیں؛ Akhara ورژن 2 کے انجن کو یہیں رکھتا ہے';

  @override
  String get protoXb7 => 'باری والے فریق کے لیے سوچیں اور چلیں';

  @override
  String get protoXb8 => 'دوسرا فریق کھیلیں اور انتظار کریں';

  @override
  String get protoXb9 => 'پروٹوکول 1: باری اور انجن کا فریق طے کریں';

  @override
  String get protoXb10 => 'ٹائم کنٹرول؛ Akhara level 0 MIN:SS INC بھیجتا ہے';

  @override
  String get protoXb11 => 'فی چال مقررہ سیکنڈ / مقررہ گہرائی';

  @override
  String get protoXb12 => 'وقت کو نوڈز میں گنیں';

  @override
  String get protoXb13 => 'اپنی اور حریف کی گھڑی سیکنڈ کے سوویں حصوں میں';

  @override
  String get protoXb14 => 'حریف کی چال؛ san=1 کے بعد SAN میں';

  @override
  String get protoXb15 => 'ابھی چلیں';

  @override
  String get protoXb16 => 'pong N کا انتظار';

  @override
  String get protoXb17 => 'حریف ڈرا کی پیشکش کرتا ہے';

  @override
  String get protoXb18 => 'کھیل ختم ہو گیا';

  @override
  String get protoXb19 =>
      'پوزیشن سیٹ کریں؛ آغاز روایتی نہ ہو تو Akhara بھیجتا ہے';

  @override
  String get protoXb20 => 'پروٹوکول 1: مہرہ بہ مہرہ پوزیشن بنائیں';

  @override
  String get protoXb21 => 'اشارہ / کتاب کی چالیں';

  @override
  String get protoXb22 => 'ایک / دو چالیں واپس لیں';

  @override
  String get protoXb23 => 'حریف کے وقت سوچنا آن / آف؛ Akhara easy بھیجتا ہے';

  @override
  String get protoXb24 => 'سوچ کا آؤٹ پٹ آن / آف؛ Akhara post بھیجتا ہے';

  @override
  String get protoXb25 => 'تجزیہ موڈ اور اس سے نکلنا';

  @override
  String get protoXb26 => 'حریف اور شطرنج سرور کے بارے میں';

  @override
  String get protoXb27 => 'روکیں اور جاری رکھیں';

  @override
  String get protoXb28 => 'میموری، تھریڈز، اینڈ گیم ٹیبلز';

  @override
  String get protoXb29 =>
      'آپشن سیٹ کریں؛ Akhara بدلے ہوئے بھیجتا ہے، چیک باکس 1 یا 0';

  @override
  String get protoXb30 => 'تجزیے اور بورڈ ہائی لائٹ کی اضافی چیزیں';

  @override
  String get protoXb31 => 'باہر نکلیں';

  @override
  String get protoXb32 => 'انجن کی خصوصیات؛ نیچے دیکھیں';

  @override
  String get protoXb33 => 'چال: کوآرڈینیٹس، O-O یا SAN؛ Akhara اسے بدلتا ہے';

  @override
  String get protoXb34 =>
      'سوچ کا آؤٹ پٹ: سینٹی پیادوں میں قدر، 100000+N یعنی N میں مات';

  @override
  String get protoXb35 => 'ping کا جواب';

  @override
  String get protoXb36 => 'انجن ہار مان لیتا ہے اور ہارتا ہے';

  @override
  String get protoXb37 =>
      'نتیجے کا دعویٰ؛ چال کے بجائے ہو تو غلط دعوے کے طور پر ہار';

  @override
  String get protoXb38 => 'ڈرا کی پیشکش؛ نظرانداز';

  @override
  String get protoXb39 => 'انجن ریفری کی منظور شدہ چال رد کرتا ہے؛ ہار';

  @override
  String get protoXb40 => 'ایسی کمانڈ جو انجن نہیں جانتا؛ نظرانداز';

  @override
  String get protoXb41 => 'hint کا جواب';

  @override
  String get protoXb42 => 'صارف کے لیے پیغامات اور سوالات';

  @override
  String get protoXb43 => 'شطرنج سرور پر پیغامات';

  @override
  String get protoXb44 => 'GUI کے لیے بورڈ ہائی لائٹس اور ویریئنٹ سیٹ اپ';

  @override
  String get protoXb45 => '1: انجن ping کا جواب دیتا ہے';

  @override
  String get protoXb46 => '1: edit کی جگہ setboard';

  @override
  String get protoXb47 => '1: چالیں usermove MOVE کے طور پر آتی ہیں';

  @override
  String get protoXb48 => '1: چالیں دونوں طرف SAN میں';

  @override
  String get protoXb49 => 'انجن کا نام';

  @override
  String get protoXb50 => 'ایک آپشن، مثلاً Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: ہر کھیل کے لیے نیا پروسیس';

  @override
  String get protoXb52 => '0: مزید انتظار، 1: features مکمل';

  @override
  String get protoXb53 => '0: time اور otim نہیں؛ Akhara پھر بھی بھیجتا ہے';

  @override
  String get protoXb54 => 'انجن ان میں سے کون سی کمانڈز جانتا ہے';

  @override
  String get protoXb55 => 'کیا وہ white/black، ics اور name چاہتا ہے';

  @override
  String get protoXb56 => 'انجن کے متوقع سگنلز';

  @override
  String get protoXb57 => 'انجن کے کھیلے جانے والے ویریئنٹس';

  @override
  String get protoXb58 => 'انجن ان میں سے کون سی سیٹنگز لیتا ہے';

  @override
  String get protoXb59 => 'کیا انجن ان اضافی چیزوں کو جانتا ہے';

  @override
  String get evalWhiteBetter => 'سفید بہتر';

  @override
  String get evalBlackBetter => 'سیاہ بہتر';

  @override
  String get evalLevel => 'برابر';

  @override
  String evalDepth(int depth) {
    return 'گہرائی $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds سیکنڈ';
  }

  @override
  String get about => 'تعارف';

  @override
  String get aboutLicenseTitle => 'لائسنس';

  @override
  String get aboutLicenseBody =>
      'Akhara، GNU General Public License ورژن 3 کے تحت آزاد سافٹ ویئر ہے۔ آپ اسے استعمال کر سکتے ہیں، اس کا مطالعہ کر سکتے ہیں، اسے شیئر کر سکتے ہیں اور بدل سکتے ہیں؛ نقول اور بدلے ہوئے ورژن اسی لائسنس کے تحت رہتے ہیں۔ اس کی کوئی ضمانت نہیں۔';

  @override
  String get thirdPartyLicenses => 'فریقِ ثالث کے لائسنس';

  @override
  String get contributors => 'معاونین';

  @override
  String get contributorAuthor => 'مصنف';

  @override
  String get contributorNotation => 'نہ چلے پیادوں اور ترقی کے لیے FEN اندراج';

  @override
  String get contributorFairyStockfish => 'Fairy-Stockfish، منصف کے اندر شامل';

  @override
  String get contributorConsultant => 'مشیر';

  @override
  String get reportProblem => 'مسئلہ بتائیں';

  @override
  String reportProblemBody(String address) {
    return '$address پر لکھیں: آپ نے کیا کیا، کیا ہوا اور آپ کیا توقع کر رہے تھے۔ اگر یہ کسی بازی میں ہوا تو اس کا PGN بھی بھیجیں: «PGN کے ساتھ لکھیں» آخری ٹورنامنٹ کی بازیاں خط میں ڈال دیتا ہے، یا «PGN محفوظ کریں» سے محفوظ کی گئی فائل منسلک کریں۔';
  }

  @override
  String get writeLetter => 'خط لکھیں';

  @override
  String get writeLetterWithPgn => 'PGN کے ساتھ لکھیں';

  @override
  String get mailBodyTemplate =>
      'میں نے کیا کیا:\n\nکیا ہوا:\n\nمیں کیا توقع کر رہا/رہی تھا/تھی:\n';

  @override
  String get mailPgnInClipboard =>
      'PGN خط کے لیے بہت لمبا ہے: یہ کلپ بورڈ میں ہے، اسے «PGN:» کے نیچے چسپاں کریں۔';

  @override
  String mailNoClient(String address) {
    return 'کوئی میل ایپ نہیں کھلی: پتا $address کلپ بورڈ میں ہے۔';
  }

  @override
  String get endCheckmate => 'شہ مات';

  @override
  String endResignAdjudicated(String engine) {
    return 'فیصلہ: $engine نے ہاری ہوئی پوزیشن بتائی';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine نے غیر قانونی چال چلی: $move';
  }

  @override
  String endTime(String engine) {
    return '$engine کا وقت ختم ہو گیا';
  }

  @override
  String endFailure(String engine) {
    return '$engine نے کام کرنا بند کر دیا';
  }

  @override
  String endResigned(String engine) {
    return '$engine نے ہار مان لی';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine نے ایسے نتیجے کا دعویٰ کیا جو قواعد نہیں دیتے: $claim';
  }

  @override
  String get endVariantRule => 'اس کھیل کا اپنا قاعدہ';

  @override
  String get causeFirstMove =>
      'پہلی ہی چال پر ناکام: انجن شاید یہ کھیل یا یہ ابتدائی پوزیشن نہیں جانتا۔';

  @override
  String get causeIllegal =>
      'عموماً کوئی ترتیب جو اس کھیل سے میل نہیں کھاتی، یا انجن کی خرابی۔';

  @override
  String get causeTime =>
      'اگر تاخیر صرف چند ملی سیکنڈ کی ہے تو وقت کی گنجائش بڑھائیں۔';

  @override
  String get causeFailure => 'انجن کی کمانڈ اور اس کی فائلیں جانچیں۔';

  @override
  String get causeFalseClaim =>
      'انجن اس کھیل کے قواعد Akhara سے مختلف طریقے سے گنتا ہے۔';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine اپنے کھیلوں کی فہرست میں $game نہیں بتاتا۔';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine کو $game کے بجائے $value پر سیٹ کیا گیا ہے: اس کی ترتیبات میں ویرینٹ جانچیں۔';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine Chess960 کی کیسلنگ نہیں جانتا (UCI_Chess960 کا اختیار نہیں)۔';
  }

  @override
  String warnFailures(String ending) {
    return 'لگاتار دوسری ناکامی: $ending۔';
  }

  @override
  String get warnHeld => 'ٹورنامنٹ جاری رکھیں یا روک دیں؟';

  @override
  String get tryIt => 'آزمائیں';

  @override
  String get mode => 'موڈ';

  @override
  String get modeQuick => 'فوری میچ';

  @override
  String get modeExact => 'درست موازنہ';

  @override
  String get modeNewVersion => 'نیا ورژن';

  @override
  String get modeQuickHint =>
      'ہر انجن جوڑے کی چار بازیاں، ایک ایک کر کے: دیکھیں کون بہتر کھیلتا ہے۔';

  @override
  String get modeExactHint =>
      'ہر جوڑے کی 200 بازیاں: طاقت کا فرق تقریباً ±40 Elo تک درست۔';

  @override
  String get modeNewVersionHint =>
      'دو انجن، نیا ورژن پہلے: جواب واضح ہوتے ہی میچ خود رک جاتا ہے۔';

  @override
  String get modeOwnHint =>
      'آپ کی اپنی ترتیبات۔ موڈ راؤنڈ، فیصلہ اور SPRT بدل دے گا۔';

  @override
  String get advanced => 'اعلیٰ';

  @override
  String get advancedHint => 'فیصلہ، SPRT، وقت کی گنجائش، PGN فائل';

  @override
  String get openingsBuiltIn => 'شامل اوپننگز';

  @override
  String get openingsPieces17 => '17 مہروں کی صف بندیاں';

  @override
  String get openingsHint =>
      'ہر اوپننگ رنگ بدل کر دو بار کھیلی جاتی ہے۔ اوپننگ کے بغیر انجن اکثر وہی بازی دہراتے ہیں۔';

  @override
  String get openingsNone =>
      'اس کھیل کی کوئی شامل اوپننگ نہیں۔ فائل کے بغیر انجن اکثر وہی بازی دہراتے ہیں۔';

  @override
  String get problemEngineTimeControl =>
      'ایک انجن کا اپنا وقت کنٹرول غلط ہے: سیکنڈ + اضافہ لکھیں، اعشاریہ نقطے کے ساتھ، مثلاً 10+0.1۔';

  @override
  String get problemTimeControl =>
      'وقت کنٹرول: سیکنڈ + اضافہ لکھیں، اعشاریہ نقطے کے ساتھ، مثلاً 10+0.1۔';

  @override
  String get problemSeed => 'سیڈ: 19 ہندسوں تک کا مکمل عدد، یا خالی۔';

  @override
  String get problemOpeningsFile => 'اوپننگ: موجود فائل یا دوسری اوپننگز چنیں۔';

  @override
  String get problemSprtBounds =>
      'SPRT: elo0 کا elo1 سے کم ہونا اور alpha اور beta کا 0 اور 0.5 کے درمیان ہونا ضروری ہے۔';

  @override
  String estimate(String games, String time) {
    return 'بازیاں: $games · تقریباً $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return 'بازیاں: زیادہ سے زیادہ $games · حد سے حد تقریباً $time';
  }

  @override
  String durationSeconds(String n) {
    return '$n سیکنڈ';
  }

  @override
  String durationMinutes(String n) {
    return '$n منٹ';
  }

  @override
  String durationHours(String n) {
    return '$n گھنٹے';
  }

  @override
  String durationDays(String n) {
    return '$n دن';
  }

  @override
  String get history => 'تاریخ';

  @override
  String get historyEmpty =>
      'ابھی کوئی ٹورنامنٹ نہیں۔ ہر ٹورنامنٹ پہلی ختم شدہ بازی سے یہاں محفوظ رہتا ہے۔';

  @override
  String get historyError => 'ٹورنامنٹ محفوظ نہ ہو سکا';

  @override
  String get removeTournamentTitle => 'ٹورنامنٹ ہٹائیں؟';

  @override
  String removeTournamentMessage(String date) {
    return '$date کا ٹورنامنٹ اور اس کی بازیاں حذف ہو جائیں گی۔';
  }

  @override
  String get statusInterrupted => 'ادھورا رہا';

  @override
  String get guideLiveResultsFour =>
      'مرکزی مینو کی تاریخ ہر ٹورنامنٹ کو جدول، ترتیبات اور بازیوں سمیت رکھتی ہے، ایپ بند ہونے کے بعد بھی۔';

  @override
  String get limitClock => 'گھڑی';

  @override
  String get limitNodes => 'فی چال نوڈز';

  @override
  String get limitNodesHint =>
      'گھڑی نہیں: ہر انجن ہر چال پر اتنی پوزیشنیں تلاش کرتا ہے، اس لیے نتائج کمپیوٹر کے بوجھ پر منحصر نہیں۔ صرف UCI انجن۔';

  @override
  String nodesValue(String nodes) {
    return 'فی چال $nodes نوڈز';
  }

  @override
  String estimateGames(String games) {
    return 'بازیاں: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return 'بازیاں: زیادہ سے زیادہ $games';
  }

  @override
  String get problemNodesNeedUci =>
      'فی چال نوڈز کے لیے UCI انجن درکار ہیں: xboard میں یہ حد نہیں۔ گھڑی چنیں۔';

  @override
  String warnPgnUnwritten(String file) {
    return '$file میں لکھا نہیں جا سکا: کیا ڈسک بھر گئی ہے؟ بازیاں محفوظ ہیں اور ممکن ہوتے ہی لکھ دی جائیں گی۔';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file نامکمل ہے: آخری بازیاں لکھی نہیں جا سکیں۔ نیچے کے بٹن سے یا تاریخ سے PGN محفوظ کریں۔';
  }
}
