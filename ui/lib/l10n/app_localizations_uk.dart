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
      'Секунди + додаток; порожньо = як у турнірі';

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
  String get guideFeatureEngines => 'UCI-рушії';

  @override
  String get guideFeatureLive => 'Таблиця наживо';

  @override
  String get guideOverviewTitle => 'Арена, де шахові рушії грають між собою.';

  @override
  String get guideOverviewBody =>
      'Akhara проводить матчі й турніри між UCI-рушіями на базі з 17 фігур; сама вона не грає. Арбітр перевіряє кожен хід, а ви дивитеся партії наживо й зберігаєте їх у PGN.';

  @override
  String get guideHighlightOne =>
      'Додайте рушій один раз у розділі «Рушії»: Akhara прочитає його UCI-опції й запам’ятає ваші налаштування.';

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
      'Рушій — це програма, що працює за протоколом UCI. Akhara запускає її окремим процесом, читає опції, які вона пропонує, надсилає змінені вами й замінює її, якщо вона збоїть.';

  @override
  String get guideEnginesStepsTitle => 'Як додати рушій';

  @override
  String get guideEnginesStepOne =>
      'Натисніть «Додати рушій» і заповніть назву та команду: виконуваний файл і його аргументи, а також робочу папку, якщо вона потрібна.';

  @override
  String get guideEnginesStepTwo =>
      'Натисніть «Прочитати опції рушія»: його UCI-опції з’являться нижче, а змінені вами позначаються *.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish дізнається про 17 фігур із файлу варіанту: вкажіть у VariantPath akhara17.ini, а в UCI_Variant — akhara17, і прочитайте опції ще раз.';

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
  String get guideTournamentGamesOne =>
      'Кількість кіл і скільки партій іде одночасно.';

  @override
  String get guideTournamentGamesTwo =>
      'Контроль часу в секундах + добавка, наприклад 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Дебюти з файлу FEN чи EPD, по порядку або перемішані за зерном; порожньо — класична початкова позиція.';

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
}
