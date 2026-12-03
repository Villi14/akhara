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
}
