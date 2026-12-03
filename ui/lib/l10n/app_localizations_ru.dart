// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get boardSection => 'Доска';

  @override
  String get cancel => 'Отмена';

  @override
  String get classic => 'Классика';

  @override
  String get contrast => 'Контраст';

  @override
  String get cream => 'Кремовая';

  @override
  String get docs => 'Справка';

  @override
  String get emerald => 'Изумруд';

  @override
  String get language => 'Язык';

  @override
  String get languageSystemDefault => 'Язык системы';

  @override
  String get lavender => 'Лаванда';

  @override
  String get mahogany => 'Красное дерево';

  @override
  String get mainMenuGames => 'Партии';

  @override
  String get midnight => 'Полночь';

  @override
  String get mint => 'Мята';

  @override
  String get mist => 'Туман';

  @override
  String get moveHistoryTitle => 'История ходов';

  @override
  String get moveListEmpty => 'Здесь появятся ходы';

  @override
  String get ocean => 'Океан';

  @override
  String get options => 'Параметры';

  @override
  String get paper => 'Бумага';

  @override
  String get quickSelect => 'Быстрый выбор';

  @override
  String get reset => 'Сбросить';

  @override
  String get resetAllSettings => 'Сбросить все настройки';

  @override
  String get resetSettingsMessage =>
      'Вы уверены, что хотите сбросить все настройки к значениям по умолчанию?';

  @override
  String get resetSettingsTitle => 'Сбросить настройки?';

  @override
  String get rosewood => 'Палисандр';

  @override
  String get settings => 'Настройки';

  @override
  String get sky => 'Небо';

  @override
  String get slate => 'Сланец';

  @override
  String get uiSection => 'Интерфейс';

  @override
  String get walnut => 'Орех';

  @override
  String get wood => 'Дуб';

  @override
  String get engines => 'Движки';

  @override
  String get engine => 'Движок';

  @override
  String get tournament => 'Турнир';

  @override
  String get liveGames => 'Партии вживую';

  @override
  String get addEngine => 'Добавить движок';

  @override
  String get noEnginesYet =>
      'Движков пока нет: добавьте через «Добавить движок».';

  @override
  String get selectEngineHint => 'Выберите движок слева, чтобы изменить его.';

  @override
  String get noCommand => 'нет команды';

  @override
  String get engineName => 'Имя';

  @override
  String get engineCommand => 'Команда (программа и аргументы)';

  @override
  String get engineDirectory => 'Рабочая папка';

  @override
  String get engineOwnTimeControl => 'Свой контроль времени';

  @override
  String get engineOwnTimeControlHint =>
      'Секунды + добавка; пусто = как в турнире';

  @override
  String get engineRestart => 'Новый процесс на каждую партию';

  @override
  String get engineRestartSubtitle =>
      'Запускать движок заново для каждой партии';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'Включено';

  @override
  String nnueOffSubtitle(String name) {
    return 'Выключено: играет как «$name»';
  }

  @override
  String get readOptions => 'Прочитать параметры движка';

  @override
  String get readOptionsAgain => 'Прочитать параметры ещё раз';

  @override
  String get readingOptions => 'Читаю параметры…';

  @override
  String get uciOptions => 'Параметры UCI';

  @override
  String get uciOptionsHint =>
      'Изменённые параметры (*) отправляются движку. После смены VariantPath прочитайте параметры ещё раз.';

  @override
  String get remove => 'Удалить';

  @override
  String get removeEngineTitle => 'Удалить движок?';

  @override
  String removeEngineMessage(String name) {
    return '$name будет удалён из списка и из турнира.';
  }

  @override
  String get choose => 'Выбрать…';

  @override
  String get akharaBinary => 'Программа akhara';

  @override
  String get akharaBinaryAutomatic => 'Пусто = найти автоматически';

  @override
  String akharaUsing(String path) {
    return 'Используется $path';
  }

  @override
  String get akharaNotFound => 'Не найдено: выберите программу akhara';

  @override
  String get playingEngines => 'Движки в порядке игры';

  @override
  String get playingEnginesHint =>
      'Нажмите на движок, чтобы добавить или убрать его. Шестерёнка открывает его настройки, кнопка копии добавляет второй экземпляр с другими настройками.';

  @override
  String get noEnginesForTournament =>
      'Движков пока нет: добавьте их в разделе «Движки».';

  @override
  String ownTimeControlValue(String tc) {
    return 'Свой контроль времени $tc';
  }

  @override
  String get format => 'Формат';

  @override
  String get roundRobin => 'Круговой';

  @override
  String get gauntlet => 'Гаунтлет';

  @override
  String get roundRobinHint => 'Каждый движок играет с каждым.';

  @override
  String get gauntletHint =>
      'Первый движок играет с каждым из остальных; остальные между собой не играют.';

  @override
  String get next => 'Далее';

  @override
  String get gameSettings => 'Параметры игры';

  @override
  String get games => 'Партии';

  @override
  String get engineSettingsHint =>
      'Нажмите шестерёнку на движке, чтобы настроить его здесь: силу игры, NNUE, другие опции.';

  @override
  String get rounds => 'Круги';

  @override
  String get gamesAtOnce => 'Партий одновременно';

  @override
  String get event => 'Событие';

  @override
  String get time => 'Время';

  @override
  String get timeControl => 'Контроль времени';

  @override
  String get timeControlHint => 'Секунды + добавка, напр. 10+0.1';

  @override
  String get timeMargin => 'Запас (мс)';

  @override
  String get openings => 'Дебюты';

  @override
  String get openingsFile => 'Файл FEN / EPD';

  @override
  String get openingsFileHint => 'Пусто = обычная начальная позиция';

  @override
  String get randomOrder => 'Случайный порядок';

  @override
  String get randomOrderSubtitle => 'Перемешать дебюты один раз по сиду';

  @override
  String get seed => 'Сид';

  @override
  String get seedHint => 'Пусто = случайный';

  @override
  String get adjudication => 'Присуждение';

  @override
  String get adjudicationHint => '0 = выключено. Оценки в сотых пешки.';

  @override
  String get drawFromMove => 'Ничья с хода';

  @override
  String get drawMoves => 'Ничья: ходов';

  @override
  String get drawScore => 'Ничья: |оценка|';

  @override
  String get resignMoves => 'Сдача: ходов';

  @override
  String get resignScore => 'Сдача: оценка';

  @override
  String get maxMoves => 'Максимум ходов';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'Два движка; круги — верхняя граница';

  @override
  String get pgnFile => 'Дописывать партии в';

  @override
  String get pgnFileHint =>
      'Пусто = никуда; «Партии вживую» тоже могут их сохранить';

  @override
  String get tournamentRunning => 'Турнир идёт.';

  @override
  String get problemNoAkhara =>
      'Программа akhara не найдена: укажите путь в Настройках.';

  @override
  String get problemTooFewEngines => 'Выберите хотя бы два движка.';

  @override
  String get problemSameName => 'У двух выбранных движков одинаковое имя.';

  @override
  String get problemSprtNeedsTwo => 'SPRT нужны ровно два движка.';

  @override
  String get noTournamentYet =>
      'Турнира пока нет: настройте его в разделе «Турнир».';

  @override
  String get statusRunning => 'Идёт';

  @override
  String get statusStarting => 'Запуск';

  @override
  String get statusFinished => 'Завершён';

  @override
  String get statusStopped => 'Остановлен';

  @override
  String get statusPaused => 'На паузе';

  @override
  String get statusFailed => 'Ошибка';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total партий';
  }

  @override
  String seedValue(int seed) {
    return 'Сид $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'Партия $number · круг $round';
  }

  @override
  String get startPosition => 'Начальная позиция';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'Ход $number: $san ($ms мс)';
  }

  @override
  String get standings => 'Таблица';

  @override
  String get pointsShort => 'Очк';

  @override
  String get winDrawLossShort => 'В-Н-П';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis принята';
  }

  @override
  String get finishedGames => 'Сыгранные партии';

  @override
  String get stop => 'Остановить';

  @override
  String get pauseTournament => 'Пауза';

  @override
  String get resumeTournament => 'Продолжить';

  @override
  String get savePgn => 'Сохранить PGN';

  @override
  String get startTournament => 'Начать';
}
