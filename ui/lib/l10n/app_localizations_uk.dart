// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get boardSection => 'Дошка';

  @override
  String get piecesSection => 'Фігури';

  @override
  String get cancel => 'Скасувати';

  @override
  String get classic => 'Класика';

  @override
  String get contrast => 'Контраст';

  @override
  String get cream => 'Кремова';

  @override
  String get docs => 'Довідка';

  @override
  String get emerald => 'Смарагд';

  @override
  String get language => 'Мова';

  @override
  String get languageSystemDefault => 'Мова системи';

  @override
  String get lavender => 'Лаванда';

  @override
  String get mahogany => 'Червоне дерево';

  @override
  String get mainMenuGames => 'Партії';

  @override
  String get midnight => 'Опівніч';

  @override
  String get mint => 'М’ята';

  @override
  String get mist => 'Туман';

  @override
  String get moveHistoryTitle => 'Історія ходів';

  @override
  String get moveListEmpty => 'Тут з\'являться ходи';

  @override
  String get ocean => 'Океан';

  @override
  String get options => 'Опції';

  @override
  String get paper => 'Папір';

  @override
  String get quickSelect => 'Швидкий вибір';

  @override
  String get reset => 'Скинути';

  @override
  String get resetAllSettings => 'Скинути всі налаштування';

  @override
  String get resetSettingsMessage =>
      'Ви впевнені, що хочете скинути всі налаштування до стандартних?';

  @override
  String get resetSettingsTitle => 'Скинути налаштування?';

  @override
  String get rosewood => 'Палісандр';

  @override
  String get settings => 'Налаштування';

  @override
  String get sky => 'Небо';

  @override
  String get slate => 'Сланець';

  @override
  String get uiSection => 'Інтерфейс';

  @override
  String get walnut => 'Горіх';

  @override
  String get wood => 'Дуб';

  @override
  String get engines => 'Рушії';

  @override
  String get engine => 'Рушій';

  @override
  String get tournament => 'Турнір';

  @override
  String get liveGames => 'Партії наживо';

  @override
  String get addEngine => 'Додати рушій';

  @override
  String get noEnginesYet => 'Рушіїв ще немає: додайте через «Додати рушій».';

  @override
  String get selectEngineHint => 'Виберіть рушій ліворуч, щоб його змінити.';

  @override
  String get noCommand => 'без команди';

  @override
  String get engineName => 'Назва';

  @override
  String get engineCommand => 'Команда (програма й аргументи)';

  @override
  String get engineDirectory => 'Робоча тека';

  @override
  String get engineOwnTimeControl => 'Власний контроль часу';

  @override
  String get engineOwnTimeControlHint =>
      'Секунди + додаток; порожньо = як у турнірі · nodes=100000';

  @override
  String get engineRestart => 'Новий процес на кожну партію';

  @override
  String get engineRestartSubtitle =>
      'Запускати рушій наново для кожної партії';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'Увімкнено';

  @override
  String nnueOffSubtitle(String name) {
    return 'Вимкнено: грає як «$name»';
  }

  @override
  String get readOptions => 'Прочитати параметри рушія';

  @override
  String get readOptionsAgain => 'Прочитати параметри ще раз';

  @override
  String get readingOptions => 'Читаю параметри…';

  @override
  String get uciOptions => 'Параметри UCI';

  @override
  String get uciOptionsHint =>
      'Змінені параметри (*) надсилаються рушію. Після зміни VariantPath прочитайте параметри ще раз.';

  @override
  String get remove => 'Видалити';

  @override
  String get removeEngineTitle => 'Видалити рушій?';

  @override
  String removeEngineMessage(String name) {
    return '$name буде видалено зі списку й з турніру.';
  }

  @override
  String get choose => 'Вибрати…';

  @override
  String get akharaBinary => 'Програма akhara';

  @override
  String get akharaBinaryAutomatic => 'Порожньо = знайти автоматично';

  @override
  String akharaUsing(String path) {
    return 'Використовується $path';
  }

  @override
  String get akharaNotFound => 'Не знайдено: виберіть програму akhara';

  @override
  String get playingEngines => 'Рушії в порядку гри';

  @override
  String get playingEnginesHint =>
      'Натисніть рушій, щоб додати чи прибрати його. Шестерня відкриває його налаштування, кнопка копії додає другий примірник з іншими налаштуваннями.';

  @override
  String get noEnginesForTournament =>
      'Рушіїв ще немає: додайте їх у розділі «Рушії».';

  @override
  String ownTimeControlValue(String tc) {
    return 'Власний контроль часу $tc';
  }

  @override
  String get format => 'Формат';

  @override
  String get roundRobin => 'Коловий';

  @override
  String get gauntlet => 'Гаунтлет';

  @override
  String get roundRobinHint => 'Кожен рушій грає з кожним.';

  @override
  String get gauntletHint =>
      'Перший рушій грає з кожним з інших; інші між собою не грають.';

  @override
  String get next => 'Далі';

  @override
  String get gameSettings => 'Параметри гри';

  @override
  String get games => 'Партії';

  @override
  String get engineSettingsHint =>
      'Натисніть шестерню на рушії, щоб налаштувати його тут: силу гри, NNUE, інші опції.';

  @override
  String get rounds => 'Кола';

  @override
  String get gamesAtOnce => 'Партій одночасно';

  @override
  String get event => 'Подія';

  @override
  String get time => 'Час';

  @override
  String get timeControl => 'Контроль часу';

  @override
  String get timeControlHint => 'Секунди + додаток, напр. 10+0.1';

  @override
  String get timeMargin => 'Запас (мс)';

  @override
  String get openings => 'Дебюти';

  @override
  String get openingsFile => 'Файл FEN / EPD';

  @override
  String get openingsFileHint => 'Порожньо = звичайна початкова позиція';

  @override
  String get gameVariant => 'Гра';

  @override
  String get akharaGame => 'Akhara: 17 фігур';

  @override
  String get variantHint =>
      'Іншу гру судять правила Fairy-Stockfish; UCI-рушії отримують UCI_Variant (і VariantPath), xboard-рушії — «variant NAME»';

  @override
  String get variantFile => 'Файл варіантів';

  @override
  String get variantFileHint =>
      'Файл variants.ini; його ігри додаються до списку';

  @override
  String get randomOrder => 'Випадковий порядок';

  @override
  String get randomOrderSubtitle => 'Перемішати дебюти один раз за сідом';

  @override
  String get seed => 'Сід';

  @override
  String get seedHint => 'Порожньо = випадковий';

  @override
  String get adjudication => 'Присудження';

  @override
  String get adjudicationHint => '0 = вимкнено. Оцінки в сотих пішака.';

  @override
  String get drawFromMove => 'Нічия з ходу';

  @override
  String get drawMoves => 'Нічия: ходів';

  @override
  String get drawScore => 'Нічия: |оцінка|';

  @override
  String get resignMoves => 'Здача: ходів';

  @override
  String get resignScore => 'Здача: оцінка';

  @override
  String get maxMoves => 'Найбільше ходів';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'Два рушії; кола — верхня межа';

  @override
  String get sprtGain => 'Приріст';

  @override
  String get sprtNoRegression => 'Без регресії';

  @override
  String get sprtGainHint =>
      'Чи перший рушій сильніший за другий? Для зміни, що має додати сили.';

  @override
  String get sprtNoRegressionHint =>
      'Чи перший рушій не слабший за другий? Для виправлення або спрощення коду.';

  @override
  String get pgnFile => 'Дописувати партії до';

  @override
  String get pgnFileHint =>
      'Порожньо = нікуди; «Партії наживо» теж можуть їх зберегти';

  @override
  String get tournamentRunning => 'Турнір триває.';

  @override
  String get problemNoAkhara =>
      'Програму akhara не знайдено: вкажіть шлях у Налаштуваннях.';

  @override
  String get problemTooFewEngines => 'Виберіть щонайменше два рушії.';

  @override
  String get problemSameName => 'Два вибрані рушії мають однакову назву.';

  @override
  String get problemSprtNeedsTwo => 'SPRT потребує рівно двох рушіїв.';

  @override
  String get problemMixedProtocols =>
      'Усі рушії мають говорити одним протоколом: задайте всім UCI або всім xboard.';

  @override
  String get noTournamentYet =>
      'Турніру ще немає: налаштуйте його в розділі «Турнір».';

  @override
  String get statusRunning => 'Триває';

  @override
  String get statusStarting => 'Запуск';

  @override
  String get statusFinished => 'Завершено';

  @override
  String get statusStopped => 'Зупинено';

  @override
  String get statusPaused => 'На паузі';

  @override
  String get statusFailed => 'Помилка';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total партій';
  }

  @override
  String seedValue(int seed) {
    return 'Сід $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'Партія $number · коло $round';
  }

  @override
  String get startPosition => 'Початкова позиція';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'Хід $number: $san ($ms мс)';
  }

  @override
  String get standings => 'Таблиця';

  @override
  String get pointsShort => 'Оч';

  @override
  String get winDrawLossShort => 'В-Н-П';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis прийнято';
  }

  @override
  String get finishedGames => 'Зіграні партії';

  @override
  String get stop => 'Зупинити';

  @override
  String get pauseTournament => 'Пауза';

  @override
  String get resumeTournament => 'Продовжити';

  @override
  String get savePgn => 'Зберегти PGN';

  @override
  String get startTournament => 'Почати';

  @override
  String get skipOnboarding => 'Пропустити';

  @override
  String get onboardingTabOverview => 'Огляд';

  @override
  String get onboardingTabPieces => 'Фігури';

  @override
  String get onboardingSectionsLabel => 'Розділи';

  @override
  String get onboardingOverviewHighlightsTitle => 'Чого очікувати';

  @override
  String get onboardingPieceKnightLeaps => 'Стрибки коня';

  @override
  String get rulesAtAGlance => 'Правила коротко';

  @override
  String get learnAkhara => 'Знайомство з Akhara';

  @override
  String get guideFeaturePieces => '17 фігур';

  @override
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => 'Таблиця наживо';

  @override
  String get guideOverviewTitle => 'Арена, де шахові рушії грають між собою.';

  @override
  String get guideOverviewBody =>
      'Akhara проводить матчі й турніри між рушіями UCI чи xboard на базі з 17 фігур або в будь-якому варіанті Fairy-Stockfish; сама вона не грає. Арбітр перевіряє кожен хід — у нього вбудовано Fairy-Stockfish, що судить кожен варіант за його власними правилами, — а ви дивитеся партії наживо й зберігаєте їх у PGN.';

  @override
  String get guideHighlightOne =>
      'Додайте рушій один раз у розділі «Рушії», UCI чи xboard: Akhara прочитає його опції й запам’ятає ваші налаштування.';

  @override
  String get guideHighlightTwo =>
      'Налаштуйте коловий турнір або гаунтлет у розділі «Турнір» і натисніть «Почати».';

  @override
  String get guideHighlightThree =>
      'Стежте за кожною партією в розділі «Партії наживо»: дошка, годинники, таблиця з Elo і PGN для збереження.';

  @override
  String get guidePiecesTitle => 'Сімнадцять фігур із трьох простих частин.';

  @override
  String get guidePiecesBody =>
      'По вертикалі й горизонталі фігура не ходить, ходить на одне поле (W) або на будь-яку відстань (R); по діагоналі — так само: ні, на одне поле (F) або на будь-яку відстань (B); і стрибає як кінь (N) чи ні. 3 × 3 × 2 − 1 = 17: король, ферзь, тура, слон і кінь, і ще дванадцять.';

  @override
  String get guidePieceOrthStep =>
      'На одне поле по вертикалі й горизонталі (W)';

  @override
  String get guidePieceOrthSlide =>
      'На будь-яку відстань по вертикалі й горизонталі (R)';

  @override
  String get guidePieceDiagStep => 'На одне поле по діагоналі (F)';

  @override
  String get guidePieceDiagSlide => 'На будь-яку відстань по діагоналі (B)';

  @override
  String get guidePieceKnight => 'Стрибає як кінь (N)';

  @override
  String get guidePieceRoyal => 'Королівська: її не можна лишати під шахом';

  @override
  String guidePieceLetter(String letter) {
    return 'Літера у FEN: $letter';
  }

  @override
  String get guideStepsAndSlides => 'Кроки й ходи на відстань';

  @override
  String get guideRuleOne =>
      'В іншому — шахові правила: шах, мат, пат і повторення працюють як завжди.';

  @override
  String get guideRuleTwo =>
      'Сторона, що починає не з класичною армією, грає за варіантними правилами: без рокіровки, пішаки перетворюються також на A, C і M, а кожен пішак може раз піти на два поля з будь-якої горизонталі.';

  @override
  String get guideRuleThree =>
      'Пішаки ніколи не перетворюються на дев’ять нових фігур; коли вони на дошці, правила п’ятдесяти ходів і недостатнього матеріалу вимкнені.';

  @override
  String get guideEnginesTitle =>
      'Додайте рушій один раз — і він є в кожному турнірі.';

  @override
  String get guideEnginesBody =>
      'Рушій — це програма, що працює за протоколом UCI або xboard. Akhara запускає її окремим процесом, читає опції, які вона пропонує, надсилає змінені вами й замінює її, якщо вона збоїть.';

  @override
  String get guideEnginesStepsTitle => 'Як додати рушій';

  @override
  String get guideEnginesStepOne =>
      'Натисніть «Додати рушій» і виберіть файл програми рушія: Akhara сама визначить його протокол (UCI або xboard), назву й опції. Якщо рушію потрібні аргументи, допишіть їх у команду.';

  @override
  String get guideEnginesStepTwo =>
      'Опції (UCI option, xboard feature option) з’являться нижче, а змінені вами позначаються *. «Прочитати параметри ще раз» запитує рушій наново.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish дізнається про 17 фігур із файлу варіанту: вкажіть у VariantPath akhara17.ini, а в UCI_Variant — akhara17sides, і прочитайте опції ще раз. Через xboard: VariantPath так само, а «Варіант» — akhara17sides.';

  @override
  String get guideEnginesStepFour =>
      'Рушій може мати власний контроль часу, запускатися заново на кожну партію або грати з вимкненим NNUE під окремою назвою.';

  @override
  String get guideTournamentTitle => 'Турнір у два кроки.';

  @override
  String get guideTournamentBody =>
      'Спершу формат і рушії, що грають, потім параметри партій. Кнопка «Почати» стає золотою, щойно все готово.';

  @override
  String get guideTournamentEnginesTitle => 'Формат і рушії';

  @override
  String get guideTournamentEnginesOne =>
      'Коловий: кожен рушій грає з кожним. Гаунтлет: перший рушій грає з кожним з інших.';

  @override
  String get guideTournamentEnginesTwo =>
      'Натисніть рушій, щоб додати чи прибрати його. Шестерня відкриває його налаштування поруч зі списком; кнопка копії додає другий примірник з іншими налаштуваннями, наприклад без NNUE.';

  @override
  String get guideTournamentGamesGame =>
      'Гра: база з 17 фігур або будь-який варіант Fairy-Stockfish, вбудований чи з variants.ini. Її судять правила Fairy-Stockfish, а рушіям гру повідомляють: UCI_Variant і VariantPath або variant у xboard.';

  @override
  String get guideTournamentGamesOne =>
      'Кількість кіл і скільки партій іде одночасно.';

  @override
  String get guideTournamentGamesTwo =>
      'Контроль часу в секундах + добавка, наприклад 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Дебюти: вбудовані, розстановки 17 фігур або файл FEN чи EPD, по порядку або перемішані за сідом.';

  @override
  String get guideTournamentGamesFour =>
      'Присудження завершує ясні партії раніше: нічия або здача, коли оцінки збігаються протягом кількох ходів.';

  @override
  String get guideTournamentGamesFive =>
      'SPRT для двох рушіїв зупиняє матч, щойно тест ухвалить рішення.';

  @override
  String get guideLiveTitle => 'Дивіться кожну партію, поки вона триває.';

  @override
  String get guideLiveBody =>
      '«Партії наживо» показують поточний турнір: дошку вибраної партії, обидва годинники, ходи й таблицю, як вона змінюється.';

  @override
  String get guideLiveResultsTitle => 'Таблиця й результати';

  @override
  String get guideLiveResultsOne =>
      'Таблиця показує очки, виграші-нічиї-поразки та Elo з похибкою; для SPRT смуга показує, наскільки просунувся тест.';

  @override
  String get guideLiveResultsTwo =>
      'Завершені партії збираються в таблиці; натисніть партію, щоб переглянути її на дошці.';

  @override
  String get guideLiveResultsThree =>
      '«Пауза» призупиняє турнір, «Зупинити» завершує його; «Зберегти PGN» зберігає завершені партії.';

  @override
  String get guideLiveKeysTitle => 'Клавіатура';

  @override
  String get guideLiveKeysOne =>
      '← і → гортають ходи; Home і End переходять на початок і до останнього ходу.';

  @override
  String get guideLiveKeysTwo =>
      'Пробіл зупиняє дошку на поточному ході або знову стежить за партією.';

  @override
  String get engineProtocol => 'Протокол';

  @override
  String get engineVariant => 'Варіант';

  @override
  String get engineVariantHint =>
      'xboard: надсилається як «variant NAME» перед кожною партією';

  @override
  String get onboardingTabProtocols => 'Протоколи';

  @override
  String get guideProtocolsTitle => 'Команди між Akhara і рушієм.';

  @override
  String get guideProtocolsBody =>
      'Кожен рушій говорить UCI або xboard (CECP) — як задано в полі «Протокол»; ходи в обидва боки пишуться координатами (e2e4, e7e8q, e1g1). Усі команди обох протоколів: заповнена крапка — Akhara її використовує, порожня — ні.';

  @override
  String get guideTermsTab => 'Терміни';

  @override
  String get guideTermsTitle => 'Слова з матчів рушіїв простою мовою.';

  @override
  String get guideTermsBody =>
      'Що означають налаштування, таблиця і смуга тесту та за якими шаховими правилами закінчується партія.';

  @override
  String get termSprt =>
      'Послідовний тест відношення ймовірностей: матч двох рушіїв, який зупиняється, щойно результат стає ясним, а не після заданої кількості партій.';

  @override
  String get termHypotheses =>
      'Дві відповіді, між якими вибирає тест. H0: перший рушій сильніший за другий лише на elo0; H1: на elo1.';

  @override
  String get termBounds =>
      'Межі в Elo для першого рушія. [0, 5] питає, чи нова версія сильніша; [-5, 0] — чи вона не слабша. Що ближчі межі, то більше партій потрібно.';

  @override
  String get termErrors =>
      'Допустимі ймовірності хибного висновку: alpha — прийняти H1, коли правильна H0; beta — прийняти H0, коли правильна H1. 0.05 — це 5%.';

  @override
  String get termLlr =>
      'Логарифм відношення правдоподібностей: наскільки партії свідчать на користь H1 проти H0. На верхній межі приймається H1, на нижній — H0; за alpha і beta 0.05 це ±2.94. Його показує смуга в «Партіях наживо».';

  @override
  String get termRounds =>
      'Для SPRT це найбільша тривалість матчу. Якщо кола скінчилися раніше, ніж досягнуто межі, висновку немає.';

  @override
  String get termElo =>
      'Різниця в силі, обчислена з результату: 0 — рівні 50%, +100 — близько 64%, +200 — близько 76%. У таблиці — відносно суперників рушія в цьому турнірі.';

  @override
  String get termMargin =>
      'Похибка Elo з довірою 95%. Поки вона більша за саме Elo, результат ще не показує, хто сильніший.';

  @override
  String get termWdl =>
      'Виграші, нічиї та поразки. Виграш — 1 очко, нічия — ½.';

  @override
  String get termLos =>
      'Імовірність переваги: шанс, що рушій сильніший за суперників, за його виграшами й поразками. Її виводить командний рядок akhara.';

  @override
  String get termTimeControl =>
      'Час, який має кожен рушій. 10+0.1 — це 10 секунд на партію і ще 0.1 за кожен хід.';

  @override
  String get termTimeMargin =>
      'На скільки рушій може перевищити свій час, перш ніж програє за часом.';

  @override
  String get termOpenings =>
      'Позиції, з яких починаються партії, щоб вони були різними. Кожну грають двічі зі зміною кольорів, тож жоден рушій не має з неї вигоди.';

  @override
  String get termAdjudication =>
      'Дострокове завершення партії за оцінками самих рушіїв: нічия, коли обидва бачать рівність, поразка тому, хто вважає свою позицію програною.';

  @override
  String get termCp =>
      'Сантипішак, сота частина пішака: оцінка 150 — це перевага в півтора пішака.';

  @override
  String get termNnue =>
      'Невелика нейромережа, якою рушій оцінює позиції на процесорі. Без неї рушій користується оцінкою, написаною вручну, якщо має її.';

  @override
  String get termDepthName => 'Глибина';

  @override
  String get termDepth =>
      'На скільки півходів уперед порахував рушій. Півхід — це хід однієї сторони.';

  @override
  String get termFen =>
      'Позиція одним рядком тексту: фігури, чий хід, права на рокіровку. EPD — те саме з примітками, для списків дебютів.';

  @override
  String get termPgn =>
      'Текстовий формат партій: гравці, результат і ходи. Його читає будь-яка шахова програма.';

  @override
  String get termsChessTitle => 'Шахові правила';

  @override
  String get termStalemateName => 'Пат';

  @override
  String get termStalemate =>
      'Сторона, чий хід, не має жодного дозволеного ходу, але їй не оголошено шах: нічия.';

  @override
  String get termRepetitionName => 'Триразове повторення';

  @override
  String get termRepetition => 'Та сама позиція виникає втретє: нічия.';

  @override
  String get termFiftyName => 'Правило п’ятдесяти ходів';

  @override
  String get termFifty =>
      'П’ятдесят ходів кожної сторони без взяття і без ходу пішаком: нічия.';

  @override
  String get termMaterialName => 'Недостатній матеріал';

  @override
  String get termMaterial =>
      'Жодній стороні не вистачає фігур, щоб поставити мат, наприклад король проти короля: нічия.';

  @override
  String get termPromotionName => 'Перетворення';

  @override
  String get termPromotion =>
      'Пішак, що дійшов до останньої горизонталі, стає іншою фігурою.';

  @override
  String get termCastlingName => 'Рокіровка';

  @override
  String get termCastling =>
      'Король і тура ходять разом, якщо обоє ще не ходили, між ними нічого немає і король не проходить через шах.';

  @override
  String get termEnPassantName => 'Взяття на проході';

  @override
  String get termEnPassant =>
      'Пішака, що тільки-но пішов на два поля, можна взяти так, ніби він пішов на одне, але лише наступним ходом.';

  @override
  String get protoUciToEngine => 'UCI: до рушія';

  @override
  String get protoUciFromEngine => 'UCI: від рушія';

  @override
  String get protoXboardToEngine => 'xboard: до рушія';

  @override
  String get protoXboardFromEngine => 'xboard: від рушія';

  @override
  String get protoXboardFeatures => 'xboard: features (можливості)';

  @override
  String get protoUci1 => 'перейти на UCI; рушій відповідає id, option і uciok';

  @override
  String get protoUci2 => 'додаткові відомості від рушія';

  @override
  String get protoUci3 => 'дочекатися готовності рушія (readyok)';

  @override
  String get protoUci4 => 'задати опцію; Akhara надсилає змінені вами';

  @override
  String get protoUci5 => 'реєстрація захищеного рушія';

  @override
  String get protoUci6 => 'наступна позиція — з нової партії';

  @override
  String get protoUci7 => 'позиція; Akhara надсилає fen і всі ходи від початку';

  @override
  String get protoUci8 =>
      'пошук з обома годинниками й приростами в мілісекундах';

  @override
  String get protoUci9 => 'ходів до наступного контролю';

  @override
  String get protoUci10 => 'пошук до глибини, кількості вузлів або мату';

  @override
  String get protoUci11 => 'шукати рівно стільки часу';

  @override
  String get protoUci12 => 'шукати до stop';

  @override
  String get protoUci13 => 'шукати лише серед цих ходів';

  @override
  String get protoUci14 => 'думати на часі суперника';

  @override
  String get protoUci15 => 'зупинити пошук зараз';

  @override
  String get protoUci16 => 'суперник зіграв очікуваний хід';

  @override
  String get protoUci17 => 'вийти; Akhara зупиняє процес через пів секунди';

  @override
  String get protoUci18 => 'назва й автор рушія';

  @override
  String get protoUci19 => 'кінець рукостискання';

  @override
  String get protoUci20 => 'відповідь на isready';

  @override
  String get protoUci21 => 'опція: check, spin, combo, string або button';

  @override
  String get protoUci22 => 'хід; рефері його перевіряє';

  @override
  String get protoUci23 => 'очікувана відповідь; ігнорується';

  @override
  String get protoUci24 =>
      'оцінка; для присудження враховується остання перед ходом';

  @override
  String get protoUci25 => 'позначає оцінку як межу; позначка ігнорується';

  @override
  String get protoUci26 => 'глибина пошуку';

  @override
  String get protoUci27 => 'час, вузли та швидкість';

  @override
  String get protoUci28 => 'головний варіант (варіанти)';

  @override
  String get protoUci29 => 'хід, що аналізується зараз';

  @override
  String get protoUci30 =>
      'заповнення хешу, звернення до таблиць, навантаження CPU';

  @override
  String get protoUci31 => 'довільний текст';

  @override
  String get protoUci32 => 'спростування й лінії, що аналізуються';

  @override
  String get protoUci33 => 'стан захисту й реєстрації';

  @override
  String get protoXb1 => 'перейти в режим xboard';

  @override
  String get protoXb2 =>
      'версія протоколу; Akhara надсилає 2 і чекає features 2 с; немає — версія 1';

  @override
  String get protoXb3 => 'відповідь на feature; Akhara приймає кожну';

  @override
  String get protoXb4 => 'нова партія з початкової позиції';

  @override
  String get protoXb5 => 'грати цей варіант';

  @override
  String get protoXb6 =>
      'виконувати отримані ходи, не думати; Akhara тримає тут рушій версії 2';

  @override
  String get protoXb7 => 'думати й ходити за сторону, що ходить';

  @override
  String get protoXb8 => 'грати за іншу сторону й чекати';

  @override
  String get protoXb9 => 'протокол 1: задати, хто ходить, і сторону рушія';

  @override
  String get protoXb10 => 'контроль часу; Akhara надсилає level 0 MIN:SS INC';

  @override
  String get protoXb11 => 'фіксовані секунди на хід / фіксована глибина';

  @override
  String get protoXb12 => 'рахувати час у вузлах';

  @override
  String get protoXb13 =>
      'власний годинник і годинник суперника в сотих секунди';

  @override
  String get protoXb14 => 'хід суперника; у SAN після san=1';

  @override
  String get protoXb15 => 'ходити негайно';

  @override
  String get protoXb16 => 'дочекатися pong N';

  @override
  String get protoXb17 => 'суперник пропонує нічию';

  @override
  String get protoXb18 => 'партію завершено';

  @override
  String get protoXb19 =>
      'задати позицію; Akhara надсилає її, коли старт не ортодоксальний';

  @override
  String get protoXb20 => 'протокол 1: розставити позицію по фігурі';

  @override
  String get protoXb21 => 'підказка / ходи з книги';

  @override
  String get protoXb22 => 'забрати один / два ходи';

  @override
  String get protoXb23 =>
      'роздуми на часі суперника увімк. / вимк.; Akhara надсилає easy';

  @override
  String get protoXb24 =>
      'вивід міркувань увімк. / вимк.; Akhara надсилає post';

  @override
  String get protoXb25 => 'режим аналізу та вихід з нього';

  @override
  String get protoXb26 => 'про суперника й шаховий сервер';

  @override
  String get protoXb27 => 'призупинити й продовжити';

  @override
  String get protoXb28 => 'пам\'ять, потоки, ендшпільні таблиці';

  @override
  String get protoXb29 =>
      'задати опцію; Akhara надсилає змінені, прапорець як 1 або 0';

  @override
  String get protoXb30 => 'додатки для аналізу й підсвічування дошки';

  @override
  String get protoXb31 => 'вийти';

  @override
  String get protoXb32 => 'можливості рушія; див. нижче';

  @override
  String get protoXb33 =>
      'хід: координати, O-O або SAN; Akhara його перекладає';

  @override
  String get protoXb34 =>
      'вивід міркувань: оцінка в сантипішаках, 100000+N — мат за N';

  @override
  String get protoXb35 => 'відповідь на ping';

  @override
  String get protoXb36 => 'рушій здається й програє';

  @override
  String get protoXb37 =>
      'заява про результат; замість ходу — поразка за хибну заяву';

  @override
  String get protoXb38 => 'пропозиція нічиєї; ігнорується';

  @override
  String get protoXb39 => 'рушій відкидає хід, який прийняв рефері; поразка';

  @override
  String get protoXb40 => 'команда, якої рушій не знає; ігнорується';

  @override
  String get protoXb41 => 'відповідь на hint';

  @override
  String get protoXb42 => 'повідомлення й запитання користувачеві';

  @override
  String get protoXb43 => 'повідомлення на шаховому сервері';

  @override
  String get protoXb44 => 'підсвічування дошки й налаштування варіанта для GUI';

  @override
  String get protoXb45 => '1: рушій відповідає на ping';

  @override
  String get protoXb46 => '1: setboard замість edit';

  @override
  String get protoXb47 => '1: ходи надходять як usermove MOVE';

  @override
  String get protoXb48 => '1: ходи в SAN в обидва боки';

  @override
  String get protoXb49 => 'назва рушія';

  @override
  String get protoXb50 => 'одна опція, напр. Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: новий процес на кожну партію';

  @override
  String get protoXb52 => '0: чекати довше, 1: features завершено';

  @override
  String get protoXb53 => '0: без time і otim; Akhara однаково їх надсилає';

  @override
  String get protoXb54 => 'які з цих команд знає рушій';

  @override
  String get protoXb55 => 'чи хоче він white/black, ics і name';

  @override
  String get protoXb56 => 'сигнали, яких очікує рушій';

  @override
  String get protoXb57 => 'варіанти, які грає рушій';

  @override
  String get protoXb58 => 'які з цих налаштувань приймає рушій';

  @override
  String get protoXb59 => 'чи знає рушій ці додатки';

  @override
  String get evalWhiteBetter => 'Краще білим';

  @override
  String get evalBlackBetter => 'Краще чорним';

  @override
  String get evalLevel => 'Рівно';

  @override
  String evalDepth(int depth) {
    return 'глибина $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds с';
  }

  @override
  String get about => 'Про застосунок';

  @override
  String get aboutLicenseTitle => 'Ліцензія';

  @override
  String get aboutLicenseBody =>
      'Akhara — вільне програмне забезпечення за ліцензією GNU General Public License, версія 3. Її можна використовувати, вивчати, поширювати й змінювати; копії та змінені версії лишаються під тією самою ліцензією. Жодних гарантій не надається.';

  @override
  String get thirdPartyLicenses => 'Ліцензії сторонніх компонентів';

  @override
  String get contributors => 'Учасники';

  @override
  String get contributorAuthor => 'автор';

  @override
  String get contributorNotation =>
      'запис FEN для пішаків, що не ходили, і перетворень';

  @override
  String get contributorFairyStockfish =>
      'Fairy-Stockfish, вбудований в арбітра';

  @override
  String get contributorConsultant => 'консультант';

  @override
  String get reportProblem => 'Повідомити про проблему';

  @override
  String reportProblemBody(String address) {
    return 'Напишіть на $address: що ви робили, що сталося і що ви очікували. Якщо це сталося в партії, надішліть і її PGN: «Написати з PGN» додає до листа партії останнього турніру, або вкладіть файл, збережений кнопкою «Зберегти PGN».';
  }

  @override
  String get writeLetter => 'Написати листа';

  @override
  String get writeLetterWithPgn => 'Написати з PGN';

  @override
  String get mailBodyTemplate =>
      'Що я робив(-ла):\n\nЩо сталося:\n\nЩо я очікував(-ла):\n';

  @override
  String get mailPgnInClipboard =>
      'PGN задовгий для листа: він у буфері обміну, вставте його під «PGN:».';

  @override
  String mailNoClient(String address) {
    return 'Поштова програма не відкрилася: адреса $address у буфері обміну.';
  }

  @override
  String get endCheckmate => 'Мат';

  @override
  String endResignAdjudicated(String engine) {
    return 'Присудження: $engine повідомив про програну позицію';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine зробив нелегальний хід: $move';
  }

  @override
  String endTime(String engine) {
    return 'У $engine скінчився час';
  }

  @override
  String endFailure(String engine) {
    return '$engine перестав працювати';
  }

  @override
  String endResigned(String engine) {
    return '$engine здався';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine заявив результат, якого правила не дають: $claim';
  }

  @override
  String get endVariantRule => 'Власне правило гри';

  @override
  String get causeFirstMove =>
      'Збій на першому ж ході: рушій, імовірно, не знає цієї гри або цієї початкової позиції.';

  @override
  String get causeIllegal =>
      'Зазвичай це налаштування, що не пасує до цієї гри, або помилка в рушії.';

  @override
  String get causeTime =>
      'Якщо він запізнюється лише на кілька мілісекунд, збільште запас часу.';

  @override
  String get causeFailure => 'Перевірте команду рушія та його файли.';

  @override
  String get causeFalseClaim =>
      'Рушій рахує правила цієї гри інакше, ніж Akhara.';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine не називає $game серед ігор, у які грає.';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine налаштовано на $value, а не на $game: перевірте варіант у його налаштуваннях.';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine не знає рокіровки Chess960 (не має опції UCI_Chess960).';
  }

  @override
  String warnFailures(String ending) {
    return 'Другий збій поспіль: $ending.';
  }

  @override
  String get warnHeld => 'Продовжити турнір чи зупинити?';

  @override
  String get tryIt => 'Спробувати';

  @override
  String get mode => 'Режим';

  @override
  String get modeQuick => 'Швидкий матч';

  @override
  String get modeExact => 'Точне порівняння';

  @override
  String get modeNewVersion => 'Нова версія';

  @override
  String get modeQuickHint =>
      'По чотири партії на кожну пару рушіїв, одна за одною: побачити, хто грає краще.';

  @override
  String get modeExactHint =>
      'По 200 партій на кожну пару: різниця в силі з точністю близько ±40 Elo.';

  @override
  String get modeNewVersionHint =>
      'Два рушії, нова версія перша: матч зупиниться сам, щойно відповідь стане ясною.';

  @override
  String get modeOwnHint =>
      'Власні налаштування. Режим замінить кола, присудження й SPRT.';

  @override
  String get advanced => 'Додатково';

  @override
  String get advancedHint => 'Присудження, SPRT, запас часу, файл PGN';

  @override
  String get openingsBuiltIn => 'Вбудовані дебюти';

  @override
  String get openingsPieces17 => 'Розстановки 17 фігур';

  @override
  String get openingsHint =>
      'Кожен дебют грають двічі зі зміною кольорів. Без дебютів рушії часто повторюють ту саму партію.';

  @override
  String get openingsNone =>
      'Для цієї гри немає вбудованих дебютів. Без файлу рушії часто повторюють ту саму партію.';

  @override
  String get problemEngineTimeControl =>
      'Власний контроль часу рушія хибний: пишіть секунди + додаток, з крапкою, напр. 10+0.1.';

  @override
  String get problemTimeControl =>
      'Контроль часу: пишіть секунди + додаток, з крапкою, напр. 10+0.1.';

  @override
  String get problemSeed => 'Сід: ціле число, до 19 цифр, або порожньо.';

  @override
  String get problemOpeningsFile =>
      'Дебюти: виберіть наявний файл або інші дебюти.';

  @override
  String get problemSprtBounds =>
      'SPRT: elo0 має бути меншим за elo1, alpha і beta — між 0 і 0.5.';

  @override
  String estimate(String games, String time) {
    return 'Партій: $games · близько $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return 'Партій: до $games · щонайбільше близько $time';
  }

  @override
  String durationSeconds(String n) {
    return '$n с';
  }

  @override
  String durationMinutes(String n) {
    return '$n хв';
  }

  @override
  String durationHours(String n) {
    return '$n год';
  }

  @override
  String durationDays(String n) {
    return '$n дн';
  }

  @override
  String get history => 'Історія';

  @override
  String get historyEmpty =>
      'Турнірів ще немає. Кожен турнір зберігається тут від першої завершеної партії.';

  @override
  String get historyError => 'Не вдалося зберегти турнір';

  @override
  String get removeTournamentTitle => 'Видалити турнір?';

  @override
  String removeTournamentMessage(String date) {
    return 'Турнір від $date і його партії буде видалено.';
  }

  @override
  String get statusInterrupted => 'Перервано';

  @override
  String get guideLiveResultsFour =>
      '«Історія» в головному меню зберігає кожен турнір із таблицею, налаштуваннями й партіями, навіть коли застосунок закрито.';

  @override
  String get limitClock => 'Годинник';

  @override
  String get limitNodes => 'Вузли на хід';

  @override
  String get limitNodesHint =>
      'Без годинника: на кожен хід рушій перебирає стільки позицій, тож результати не залежать від навантаження комп’ютера. Лише рушії UCI.';

  @override
  String nodesValue(String nodes) {
    return '$nodes вузлів на хід';
  }

  @override
  String estimateGames(String games) {
    return 'Партій: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return 'Партій: до $games';
  }

  @override
  String get problemNodesNeedUci =>
      'Вузли на хід потребують рушіїв UCI: xboard такого обмеження не має. Виберіть годинник.';

  @override
  String warnPgnUnwritten(String file) {
    return 'Не вдається записати $file: можливо, диск повний? Партії збережено, їх буде записано, щойно це вдасться.';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file неповний: останні партії не вдалося записати. Збережіть PGN кнопкою нижче або з «Історії».';
  }
}
