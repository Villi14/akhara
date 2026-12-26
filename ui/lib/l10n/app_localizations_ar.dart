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
  String get piecesSection => 'القطع';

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
  String get engineOwnTimeControlHint =>
      'ثوانٍ + زيادة؛ فارغ = تحكم البطولة · nodes=100000';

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
  String get gameVariant => 'اللعبة';

  @override
  String get akharaGame => 'Akhara: القطع السبع عشرة';

  @override
  String get variantHint =>
      'تحكم قواعد Fairy-Stockfish أي لعبة أخرى؛ تتلقى محركات UCI الخيار UCI_Variant (و VariantPath)، ومحركات xboard الأمر «variant NAME»';

  @override
  String get variantFile => 'ملف المتغيرات';

  @override
  String get variantFileHint => 'ملف variants.ini؛ تُضاف ألعابه إلى القائمة';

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
  String get sprtGain => 'تحسّن';

  @override
  String get sprtNoRegression => 'بلا تراجع';

  @override
  String get sprtGainHint =>
      'هل المحرك الأول أقوى من الثاني؟ لتغيير يُفترض أن يزيد القوة.';

  @override
  String get sprtNoRegressionHint =>
      'هل المحرك الأول ليس أضعف من الثاني؟ لإصلاح أو تبسيط.';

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
  String get problemMixedProtocols =>
      'يجب أن تتحدث كل المحركات البروتوكول نفسه: اجعلها كلها UCI أو كلها xboard.';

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
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => 'الترتيب المباشر';

  @override
  String get guideOverviewTitle => 'ساحة تتبارى فيها محركات الشطرنج.';

  @override
  String get guideOverviewBody =>
      'تدير Akhara مباريات وبطولات بين محركات UCI أو xboard على أساس 17 قطعة أو في أي متغيّر من Fairy-Stockfish، ولا تلعب بنفسها. يتحقق الحَكَم من كل نقلة — وفيه Fairy-Stockfish مدمج يحكم كل متغيّر بقواعده — وتشاهد أنت المباريات مباشرةً وتحفظها بصيغة PGN.';

  @override
  String get guideHighlightOne =>
      'أضف المحرك مرة واحدة في «المحركات»، UCI أو xboard: تقرأ Akhara خياراته وتحفظ إعداداتك.';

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
      'المحرك برنامج يتواصل عبر UCI أو xboard. تشغّله Akhara في عملية مستقلة، وتقرأ الخيارات التي يقدمها، وترسل ما تغيّره، وتستبدله إن تعطّل.';

  @override
  String get guideEnginesStepsTitle => 'إضافة محرك';

  @override
  String get guideEnginesStepOne =>
      'اضغط «إضافة محرك» واختر ملف برنامج المحرك: يكتشف Akhara بروتوكوله (UCI أو xboard) واسمه وخياراته. وإن احتاج إلى وسائط فأضفها إلى الأمر.';

  @override
  String get guideEnginesStepTwo =>
      'تظهر الخيارات (UCI option، xboard feature option) في الأسفل، ويُعلَّم ما تغيّره بـ *. ويسأل «قراءة الخيارات مجددًا» المحرك من جديد.';

  @override
  String get guideEnginesStepThree =>
      'يتعلّم Fairy-Stockfish القطع السبع عشرة من ملف متغيّر: اضبط VariantPath على akhara17.ini وUCI_Variant على akhara17sides، ثم اقرأ الخيارات مجددًا. وعبر xboard: VariantPath كذلك و«النوع» على akhara17sides.';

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
  String get guideTournamentGamesGame =>
      'اللعبة: أساس الـ17 قطعة أو أي متغيّر من Fairy-Stockfish، مدمج أو من ملف variants.ini. تحكمها قواعد Fairy-Stockfish، وتُبلَّغ المحركات باللعبة: UCI_Variant وVariantPath، أو variant في xboard.';

  @override
  String get guideTournamentGamesOne =>
      'عدد الجولات، وكم مباراة تجري في وقت واحد.';

  @override
  String get guideTournamentGamesTwo =>
      'ضبط الوقت بالثواني + الزيادة، مثل 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'الافتتاحيات: المدمجة، أو تشكيلات القطع الـ17، أو ملف FEN أو EPD، بالترتيب أو مخلوطة بحسب البذرة.';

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

  @override
  String get engineProtocol => 'البروتوكول';

  @override
  String get engineVariant => 'النوع';

  @override
  String get engineVariantHint =>
      'xboard: يُرسل بصيغة “variant NAME” قبل كل مباراة';

  @override
  String get onboardingTabProtocols => 'البروتوكولات';

  @override
  String get guideProtocolsTitle => 'الأوامر بين Akhara والمحرّك.';

  @override
  String get guideProtocolsBody =>
      'يتحدث كل محرّك UCI أو xboard (CECP) حسب إعداد البروتوكول، وتُكتب النقلات في الاتجاهين بالإحداثيات (e2e4، e7e8q، e1g1). كل أوامر البروتوكولين: النقطة المملوءة لما يستخدمه Akhara، والفارغة لما لا يستخدمه.';

  @override
  String get guideTermsTab => 'المصطلحات';

  @override
  String get guideTermsTitle => 'كلمات مباريات المحركات بلغة بسيطة.';

  @override
  String get guideTermsBody =>
      'معنى الإعدادات والترتيب وشريط الاختبار، وقواعد الشطرنج التي تنهي المباراة.';

  @override
  String get termSprt =>
      'اختبار نسبة الاحتمال التتابعي: مواجهة بين محركين تتوقف فور اتضاح النتيجة، لا بعد عدد ثابت من المباريات.';

  @override
  String get termHypotheses =>
      'الجوابان اللذان يختار الاختبار بينهما. H0: المحرك الأول أقوى من الثاني بمقدار elo0 فقط؛ H1: بمقدار elo1.';

  @override
  String get termBounds =>
      'الحدّان بوحدة Elo للمحرك الأول. يسأل ‎[0, 5]‎ هل تحسّنت النسخة الجديدة، ويسأل ‎[-5, 0]‎ هل هي ليست أضعف. كلما تقارب الحدّان زاد عدد المباريات اللازم.';

  @override
  String get termErrors =>
      'احتمالات الحكم الخاطئ المقبولة: alpha قبول H1 مع أن H0 صحيحة، وbeta قبول H0 مع أن H1 صحيحة. 0.05 تعني 5%.';

  @override
  String get termLlr =>
      'لوغاريتم نسبة الأرجحية: مدى دعم المباريات لـ H1 مقابل H0. عند الحد الأعلى تُقبل H1 وعند الأدنى H0؛ ومع alpha وbeta بقيمة 0.05 يكونان ‎±2.94‎. يعرضه الشريط في المباريات المباشرة.';

  @override
  String get termRounds =>
      'مع SPRT هي أقصى طول للمواجهة. إن انتهت قبل بلوغ أحد الحدّين فلا حكم للاختبار.';

  @override
  String get termElo =>
      'فرق القوة محسوبًا من النتيجة: 0 تعادل بنسبة 50%، و‎+100‎ نحو 64%، و‎+200‎ نحو 76%. وفي الترتيب يكون مقارنةً بخصوم المحرك في هذه البطولة.';

  @override
  String get termMargin =>
      'خطأ Elo بثقة 95%. ما دام أكبر من Elo نفسه فالنتيجة لا تُظهر بعدُ مَن الأقوى.';

  @override
  String get termWdl => 'الفوز والتعادل والخسارة. الفوز نقطة واحدة والتعادل ½.';

  @override
  String get termLos =>
      'احتمال التفوق: احتمال أن يكون المحرك أقوى من خصومه بحسب انتصاراته وخسائره. يعرضه سطر أوامر akhara.';

  @override
  String get termTimeControl =>
      'الوقت المتاح لكل محرك. ‎10+0.1‎ تعني 10 ثوانٍ للمباراة و0.1 إضافية لكل نقلة.';

  @override
  String get termTimeMargin =>
      'مقدار ما يجوز للمحرك أن يتجاوز به ساعته قبل أن يخسر بالوقت.';

  @override
  String get termOpenings =>
      'وضعيات تبدأ منها المباريات كي تختلف. تُلعب كل منها مرتين مع تبديل اللونين، فلا يستفيد منها أي محرك.';

  @override
  String get termAdjudication =>
      'إنهاء المباراة مبكرًا بحسب تقييمات المحركين: تعادل حين يرى كلاهما التكافؤ، وخسارة لمن يرى وضعيته خاسرة.';

  @override
  String get termCp =>
      'سنتي بيدق، جزء من مئة من البيدق: تقييم 150 يعني أفضلية بيدق ونصف.';

  @override
  String get termNnue =>
      'شبكة عصبية صغيرة يقيّم بها المحرك الوضعيات على المعالج. ومن دونها يستخدم المحرك تقييمه المكتوب يدويًا إن وُجد.';

  @override
  String get termDepthName => 'العمق';

  @override
  String get termDepth =>
      'عدد أنصاف النقلات التي حسبها المحرك مسبقًا. نصف النقلة هو نقلة طرف واحد.';

  @override
  String get termFen =>
      'وضعية في سطر نصي واحد: القطع وصاحب الدور وحقوق التبييت. وEPD هو نفسه مع ملاحظات، ويُستخدم لقوائم الافتتاحيات.';

  @override
  String get termPgn =>
      'صيغة نصية للمباريات: اللاعبان والنتيجة والنقلات. يقرؤها كل برنامج شطرنج.';

  @override
  String get termsChessTitle => 'قواعد الشطرنج';

  @override
  String get termStalemateName => 'التعادل بالإغلاق';

  @override
  String get termStalemate =>
      'صاحب الدور لا يملك نقلة قانونية وليس في كش: تعادل.';

  @override
  String get termRepetitionName => 'التكرار الثلاثي';

  @override
  String get termRepetition => 'تتكرر الوضعية نفسها للمرة الثالثة: تعادل.';

  @override
  String get termFiftyName => 'قاعدة الخمسين نقلة';

  @override
  String get termFifty =>
      'خمسون نقلة لكل طرف من دون أسر ومن دون تحريك بيدق: تعادل.';

  @override
  String get termMaterialName => 'نقص المواد';

  @override
  String get termMaterial =>
      'لم يبقَ لأي طرف ما يكفي من القطع للكش مات، مثل ملك ضد ملك: تعادل.';

  @override
  String get termPromotionName => 'الترقية';

  @override
  String get termPromotion =>
      'البيدق الذي يبلغ الصف الأخير يتحول إلى قطعة أخرى.';

  @override
  String get termCastlingName => 'التبييت';

  @override
  String get termCastling =>
      'يتحرك الملك والرخ معًا إن لم يتحرك أي منهما من قبل ولم يكن بينهما شيء ولم يمر الملك بمربع مهدد.';

  @override
  String get termEnPassantName => 'الأخذ بالتجاوز';

  @override
  String get termEnPassant =>
      'البيدق الذي تقدّم خطوتين للتو يمكن أسره كأنه تقدّم خطوة واحدة، في النقلة التالية مباشرة فقط.';

  @override
  String get protoUciToEngine => 'UCI: إلى المحرّك';

  @override
  String get protoUciFromEngine => 'UCI: من المحرّك';

  @override
  String get protoXboardToEngine => 'xboard: إلى المحرّك';

  @override
  String get protoXboardFromEngine => 'xboard: من المحرّك';

  @override
  String get protoXboardFeatures => 'xboard: features (الميزات)';

  @override
  String get protoUci1 => 'التحول إلى UCI؛ يجيب المحرّك بـ id وoption وuciok';

  @override
  String get protoUci2 => 'معلومات إضافية من المحرّك';

  @override
  String get protoUci3 => 'انتظار جاهزية المحرّك (readyok)';

  @override
  String get protoUci4 => 'ضبط خيار؛ يرسل Akhara ما غيّرته';

  @override
  String get protoUci5 => 'تسجيل محرّك محمي';

  @override
  String get protoUci6 => 'الوضعية التالية من مباراة جديدة';

  @override
  String get protoUci7 =>
      'الوضعية؛ يرسل Akhara صيغة fen وكل النقلات من البداية';

  @override
  String get protoUci8 => 'البحث بالساعتين والزيادات بالمللي ثانية';

  @override
  String get protoUci9 => 'النقلات حتى التحكم الزمني التالي';

  @override
  String get protoUci10 => 'البحث حتى عمق أو عدد عقد أو كش مات';

  @override
  String get protoUci11 => 'البحث هذه المدة بالضبط';

  @override
  String get protoUci12 => 'البحث حتى stop';

  @override
  String get protoUci13 => 'البحث في هذه النقلات فقط';

  @override
  String get protoUci14 => 'التفكير في وقت الخصم';

  @override
  String get protoUci15 => 'إيقاف البحث الآن';

  @override
  String get protoUci16 => 'لعب الخصم النقلة المتوقعة';

  @override
  String get protoUci17 => 'الخروج؛ يوقف Akhara العملية بعد نصف ثانية';

  @override
  String get protoUci18 => 'اسم المحرّك ومؤلفه';

  @override
  String get protoUci19 => 'نهاية المصافحة';

  @override
  String get protoUci20 => 'الرد على isready';

  @override
  String get protoUci21 => 'خيار: check أو spin أو combo أو string أو button';

  @override
  String get protoUci22 => 'النقلة؛ ويتحقق منها الحَكَم';

  @override
  String get protoUci23 => 'الرد المتوقع؛ يُتجاهل';

  @override
  String get protoUci24 => 'التقييم؛ يُحتسب للتحكيم آخر تقييم قبل النقلة';

  @override
  String get protoUci25 => 'يَسِم التقييم كحدّ؛ تُتجاهل السمة';

  @override
  String get protoUci26 => 'عمق البحث';

  @override
  String get protoUci27 => 'الوقت والعقد والسرعة';

  @override
  String get protoUci28 => 'الخط الرئيسي (الخطوط)';

  @override
  String get protoUci29 => 'النقلة التي يُبحث فيها الآن';

  @override
  String get protoUci30 =>
      'استخدام الهاش، وإصابات جداول النهايات، وحمل المعالج';

  @override
  String get protoUci31 => 'نص حر';

  @override
  String get protoUci32 => 'التفنيدات والخطوط قيد البحث';

  @override
  String get protoUci33 => 'حالة الحماية والتسجيل';

  @override
  String get protoXb1 => 'التحول إلى وضع xboard';

  @override
  String get protoXb2 =>
      'إصدار البروتوكول؛ يرسل Akhara الرقم 2 وينتظر features ثانيتين؛ وإن لم تصل فالإصدار 1';

  @override
  String get protoXb3 => 'الرد على feature؛ يقبلها Akhara كلها';

  @override
  String get protoXb4 => 'مباراة جديدة من وضعية البداية';

  @override
  String get protoXb5 => 'العب هذا النوع';

  @override
  String get protoXb6 =>
      'نفّذ النقلات المعطاة دون تفكير؛ يُبقي Akhara محرّك الإصدار 2 هنا';

  @override
  String get protoXb7 => 'فكّر والعب للجهة صاحبة الدور';

  @override
  String get protoXb8 => 'العب الجهة الأخرى وانتظر';

  @override
  String get protoXb9 => 'البروتوكول 1: تحديد صاحب الدور وجهة المحرّك';

  @override
  String get protoXb10 => 'التحكم الزمني؛ يرسل Akhara الأمر level 0 MIN:SS INC';

  @override
  String get protoXb11 => 'ثوانٍ ثابتة لكل نقلة / عمق ثابت';

  @override
  String get protoXb12 => 'احتساب الوقت بالعقد';

  @override
  String get protoXb13 => 'ساعته وساعة الخصم بأجزاء المئة من الثانية';

  @override
  String get protoXb14 => 'نقلة الخصم؛ بصيغة SAN بعد san=1';

  @override
  String get protoXb15 => 'العب الآن';

  @override
  String get protoXb16 => 'انتظار pong N';

  @override
  String get protoXb17 => 'الخصم يعرض التعادل';

  @override
  String get protoXb18 => 'انتهت المباراة';

  @override
  String get protoXb19 =>
      'ضبط الوضعية؛ يرسلها Akhara إن لم تكن البداية تقليدية';

  @override
  String get protoXb20 => 'البروتوكول 1: ترتيب الوضعية قطعةً قطعة';

  @override
  String get protoXb21 => 'تلميح / نقلات الكتاب';

  @override
  String get protoXb22 => 'التراجع عن نقلة / نقلتين';

  @override
  String get protoXb23 =>
      'التفكير في وقت الخصم تشغيل / إيقاف؛ يرسل Akhara الأمر easy';

  @override
  String get protoXb24 =>
      'مخرجات التفكير تشغيل / إيقاف؛ يرسل Akhara الأمر post';

  @override
  String get protoXb25 => 'وضع التحليل والخروج منه';

  @override
  String get protoXb26 => 'عن الخصم وخادم الشطرنج';

  @override
  String get protoXb27 => 'إيقاف مؤقت ومتابعة';

  @override
  String get protoXb28 => 'الذاكرة والخيوط وجداول النهايات';

  @override
  String get protoXb29 =>
      'ضبط خيار؛ يرسل Akhara ما غيّرته، ومربع الاختيار 1 أو 0';

  @override
  String get protoXb30 => 'إضافات التحليل وتمييز الرقعة';

  @override
  String get protoXb31 => 'الخروج';

  @override
  String get protoXb32 => 'ميزات المحرّك؛ انظر أدناه';

  @override
  String get protoXb33 => 'النقلة: إحداثيات أو O-O أو SAN؛ ويحوّلها Akhara';

  @override
  String get protoXb34 =>
      'مخرجات التفكير: التقييم بالسنتي-بيدق، و100000+N كش مات في N';

  @override
  String get protoXb35 => 'الرد على ping';

  @override
  String get protoXb36 => 'يستسلم المحرّك ويخسر';

  @override
  String get protoXb37 =>
      'ادعاء نتيجة؛ إن جاء بدل النقلة فهو خسارة كادعاء خاطئ';

  @override
  String get protoXb38 => 'يعرض التعادل؛ يُتجاهل';

  @override
  String get protoXb39 => 'يرفض المحرّك نقلة قبلها الحَكَم؛ فيخسر';

  @override
  String get protoXb40 => 'أمر لا يعرفه المحرّك؛ يُتجاهل';

  @override
  String get protoXb41 => 'الرد على hint';

  @override
  String get protoXb42 => 'رسائل وأسئلة للمستخدم';

  @override
  String get protoXb43 => 'رسائل على خادم شطرنج';

  @override
  String get protoXb44 => 'تمييز الرقعة وإعداد النوع للواجهة';

  @override
  String get protoXb45 => '1: يجيب المحرّك عن ping';

  @override
  String get protoXb46 => '1: setboard بدلًا من edit';

  @override
  String get protoXb47 => '1: تصل النقلات بصيغة usermove MOVE';

  @override
  String get protoXb48 => '1: النقلات بصيغة SAN في الاتجاهين';

  @override
  String get protoXb49 => 'اسم المحرّك';

  @override
  String get protoXb50 => 'خيار واحد، مثل Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: عملية جديدة لكل مباراة';

  @override
  String get protoXb52 => '0: انتظر أطول، 1: اكتملت features';

  @override
  String get protoXb53 => '0: دون time وotim؛ يرسلهما Akhara مع ذلك';

  @override
  String get protoXb54 => 'أيّ هذه الأوامر يعرفها المحرّك';

  @override
  String get protoXb55 => 'هل يريد white/black وics وname';

  @override
  String get protoXb56 => 'الإشارات التي يتوقعها المحرّك';

  @override
  String get protoXb57 => 'الأنواع التي يلعبها المحرّك';

  @override
  String get protoXb58 => 'أيّ هذه الإعدادات يقبلها المحرّك';

  @override
  String get protoXb59 => 'هل يعرف المحرّك هذه الإضافات';

  @override
  String get evalWhiteBetter => 'الأبيض أفضل';

  @override
  String get evalBlackBetter => 'الأسود أفضل';

  @override
  String get evalLevel => 'تعادل';

  @override
  String evalDepth(int depth) {
    return 'العمق $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds ث';
  }

  @override
  String get about => 'حول';

  @override
  String get aboutLicenseTitle => 'الترخيص';

  @override
  String get aboutLicenseBody =>
      'Akhara برنامج حر بموجب رخصة غنو العمومية (GNU General Public License)، الإصدار 3. يمكنك استخدامه ودراسته ومشاركته وتعديله؛ وتبقى النسخ والإصدارات المعدّلة تحت الرخصة نفسها. لا يأتي مع أي ضمان.';

  @override
  String get thirdPartyLicenses => 'تراخيص الجهات الخارجية';

  @override
  String get contributors => 'المساهمون';

  @override
  String get contributorAuthor => 'المؤلف';

  @override
  String get contributorNotation => 'تدوين FEN للبيادق التي لم تتحرك وللترقيات';

  @override
  String get contributorFairyStockfish => 'Fairy-Stockfish، المدمج في الحَكَم';

  @override
  String get contributorConsultant => 'مستشار';

  @override
  String get reportProblem => 'الإبلاغ عن مشكلة';

  @override
  String reportProblemBody(String address) {
    return 'اكتب إلى $address: ماذا فعلت، وماذا حدث، وماذا كنت تتوقع. إذا حدث ذلك في مباراة، فأرسل أيضًا ملف PGN الخاص بها: «اكتب مع PGN» يضع مباريات آخر بطولة في الرسالة، أو أرفق الملف المحفوظ بزر «حفظ PGN».';
  }

  @override
  String get writeLetter => 'اكتب رسالة';

  @override
  String get writeLetterWithPgn => 'اكتب مع PGN';

  @override
  String get mailBodyTemplate => 'ما فعلته:\n\nما حدث:\n\nما كنت أتوقعه:\n';

  @override
  String get mailPgnInClipboard =>
      'نص PGN أطول من أن يوضع في الرسالة: إنه في الحافظة، فالصقه تحت «PGN:».';

  @override
  String mailNoClient(String address) {
    return 'لم يُفتح أي تطبيق بريد: العنوان $address في الحافظة.';
  }

  @override
  String get endCheckmate => 'مات';

  @override
  String endResignAdjudicated(String engine) {
    return 'التحكيم: أبلغ $engine عن وضع خاسر';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return 'لعب $engine نقلة غير قانونية: $move';
  }

  @override
  String endTime(String engine) {
    return 'نفد وقت $engine';
  }

  @override
  String endFailure(String engine) {
    return 'توقف $engine عن العمل';
  }

  @override
  String endResigned(String engine) {
    return 'استسلم $engine';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return 'ادّعى $engine نتيجة لا تمنحها القواعد: $claim';
  }

  @override
  String get endVariantRule => 'قاعدة خاصة باللعبة';

  @override
  String get causeFirstMove =>
      'أخفق في نقلته الأولى: على الأرجح لا يعرف هذه اللعبة أو وضع البداية هذا.';

  @override
  String get causeIllegal =>
      'السبب عادةً إعداد لا يناسب هذه اللعبة، أو خطأ في المحرك.';

  @override
  String get causeTime => 'إذا كان التأخر بضع مللي ثوانٍ فقط، فزد هامش الوقت.';

  @override
  String get causeFailure => 'تحقق من أمر المحرك وملفاته.';

  @override
  String get causeFalseClaim =>
      'يحسب المحرك قواعد هذه اللعبة بطريقة تختلف عن Akhara.';

  @override
  String warnNoVariant(String engine, String game) {
    return 'لا يذكر $engine لعبة $game بين الألعاب التي يلعبها.';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine مضبوط على $value وليس على $game: تحقق من الشكل في إعداداته.';
  }

  @override
  String warnNoChess960(String engine) {
    return 'لا يعرف $engine تبييت Chess960 (ليس لديه الخيار UCI_Chess960).';
  }

  @override
  String warnFailures(String ending) {
    return 'إخفاق ثانٍ على التوالي: $ending.';
  }

  @override
  String get warnHeld => 'أتُستأنف البطولة أم توقَف؟';

  @override
  String get tryIt => 'جرّب الآن';

  @override
  String get mode => 'الوضع';

  @override
  String get modeQuick => 'مباراة سريعة';

  @override
  String get modeExact => 'مقارنة دقيقة';

  @override
  String get modeNewVersion => 'إصدار جديد';

  @override
  String get modeQuickHint =>
      'أربع مباريات لكل زوج من المحركات، واحدة تلو الأخرى: لترى من يلعب أفضل.';

  @override
  String get modeExactHint => '200 مباراة لكل زوج: فرق القوة بدقة نحو ±40 Elo.';

  @override
  String get modeNewVersionHint =>
      'محركان، والإصدار الجديد أولًا: تتوقف المواجهة تلقائيًا حين يتضح الجواب.';

  @override
  String get modeOwnHint =>
      'إعداداتك الخاصة. يستبدل الوضع الجولات والتحكيم وSPRT.';

  @override
  String get advanced => 'متقدم';

  @override
  String get advancedHint => 'التحكيم، SPRT، هامش الوقت، ملف PGN';

  @override
  String get openingsBuiltIn => 'افتتاحيات مدمجة';

  @override
  String get openingsPieces17 => 'تشكيلات القطع الـ17';

  @override
  String get openingsHint =>
      'تُلعب كل افتتاحية مرتين مع تبديل الألوان. ومن دون افتتاحيات كثيرًا ما تكرر المحركات المباراة نفسها.';

  @override
  String get openingsNone =>
      'لا توجد افتتاحيات مدمجة لهذه اللعبة. ومن دون ملف كثيرًا ما تكرر المحركات المباراة نفسها.';

  @override
  String get problemEngineTimeControl =>
      'التحكم الزمني الخاص بأحد المحركات خاطئ: اكتب الثواني + الزيادة، بنقطة عشرية، مثل 10+0.1.';

  @override
  String get problemTimeControl =>
      'التحكم الزمني: اكتب الثواني + الزيادة، بنقطة عشرية، مثل 10+0.1.';

  @override
  String get problemSeed => 'البذرة: عدد صحيح حتى 19 رقمًا، أو فارغة.';

  @override
  String get problemOpeningsFile =>
      'الافتتاحيات: اختر ملفًا موجودًا أو افتتاحيات أخرى.';

  @override
  String get problemSprtBounds =>
      'SPRT: يجب أن يكون elo0 أقل من elo1، وأن يقع alpha و beta بين 0 و 0.5.';

  @override
  String estimate(String games, String time) {
    return 'المباريات: $games · نحو $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return 'المباريات: حتى $games · نحو $time على الأكثر';
  }

  @override
  String durationSeconds(String n) {
    return '$n ث';
  }

  @override
  String durationMinutes(String n) {
    return '$n د';
  }

  @override
  String durationHours(String n) {
    return '$n س';
  }

  @override
  String durationDays(String n) {
    return '$n يوم';
  }

  @override
  String get history => 'السجل';

  @override
  String get historyEmpty =>
      'لا بطولات بعد. تُحفظ كل بطولة هنا منذ انتهاء أول مباراة فيها.';

  @override
  String get historyError => 'تعذّر حفظ البطولة';

  @override
  String get removeTournamentTitle => 'حذف البطولة؟';

  @override
  String removeTournamentMessage(String date) {
    return 'ستُحذف بطولة $date ومبارياتها.';
  }

  @override
  String get statusInterrupted => 'انقطعت';

  @override
  String get guideLiveResultsFour =>
      'يحفظ «السجل» في القائمة الرئيسية كل بطولة مع ترتيبها وإعداداتها ومبارياتها، حتى بعد إغلاق التطبيق.';

  @override
  String get limitClock => 'ساعة';

  @override
  String get limitNodes => 'عُقد لكل نقلة';

  @override
  String get limitNodesHint =>
      'بلا ساعة: يبحث كل محرك هذا العدد من الوضعيات في كل نقلة، فلا تتوقف النتائج على انشغال الحاسوب. لمحركات UCI فقط.';

  @override
  String nodesValue(String nodes) {
    return '$nodes عقدة لكل نقلة';
  }

  @override
  String estimateGames(String games) {
    return 'المباريات: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return 'المباريات: حتى $games';
  }

  @override
  String get problemNodesNeedUci =>
      'العُقد لكل نقلة تحتاج إلى محركات UCI: لا يوجد هذا الحد في xboard. اختر الساعة.';

  @override
  String warnPgnUnwritten(String file) {
    return 'تتعذر الكتابة في $file: هل القرص ممتلئ؟ المباريات محفوظة وستُكتب حالما يصبح ذلك ممكنًا.';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file غير مكتمل: تعذرت كتابة المباريات الأخيرة. احفظ PGN بالزر أدناه أو من السجل.';
  }
}
