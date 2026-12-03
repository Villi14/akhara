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
}
