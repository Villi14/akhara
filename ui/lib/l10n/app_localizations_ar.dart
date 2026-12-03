// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get boardSection => 'الرقعة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get classic => 'كلاسيكي';

  @override
  String get contrast => 'تباين';

  @override
  String get cream => 'كريمي';

  @override
  String get docs => 'الوثائق';

  @override
  String get emerald => 'زمرّد';

  @override
  String get language => 'اللغة';

  @override
  String get languageSystemDefault => 'لغة النظام';

  @override
  String get lavender => 'خزامى';

  @override
  String get mahogany => 'ماهوجني';

  @override
  String get mainMenuGames => 'المباريات';

  @override
  String get midnight => 'منتصف الليل';

  @override
  String get mint => 'نعناع';

  @override
  String get mist => 'ضباب';

  @override
  String get moveHistoryTitle => 'سجل النقلات';

  @override
  String get moveListEmpty => 'ستظهر النقلات هنا';

  @override
  String get ocean => 'محيط';

  @override
  String get options => 'الخيارات';

  @override
  String get paper => 'ورق';

  @override
  String get quickSelect => 'اختيار سريع';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get resetAllSettings => 'إعادة ضبط كل الإعدادات';

  @override
  String get resetSettingsMessage =>
      'هل تريد فعلًا إعادة كل الإعدادات إلى قيمها الافتراضية؟';

  @override
  String get resetSettingsTitle => 'إعادة ضبط الإعدادات؟';

  @override
  String get rosewood => 'خشب الورد';

  @override
  String get settings => 'الإعدادات';

  @override
  String get sky => 'سماء';

  @override
  String get slate => 'أردوازي';

  @override
  String get uiSection => 'الواجهة';

  @override
  String get walnut => 'جوز';

  @override
  String get wood => 'بلوط';

  @override
  String get engines => 'المحركات';

  @override
  String get engine => 'المحرك';

  @override
  String get tournament => 'البطولة';

  @override
  String get liveGames => 'المباريات المباشرة';

  @override
  String get addEngine => 'إضافة محرك';

  @override
  String get noEnginesYet => 'لا محركات بعد: أضف واحدًا عبر «إضافة محرك».';

  @override
  String get selectEngineHint => 'اختر محركًا على اليسار لتعديله.';

  @override
  String get noCommand => 'بلا أمر';

  @override
  String get engineName => 'الاسم';

  @override
  String get engineCommand => 'الأمر (البرنامج والوسائط)';

  @override
  String get engineDirectory => 'مجلد العمل';

  @override
  String get engineOwnTimeControl => 'تحكم زمني خاص';

  @override
  String get engineOwnTimeControlHint => 'ثوانٍ + زيادة؛ فارغ = تحكم البطولة';

  @override
  String get engineRestart => 'عملية جديدة لكل مباراة';

  @override
  String get engineRestartSubtitle => 'تشغيل المحرك من جديد لكل مباراة';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'مفعّل';

  @override
  String nnueOffSubtitle(String name) {
    return 'معطّل: يلعب باسم «$name»';
  }

  @override
  String get readOptions => 'قراءة خيارات المحرك';

  @override
  String get readOptionsAgain => 'قراءة الخيارات مجددًا';

  @override
  String get readingOptions => 'جارٍ قراءة الخيارات…';

  @override
  String get uciOptions => 'خيارات UCI';

  @override
  String get uciOptionsHint =>
      'تُرسَل الخيارات المعدّلة (*) إلى المحرك. بعد تغيير VariantPath اقرأ الخيارات مجددًا.';

  @override
  String get remove => 'إزالة';

  @override
  String get removeEngineTitle => 'إزالة المحرك؟';

  @override
  String removeEngineMessage(String name) {
    return 'ستُزال $name من القائمة ومن البطولة.';
  }

  @override
  String get choose => 'اختيار…';

  @override
  String get akharaBinary => 'برنامج akhara';

  @override
  String get akharaBinaryAutomatic => 'فارغ = يُعثر عليه تلقائيًا';

  @override
  String akharaUsing(String path) {
    return 'المستخدم: $path';
  }

  @override
  String get akharaNotFound => 'غير موجود: اختر برنامج akhara';

  @override
  String get playingEngines => 'المحركات بترتيب اللعب';

  @override
  String get playingEnginesHint =>
      'انقر محركًا لإضافته أو إخراجه. يفتح الترس إعداداته، ويضيف زر النسخ محركًا ثانيًا لضبطه بشكل مختلف.';

  @override
  String get noEnginesForTournament => 'لا محركات بعد: أضفها في المحركات.';

  @override
  String ownTimeControlValue(String tc) {
    return 'تحكم زمني خاص $tc';
  }

  @override
  String get format => 'النظام';

  @override
  String get roundRobin => 'دوري';

  @override
  String get gauntlet => 'قفاز';

  @override
  String get roundRobinHint => 'كل محرك يلعب ضد كل محرك آخر.';

  @override
  String get gauntletHint =>
      'يلعب المحرك الأول ضد كل من الآخرين، ولا يلعب الآخرون فيما بينهم.';

  @override
  String get next => 'التالي';

  @override
  String get gameSettings => 'إعدادات اللعب';

  @override
  String get games => 'المباريات';

  @override
  String get engineSettingsHint =>
      'انقر الترس على محرك لضبطه هنا: القوة، NNUE، خيارات أخرى.';

  @override
  String get rounds => 'الجولات';

  @override
  String get gamesAtOnce => 'مباريات في وقت واحد';

  @override
  String get event => 'الحدث';

  @override
  String get time => 'الوقت';

  @override
  String get timeControl => 'التحكم الزمني';

  @override
  String get timeControlHint => 'ثوانٍ + زيادة، مثل 10+0.1';

  @override
  String get timeMargin => 'الهامش (مللي ثانية)';

  @override
  String get openings => 'الافتتاحيات';

  @override
  String get openingsFile => 'ملف FEN / EPD';

  @override
  String get openingsFileHint => 'فارغ = وضعية البداية المعتادة';

  @override
  String get randomOrder => 'ترتيب عشوائي';

  @override
  String get randomOrderSubtitle => 'خلط الافتتاحيات مرة واحدة حسب البذرة';

  @override
  String get seed => 'البذرة';

  @override
  String get seedHint => 'فارغ = عشوائية';

  @override
  String get adjudication => 'التحكيم';

  @override
  String get adjudicationHint => '0 = معطّل. التقييمات بأجزاء المئة من البيدق.';

  @override
  String get drawFromMove => 'التعادل من النقلة';

  @override
  String get drawMoves => 'التعادل: نقلات';

  @override
  String get drawScore => 'التعادل: |التقييم|';

  @override
  String get resignMoves => 'الاستسلام: نقلات';

  @override
  String get resignScore => 'الاستسلام: التقييم';

  @override
  String get maxMoves => 'أقصى عدد للنقلات';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'محركان؛ الجولات هي الحد الأعلى';

  @override
  String get pgnFile => 'إلحاق المباريات بـ';

  @override
  String get pgnFileHint =>
      'فارغ = لا شيء؛ يمكن للمباريات المباشرة حفظها أيضًا';

  @override
  String get tournamentRunning => 'هناك بطولة جارية.';

  @override
  String get problemNoAkhara =>
      'لم يُعثر على برنامج akhara: حدد مساره في الإعدادات.';

  @override
  String get problemTooFewEngines => 'اختر محركين على الأقل.';

  @override
  String get problemSameName => 'لمحركين مختارين الاسم نفسه.';

  @override
  String get problemSprtNeedsTwo => 'يحتاج SPRT إلى محركين بالضبط.';

  @override
  String get noTournamentYet => 'لا بطولة بعد: أعدّ واحدة في البطولة.';

  @override
  String get statusRunning => 'جارية';

  @override
  String get statusStarting => 'تبدأ';

  @override
  String get statusFinished => 'انتهت';

  @override
  String get statusStopped => 'أوقفت';

  @override
  String get statusPaused => 'متوقف مؤقتًا';

  @override
  String get statusFailed => 'فشلت';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total مباراة';
  }

  @override
  String seedValue(int seed) {
    return 'البذرة $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'المباراة $number · الجولة $round';
  }

  @override
  String get startPosition => 'وضعية البداية';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'النقلة $number: $san ($ms مللي ثانية)';
  }

  @override
  String get standings => 'الترتيب';

  @override
  String get pointsShort => 'نقاط';

  @override
  String get winDrawLossShort => 'ف-ت-خ';

  @override
  String sprtAccepted(String hypothesis) {
    return 'قُبلت $hypothesis';
  }

  @override
  String get finishedGames => 'المباريات المنتهية';

  @override
  String get stop => 'إيقاف';

  @override
  String get pauseTournament => 'إيقاف مؤقت';

  @override
  String get resumeTournament => 'استئناف';

  @override
  String get savePgn => 'حفظ PGN';

  @override
  String get startTournament => 'ابدأ';
}
