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

  @override
  String get skipOnboarding => 'تخطٍّ';

  @override
  String get onboardingTabOverview => 'نظرة عامة';

  @override
  String get onboardingTabPieces => 'القطع';

  @override
  String get onboardingSectionsLabel => 'الأقسام';

  @override
  String get onboardingOverviewHighlightsTitle => 'ما الذي تتوقّعه';

  @override
  String get onboardingPieceKnightLeaps => 'قفزات الحصان';

  @override
  String get rulesAtAGlance => 'القواعد بلمحة';

  @override
  String get learnAkhara => 'تعرّف على Akhara';

  @override
  String get guideFeaturePieces => '17 قطعة';

  @override
  String get guideFeatureEngines => 'محركات UCI';

  @override
  String get guideFeatureLive => 'الترتيب المباشر';

  @override
  String get guideOverviewTitle => 'ساحة تتبارى فيها محركات الشطرنج.';

  @override
  String get guideOverviewBody =>
      'تدير Akhara مباريات وبطولات بين محركات UCI على أساس 17 قطعة، ولا تلعب بنفسها. يتحقق الحَكَم من كل نقلة، وتشاهد أنت المباريات مباشرةً وتحفظها بصيغة PGN.';

  @override
  String get guideHighlightOne =>
      'أضف المحرك مرة واحدة في «المحركات»: تقرأ Akhara خيارات UCI الخاصة به وتحفظ إعداداتك.';

  @override
  String get guideHighlightTwo =>
      'جهّز دوريًا أو «قفازًا» في «البطولة» ثم اضغط «ابدأ».';

  @override
  String get guideHighlightThree =>
      'تابع كل مباراة في «المباريات المباشرة»: الرقعة والساعات والترتيب مع Elo وملف PGN للحفظ.';

  @override
  String get guidePiecesTitle => 'سبع عشرة قطعة من ثلاثة أجزاء بسيطة.';

  @override
  String get guidePiecesBody =>
      'تتحرك القطعة أفقيًا وعموديًا إما لا تتحرك، أو خطوة واحدة (W)، أو أي مسافة (R)؛ وقطريًا إما لا تتحرك، أو خطوة واحدة (F)، أو أي مسافة (B)؛ وتقفز كالحصان (N) أو لا. 3 × 3 × 2 − 1 = 17: الملك والوزير والرخ والفيل والحصان، واثنتا عشرة قطعة أخرى.';

  @override
  String get guidePieceOrthStep => 'خطوة واحدة أفقيًا وعموديًا (W)';

  @override
  String get guidePieceOrthSlide => 'أي مسافة أفقيًا وعموديًا (R)';

  @override
  String get guidePieceDiagStep => 'خطوة واحدة قطريًا (F)';

  @override
  String get guidePieceDiagSlide => 'أي مسافة قطريًا (B)';

  @override
  String get guidePieceKnight => 'يقفز كالحصان (N)';

  @override
  String get guidePieceRoyal => 'ملكية: لا يجوز تركها في كش أبدًا';

  @override
  String guidePieceLetter(String letter) {
    return 'حرف FEN: $letter';
  }

  @override
  String get guideStepsAndSlides => 'الخطوات والانزلاقات';

  @override
  String get guideRuleOne =>
      'وفي ما عدا ذلك قواعد الشطرنج: الكش والكش مات والتعادل بالإغلاق والتكرار كالمعتاد.';

  @override
  String get guideRuleTwo =>
      'الطرف الذي لا يبدأ بالجيش التقليدي يلعب بقواعد المتغيّر: لا تبييت، وتترقى البيادق أيضًا إلى A وC وM، ويحق لكل بيدق التقدم خطوتين مرة واحدة من أي صف.';

  @override
  String get guideRuleThree =>
      'لا تترقى البيادق أبدًا إلى القطع التسع الجديدة؛ وما دامت على الرقعة فقاعدتا الخمسين نقلة ونقص المواد معطّلتان.';

  @override
  String get guideEnginesTitle => 'أضف المحرك مرة واحدة واستخدمه في كل بطولة.';

  @override
  String get guideEnginesBody =>
      'المحرك برنامج يتواصل عبر UCI. تشغّله Akhara في عملية مستقلة، وتقرأ الخيارات التي يقدمها، وترسل ما تغيّره، وتستبدله إن تعطّل.';

  @override
  String get guideEnginesStepsTitle => 'إضافة محرك';

  @override
  String get guideEnginesStepOne =>
      'اضغط «إضافة محرك» واكتب الاسم والأمر: الملف التنفيذي ووسائطه، ومجلد العمل إن احتاج إليه.';

  @override
  String get guideEnginesStepTwo =>
      'اضغط «قراءة خيارات المحرك»: تظهر خيارات UCI في الأسفل، ويُعلَّم ما تغيّره بـ *.';

  @override
  String get guideEnginesStepThree =>
      'يتعلّم Fairy-Stockfish القطع السبع عشرة من ملف متغيّر: اضبط VariantPath على akhara17.ini وUCI_Variant على akhara17، ثم اقرأ الخيارات مجددًا.';

  @override
  String get guideEnginesStepFour =>
      'يمكن أن يكون للمحرك ضبط وقت خاص به، أو أن يُشغَّل من جديد في كل مباراة، أو أن يلعب دون NNUE باسم خاص.';

  @override
  String get guideTournamentTitle => 'بطولة في خطوتين.';

  @override
  String get guideTournamentBody =>
      'أولًا النظام والمحركات المشاركة، ثم إعدادات اللعب. يصبح زر «ابدأ» ذهبيًا حين يكتمل الإعداد.';

  @override
  String get guideTournamentEnginesTitle => 'النظام والمحركات';

  @override
  String get guideTournamentEnginesOne =>
      'الدوري: يلعب كل محرك ضد كل المحركات الأخرى. القفاز: يلعب المحرك الأول ضد كل واحد من الآخرين.';

  @override
  String get guideTournamentEnginesTwo =>
      'انقر على محرك لإدخاله أو إخراجه. يفتح الترس إعداداته بجانب القائمة، ويضيف زر النسخ نسخة ثانية بإعدادات أخرى، مثلًا دون NNUE.';

  @override
  String get guideTournamentGamesOne =>
      'عدد الجولات، وكم مباراة تجري في وقت واحد.';

  @override
  String get guideTournamentGamesTwo =>
      'ضبط الوقت بالثواني + الزيادة، مثل 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'الافتتاحيات من ملف FEN أو EPD، بالترتيب أو مخلوطة بحسب البذرة؛ والفارغ هو الوضع التقليدي.';

  @override
  String get guideTournamentGamesFour =>
      'التحكيم يُنهي المباريات الواضحة مبكرًا: تعادل أو استسلام حين تتفق التقييمات لعدد من النقلات.';

  @override
  String get guideTournamentGamesFive =>
      'يوقف SPRT بين محركين المباراة فور أن يحسم الاختبار.';

  @override
  String get guideLiveTitle => 'شاهد كل مباراة أثناء لعبها.';

  @override
  String get guideLiveBody =>
      'تعرض «المباريات المباشرة» البطولة الجارية: رقعة المباراة التي تختارها، والساعتين، والنقلات، والترتيب وهو يتغيّر.';

  @override
  String get guideLiveResultsTitle => 'الترتيب والنتائج';

  @override
  String get guideLiveResultsOne =>
      'يعرض الترتيب النقاط والفوز-التعادل-الخسارة وElo مع هامش الخطأ؛ ومع SPRT يُظهر شريط مدى تقدّم الاختبار.';

  @override
  String get guideLiveResultsTwo =>
      'تتجمع المباريات المنتهية في جدول؛ انقر على إحداها لإعادة عرضها على الرقعة.';

  @override
  String get guideLiveResultsThree =>
      'يوقف «إيقاف مؤقت» البطولة مؤقتًا ويُنهيها «إيقاف»؛ ويحفظ «حفظ PGN» المباريات المنتهية.';

  @override
  String get guideLiveKeysTitle => 'لوحة المفاتيح';

  @override
  String get guideLiveKeysOne =>
      '← و→ للتنقل بين النقلات؛ وHome وEnd للانتقال إلى البداية وإلى آخر نقلة.';

  @override
  String get guideLiveKeysTwo =>
      'المسافة توقف الرقعة عند النقلة الحالية أو تعود لمتابعة المباراة.';
}
