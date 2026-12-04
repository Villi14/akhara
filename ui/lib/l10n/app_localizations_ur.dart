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
  String get engineOwnTimeControlHint => 'سیکنڈ + اضافہ؛ خالی = ٹورنامنٹ والا';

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
  String get guideFeatureEngines => 'UCI انجن';

  @override
  String get guideFeatureLive => 'براہِ راست درجہ بندی';

  @override
  String get guideOverviewTitle =>
      'ایک اکھاڑا جہاں شطرنج انجن آپس میں کھیلتے ہیں۔';

  @override
  String get guideOverviewBody =>
      'Akhara سترہ مہروں کی بنیاد پر UCI انجنوں کے درمیان مقابلے اور ٹورنامنٹ چلاتا ہے؛ خود نہیں کھیلتا۔ ریفری ہر چال جانچتا ہے، اور آپ کھیل براہِ راست دیکھتے اور انہیں PGN میں محفوظ کرتے ہیں۔';

  @override
  String get guideHighlightOne =>
      'انجن میں کسی انجن کو ایک بار شامل کریں: Akhara اس کے UCI اختیارات پڑھتا ہے اور آپ کی ترتیبات یاد رکھتا ہے۔';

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
      'انجن ایک پروگرام ہے جو UCI بولتا ہے۔ Akhara اسے الگ پروسیس میں چلاتا ہے، اس کے اختیارات پڑھتا ہے، آپ کے بدلے ہوئے بھیجتا ہے اور ناکام ہونے پر اسے بدل دیتا ہے۔';

  @override
  String get guideEnginesStepsTitle => 'انجن شامل کرنا';

  @override
  String get guideEnginesStepOne =>
      'انجن شامل کریں دبائیں اور نام اور کمانڈ لکھیں: پروگرام اور اس کے دلائل، اور ضرورت ہو تو کام کا فولڈر۔';

  @override
  String get guideEnginesStepTwo =>
      'انجن سے اختیارات پڑھیں دبائیں: اس کے UCI اختیارات نیچے آتے ہیں، اور آپ کے بدلے ہوئے * سے نشان زد ہوتے ہیں۔';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish سترہ مہرے ایک ویریئنٹ فائل سے سیکھتا ہے: VariantPath میں akhara17.ini اور UCI_Variant میں akhara17 رکھیں، پھر اختیارات دوبارہ پڑھیں۔';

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
  String get guideTournamentGamesOne =>
      'راؤنڈ، اور ایک وقت میں کتنے کھیل چلیں۔';

  @override
  String get guideTournamentGamesTwo =>
      'وقت کنٹرول سیکنڈ + اضافہ میں، مثلاً 10+0.1۔';

  @override
  String get guideTournamentGamesThree =>
      'اوپننگ FEN یا EPD فائل سے، ترتیب سے یا سیڈ سے ملا کر؛ خالی ہو تو روایتی آغاز۔';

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
}
