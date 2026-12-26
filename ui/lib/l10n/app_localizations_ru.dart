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
  String get piecesSection => 'Фигуры';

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
      'Секунды + добавка; пусто = как в турнире · nodes=100000';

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
  String get gameVariant => 'Игра';

  @override
  String get akharaGame => 'Akhara: 17 фигур';

  @override
  String get variantHint =>
      'Другую игру судят правила Fairy-Stockfish; UCI-движки получают UCI_Variant (и VariantPath), xboard-движки — «variant NAME»';

  @override
  String get variantFile => 'Файл вариантов';

  @override
  String get variantFileHint =>
      'Файл variants.ini; его игры добавляются в список';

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
  String get sprtGain => 'Прирост';

  @override
  String get sprtNoRegression => 'Без регрессии';

  @override
  String get sprtGainHint =>
      'Сильнее ли первый движок второго? Для изменения, которое должно добавить силы.';

  @override
  String get sprtNoRegressionHint =>
      'Не слабее ли первый движок второго? Для исправления или упрощения кода.';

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
  String get problemMixedProtocols =>
      'Все движки должны говорить на одном протоколе: задайте всем UCI или всем xboard.';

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

  @override
  String get skipOnboarding => 'Пропустить';

  @override
  String get onboardingTabOverview => 'Обзор';

  @override
  String get onboardingTabPieces => 'Фигуры';

  @override
  String get onboardingSectionsLabel => 'Разделы';

  @override
  String get onboardingOverviewHighlightsTitle => 'Чего ожидать';

  @override
  String get onboardingPieceKnightLeaps => 'Прыжки коня';

  @override
  String get rulesAtAGlance => 'Правила вкратце';

  @override
  String get learnAkhara => 'Знакомство с Akhara';

  @override
  String get guideFeaturePieces => '17 фигур';

  @override
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => 'Таблица вживую';

  @override
  String get guideOverviewTitle =>
      'Арена, где шахматные движки играют друг с другом.';

  @override
  String get guideOverviewBody =>
      'Akhara проводит матчи и турниры между движками UCI или xboard на базе из 17 фигур или в любом варианте Fairy-Stockfish; сама она не играет. Арбитр проверяет каждый ход — в него встроен Fairy-Stockfish, который судит каждый вариант по его собственным правилам, — а вы смотрите партии вживую и сохраняете их в PGN.';

  @override
  String get guideHighlightOne =>
      'Добавьте движок один раз в разделе «Движки», UCI или xboard: Akhara прочитает его параметры и запомнит ваши настройки.';

  @override
  String get guideHighlightTwo =>
      'Настройте круговой турнир или гаунтлет в разделе «Турнир» и нажмите «Начать».';

  @override
  String get guideHighlightThree =>
      'Следите за каждой партией в разделе «Партии вживую»: доска, часы, таблица с Elo и PGN для сохранения.';

  @override
  String get guidePiecesTitle => 'Семнадцать фигур из трёх простых частей.';

  @override
  String get guidePiecesBody =>
      'По вертикали и горизонтали фигура не ходит, ходит на одно поле (W) или на любое расстояние (R); по диагонали — так же: нет, на одно поле (F) или на любое расстояние (B); и прыгает как конь (N) или нет. 3 × 3 × 2 − 1 = 17: король, ферзь, ладья, слон и конь и ещё двенадцать.';

  @override
  String get guidePieceOrthStep =>
      'На одно поле по вертикали и горизонтали (W)';

  @override
  String get guidePieceOrthSlide =>
      'На любое расстояние по вертикали и горизонтали (R)';

  @override
  String get guidePieceDiagStep => 'На одно поле по диагонали (F)';

  @override
  String get guidePieceDiagSlide => 'На любое расстояние по диагонали (B)';

  @override
  String get guidePieceKnight => 'Прыгает как конь (N)';

  @override
  String get guidePieceRoyal => 'Королевская: её нельзя оставлять под шахом';

  @override
  String guidePieceLetter(String letter) {
    return 'Буква в FEN: $letter';
  }

  @override
  String get guideStepsAndSlides => 'Шаги и ходы на расстояние';

  @override
  String get guideRuleOne =>
      'В остальном — шахматные правила: шах, мат, пат и повторение работают как обычно.';

  @override
  String get guideRuleTwo =>
      'Сторона, начинающая не с классической армией, играет по вариантным правилам: без рокировки, пешки превращаются также в A, C и M, а каждая пешка может один раз пойти на два поля с любой горизонтали.';

  @override
  String get guideRuleThree =>
      'Пешки никогда не превращаются в девять новых фигур; когда они на доске, правила пятидесяти ходов и недостаточного материала отключены.';

  @override
  String get guideEnginesTitle =>
      'Добавьте движок один раз — и он есть в каждом турнире.';

  @override
  String get guideEnginesBody =>
      'Движок — это программа, работающая по протоколу UCI или xboard. Akhara запускает её отдельным процессом, читает предлагаемые параметры, отправляет изменённые вами и заменяет её при сбое.';

  @override
  String get guideEnginesStepsTitle => 'Как добавить движок';

  @override
  String get guideEnginesStepOne =>
      'Нажмите «Добавить движок» и выберите файл программы движка: Akhara сама определит его протокол (UCI или xboard), имя и параметры. Если движку нужны аргументы, допишите их в команду.';

  @override
  String get guideEnginesStepTwo =>
      'Параметры (UCI option, xboard feature option) появятся ниже, а изменённые вами отмечаются *. «Прочитать параметры ещё раз» запрашивает движок заново.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish узнаёт о 17 фигурах из файла варианта: укажите в VariantPath akhara17.ini, а в UCI_Variant — akhara17sides, и прочитайте параметры ещё раз. Через xboard: VariantPath так же, а «Вариант» — akhara17sides.';

  @override
  String get guideEnginesStepFour =>
      'Движок может иметь свой контроль времени, запускаться заново на каждую партию или играть с выключенным NNUE под отдельным именем.';

  @override
  String get guideTournamentTitle => 'Турнир в два шага.';

  @override
  String get guideTournamentBody =>
      'Сначала формат и играющие движки, потом параметры партий. Кнопка «Начать» становится золотой, как только всё готово.';

  @override
  String get guideTournamentEnginesTitle => 'Формат и движки';

  @override
  String get guideTournamentEnginesOne =>
      'Круговой: каждый движок играет с каждым. Гаунтлет: первый движок играет с каждым из остальных.';

  @override
  String get guideTournamentEnginesTwo =>
      'Нажмите на движок, чтобы добавить или убрать его. Шестерёнка открывает его настройки рядом со списком; кнопка копии добавляет второй экземпляр с другими настройками, например без NNUE.';

  @override
  String get guideTournamentGamesGame =>
      'Игра: база из 17 фигур или любой вариант Fairy-Stockfish, встроенный или из variants.ini. Её судят правила Fairy-Stockfish, а движкам игру сообщают: UCI_Variant и VariantPath или variant в xboard.';

  @override
  String get guideTournamentGamesOne =>
      'Количество кругов и сколько партий идёт одновременно.';

  @override
  String get guideTournamentGamesTwo =>
      'Контроль времени в секундах + добавка, например 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Дебюты: встроенные, расстановки 17 фигур или файл FEN или EPD, по порядку или перемешанные по сиду.';

  @override
  String get guideTournamentGamesFour =>
      'Присуждение завершает ясные партии раньше: ничья или сдача, когда оценки совпадают в течение нескольких ходов.';

  @override
  String get guideTournamentGamesFive =>
      'SPRT для двух движков останавливает матч, как только тест примет решение.';

  @override
  String get guideLiveTitle => 'Смотрите каждую партию, пока она идёт.';

  @override
  String get guideLiveBody =>
      '«Партии вживую» показывают текущий турнир: доску выбранной партии, оба часов, ходы и таблицу по мере изменений.';

  @override
  String get guideLiveResultsTitle => 'Таблица и результаты';

  @override
  String get guideLiveResultsOne =>
      'Таблица показывает очки, победы-ничьи-поражения и Elo с погрешностью; для SPRT полоса показывает, как далеко продвинулся тест.';

  @override
  String get guideLiveResultsTwo =>
      'Завершённые партии собираются в таблице; нажмите на партию, чтобы просмотреть её на доске.';

  @override
  String get guideLiveResultsThree =>
      '«Пауза» приостанавливает турнир, «Остановить» завершает его; «Сохранить PGN» сохраняет завершённые партии.';

  @override
  String get guideLiveKeysTitle => 'Клавиатура';

  @override
  String get guideLiveKeysOne =>
      '← и → листают ходы; Home и End переходят в начало и к последнему ходу.';

  @override
  String get guideLiveKeysTwo =>
      'Пробел останавливает доску на текущем ходе или снова следует за партией.';

  @override
  String get engineProtocol => 'Протокол';

  @override
  String get engineVariant => 'Вариант';

  @override
  String get engineVariantHint =>
      'xboard: отправляется как «variant NAME» перед каждой партией';

  @override
  String get onboardingTabProtocols => 'Протоколы';

  @override
  String get guideProtocolsTitle => 'Команды между Akhara и движком.';

  @override
  String get guideProtocolsBody =>
      'Каждый движок говорит на UCI или xboard (CECP) — как задано в поле «Протокол»; ходы в обе стороны пишутся координатами (e2e4, e7e8q, e1g1). Все команды обоих протоколов: закрашенная точка — Akhara её использует, пустая — нет.';

  @override
  String get guideTermsTab => 'Термины';

  @override
  String get guideTermsTitle => 'Слова из матчей движков простым языком.';

  @override
  String get guideTermsBody =>
      'Что означают настройки, таблица и полоса теста и по каким шахматным правилам заканчивается партия.';

  @override
  String get termSprt =>
      'Последовательный тест отношения вероятностей: матч двух движков, который останавливается, как только результат ясен, а не после заданного числа партий.';

  @override
  String get termHypotheses =>
      'Два ответа, между которыми выбирает тест. H0: первый движок сильнее второго лишь на elo0; H1: на elo1.';

  @override
  String get termBounds =>
      'Границы в Elo для первого движка. [0, 5] спрашивает, стала ли новая версия сильнее; [-5, 0] — не слабее ли она. Чем ближе границы, тем больше партий нужно.';

  @override
  String get termErrors =>
      'Допустимые вероятности ошибочного вывода: alpha — принять H1, когда верна H0; beta — принять H0, когда верна H1. 0.05 — это 5%.';

  @override
  String get termLlr =>
      'Логарифм отношения правдоподобий: насколько партии говорят в пользу H1 против H0. На верхней границе принимается H1, на нижней — H0; при alpha и beta 0.05 это ±2.94. Его показывает полоса в «Партиях вживую».';

  @override
  String get termRounds =>
      'Для SPRT это наибольшая длина матча. Если круги кончились раньше, чем достигнута граница, вывода нет.';

  @override
  String get termElo =>
      'Разница в силе, вычисленная по результату: 0 — равные 50%, +100 — около 64%, +200 — около 76%. В таблице — относительно соперников движка в этом турнире.';

  @override
  String get termMargin =>
      'Погрешность Elo с доверием 95%. Пока она больше самого Elo, результат ещё не показывает, кто сильнее.';

  @override
  String get termWdl =>
      'Победы, ничьи и поражения. Победа — 1 очко, ничья — ½.';

  @override
  String get termLos =>
      'Вероятность превосходства: шанс, что движок сильнее соперников, по его победам и поражениям. Её выводит командная строка akhara.';

  @override
  String get termTimeControl =>
      'Время, которое есть у каждого движка. 10+0.1 — это 10 секунд на партию и ещё 0.1 за каждый ход.';

  @override
  String get termTimeMargin =>
      'Насколько движок может превысить своё время, прежде чем проиграет по времени.';

  @override
  String get termOpenings =>
      'Позиции, с которых начинаются партии, чтобы они были разными. Каждую играют дважды со сменой цветов, поэтому ни один движок не получает от неё выгоды.';

  @override
  String get termAdjudication =>
      'Досрочное завершение партии по оценкам самих движков: ничья, когда оба видят равенство, поражение тому, кто считает свою позицию проигранной.';

  @override
  String get termCp =>
      'Сантипешка, сотая часть пешки: оценка 150 — это перевес в полторы пешки.';

  @override
  String get termNnue =>
      'Небольшая нейросеть, которой движок оценивает позиции на процессоре. Без неё движок пользуется оценкой, написанной вручную, если она у него есть.';

  @override
  String get termDepthName => 'Глубина';

  @override
  String get termDepth =>
      'На сколько полуходов вперёд просчитал движок. Полуход — это ход одной стороны.';

  @override
  String get termFen =>
      'Позиция одной строкой текста: фигуры, чей ход, права на рокировку. EPD — то же с примечаниями, для списков дебютов.';

  @override
  String get termPgn =>
      'Текстовый формат партий: игроки, результат и ходы. Его читает любая шахматная программа.';

  @override
  String get termsChessTitle => 'Шахматные правила';

  @override
  String get termStalemateName => 'Пат';

  @override
  String get termStalemate =>
      'У стороны, чей ход, нет ни одного разрешённого хода, но ей не объявлен шах: ничья.';

  @override
  String get termRepetitionName => 'Троекратное повторение';

  @override
  String get termRepetition => 'Та же позиция возникает в третий раз: ничья.';

  @override
  String get termFiftyName => 'Правило пятидесяти ходов';

  @override
  String get termFifty =>
      'Пятьдесят ходов каждой стороны без взятия и без хода пешкой: ничья.';

  @override
  String get termMaterialName => 'Недостаточный материал';

  @override
  String get termMaterial =>
      'Ни у одной стороны не хватает фигур, чтобы поставить мат, например король против короля: ничья.';

  @override
  String get termPromotionName => 'Превращение';

  @override
  String get termPromotion =>
      'Пешка, дошедшая до последней горизонтали, становится другой фигурой.';

  @override
  String get termCastlingName => 'Рокировка';

  @override
  String get termCastling =>
      'Король и ладья ходят вместе, если оба ещё не ходили, между ними ничего нет и король не проходит через шах.';

  @override
  String get termEnPassantName => 'Взятие на проходе';

  @override
  String get termEnPassant =>
      'Пешку, только что пошедшую на два поля, можно взять так, будто она пошла на одно, но только следующим ходом.';

  @override
  String get protoUciToEngine => 'UCI: движку';

  @override
  String get protoUciFromEngine => 'UCI: от движка';

  @override
  String get protoXboardToEngine => 'xboard: движку';

  @override
  String get protoXboardFromEngine => 'xboard: от движка';

  @override
  String get protoXboardFeatures => 'xboard: features (возможности)';

  @override
  String get protoUci1 => 'перейти на UCI; движок отвечает id, option и uciok';

  @override
  String get protoUci2 => 'дополнительные сведения от движка';

  @override
  String get protoUci3 => 'дождаться готовности движка (readyok)';

  @override
  String get protoUci4 => 'задать опцию; Akhara отправляет изменённые вами';

  @override
  String get protoUci5 => 'регистрация защищённого движка';

  @override
  String get protoUci6 => 'следующая позиция — из новой партии';

  @override
  String get protoUci7 => 'позиция; Akhara отправляет fen и все ходы с начала';

  @override
  String get protoUci8 =>
      'поиск с обоими часами и добавлениями в миллисекундах';

  @override
  String get protoUci9 => 'ходов до следующего контроля';

  @override
  String get protoUci10 => 'поиск до глубины, числа узлов или мата';

  @override
  String get protoUci11 => 'искать ровно столько времени';

  @override
  String get protoUci12 => 'искать до stop';

  @override
  String get protoUci13 => 'искать только среди этих ходов';

  @override
  String get protoUci14 => 'думать на времени соперника';

  @override
  String get protoUci15 => 'остановить поиск сейчас';

  @override
  String get protoUci16 => 'соперник сыграл ожидаемый ход';

  @override
  String get protoUci17 =>
      'выйти; Akhara останавливает процесс через полсекунды';

  @override
  String get protoUci18 => 'название и автор движка';

  @override
  String get protoUci19 => 'конец рукопожатия';

  @override
  String get protoUci20 => 'ответ на isready';

  @override
  String get protoUci21 => 'опция: check, spin, combo, string или button';

  @override
  String get protoUci22 => 'ход; арбитр его проверяет';

  @override
  String get protoUci23 => 'ожидаемый ответ; игнорируется';

  @override
  String get protoUci24 =>
      'оценка; для присуждения учитывается последняя перед ходом';

  @override
  String get protoUci25 => 'помечает оценку как границу; пометка игнорируется';

  @override
  String get protoUci26 => 'глубина поиска';

  @override
  String get protoUci27 => 'время, узлы и скорость';

  @override
  String get protoUci28 => 'главный вариант (варианты)';

  @override
  String get protoUci29 => 'ход, анализируемый сейчас';

  @override
  String get protoUci30 =>
      'заполнение хеша, обращения к таблицам, загрузка CPU';

  @override
  String get protoUci31 => 'произвольный текст';

  @override
  String get protoUci32 => 'опровержения и анализируемые линии';

  @override
  String get protoUci33 => 'состояние защиты и регистрации';

  @override
  String get protoXb1 => 'перейти в режим xboard';

  @override
  String get protoXb2 =>
      'версия протокола; Akhara отправляет 2 и ждёт features 2 с; нет — версия 1';

  @override
  String get protoXb3 => 'ответ на feature; Akhara принимает каждую';

  @override
  String get protoXb4 => 'новая партия из начальной позиции';

  @override
  String get protoXb5 => 'играть этот вариант';

  @override
  String get protoXb6 =>
      'выполнять полученные ходы, не думать; Akhara держит здесь движок версии 2';

  @override
  String get protoXb7 => 'думать и ходить за сторону, чей ход';

  @override
  String get protoXb8 => 'играть за другую сторону и ждать';

  @override
  String get protoXb9 => 'протокол 1: задать, чей ход, и сторону движка';

  @override
  String get protoXb10 =>
      'контроль времени; Akhara отправляет level 0 MIN:SS INC';

  @override
  String get protoXb11 =>
      'фиксированные секунды на ход / фиксированная глубина';

  @override
  String get protoXb12 => 'считать время в узлах';

  @override
  String get protoXb13 => 'свои часы и часы соперника в сотых секунды';

  @override
  String get protoXb14 => 'ход соперника; в SAN после san=1';

  @override
  String get protoXb15 => 'ходить немедленно';

  @override
  String get protoXb16 => 'дождаться pong N';

  @override
  String get protoXb17 => 'соперник предлагает ничью';

  @override
  String get protoXb18 => 'партия окончена';

  @override
  String get protoXb19 =>
      'задать позицию; Akhara отправляет её, когда старт не ортодоксальный';

  @override
  String get protoXb20 => 'протокол 1: расставить позицию по фигуре';

  @override
  String get protoXb21 => 'подсказка / ходы из книги';

  @override
  String get protoXb22 => 'взять назад один / два хода';

  @override
  String get protoXb23 =>
      'размышление на времени соперника вкл. / выкл.; Akhara отправляет easy';

  @override
  String get protoXb24 =>
      'вывод размышлений вкл. / выкл.; Akhara отправляет post';

  @override
  String get protoXb25 => 'режим анализа и выход из него';

  @override
  String get protoXb26 => 'о сопернике и шахматном сервере';

  @override
  String get protoXb27 => 'приостановить и продолжить';

  @override
  String get protoXb28 => 'память, потоки, эндшпильные таблицы';

  @override
  String get protoXb29 =>
      'задать опцию; Akhara отправляет изменённые, флажок как 1 или 0';

  @override
  String get protoXb30 => 'дополнения для анализа и подсветки доски';

  @override
  String get protoXb31 => 'выйти';

  @override
  String get protoXb32 => 'возможности движка; см. ниже';

  @override
  String get protoXb33 => 'ход: координаты, O-O или SAN; Akhara его переводит';

  @override
  String get protoXb34 =>
      'вывод размышлений: оценка в сантипешках, 100000+N — мат в N';

  @override
  String get protoXb35 => 'ответ на ping';

  @override
  String get protoXb36 => 'движок сдаётся и проигрывает';

  @override
  String get protoXb37 =>
      'заявка о результате; вместо хода — поражение за ложную заявку';

  @override
  String get protoXb38 => 'предложение ничьей; игнорируется';

  @override
  String get protoXb39 => 'движок отвергает ход, принятый арбитром; поражение';

  @override
  String get protoXb40 => 'команда, которую движок не знает; игнорируется';

  @override
  String get protoXb41 => 'ответ на hint';

  @override
  String get protoXb42 => 'сообщения и вопросы пользователю';

  @override
  String get protoXb43 => 'сообщения на шахматном сервере';

  @override
  String get protoXb44 => 'подсветка доски и настройка варианта для GUI';

  @override
  String get protoXb45 => '1: движок отвечает на ping';

  @override
  String get protoXb46 => '1: setboard вместо edit';

  @override
  String get protoXb47 => '1: ходы приходят как usermove MOVE';

  @override
  String get protoXb48 => '1: ходы в SAN в обе стороны';

  @override
  String get protoXb49 => 'название движка';

  @override
  String get protoXb50 => 'одна опция, напр. Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: новый процесс на каждую партию';

  @override
  String get protoXb52 => '0: ждать дольше, 1: features завершены';

  @override
  String get protoXb53 => '0: без time и otim; Akhara всё равно их отправляет';

  @override
  String get protoXb54 => 'какие из этих команд знает движок';

  @override
  String get protoXb55 => 'хочет ли он white/black, ics и name';

  @override
  String get protoXb56 => 'сигналы, которых ждёт движок';

  @override
  String get protoXb57 => 'варианты, которые играет движок';

  @override
  String get protoXb58 => 'какие из этих настроек принимает движок';

  @override
  String get protoXb59 => 'знает ли движок эти дополнения';

  @override
  String get evalWhiteBetter => 'Лучше белым';

  @override
  String get evalBlackBetter => 'Лучше чёрным';

  @override
  String get evalLevel => 'Равно';

  @override
  String evalDepth(int depth) {
    return 'глубина $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds с';
  }

  @override
  String get about => 'О приложении';

  @override
  String get aboutLicenseTitle => 'Лицензия';

  @override
  String get aboutLicenseBody =>
      'Akhara — свободная программа под лицензией GNU General Public License, версия 3. Её можно использовать, изучать, распространять и изменять; копии и изменённые версии остаются под той же лицензией. Никаких гарантий не предоставляется.';

  @override
  String get thirdPartyLicenses => 'Лицензии сторонних компонентов';

  @override
  String get contributors => 'Участники';

  @override
  String get contributorAuthor => 'автор';

  @override
  String get contributorNotation =>
      'запись FEN для пешек, которые не ходили, и превращений';

  @override
  String get contributorFairyStockfish =>
      'Fairy-Stockfish, встроенный в арбитра';

  @override
  String get contributorConsultant => 'консультант';

  @override
  String get reportProblem => 'Сообщить о проблеме';

  @override
  String reportProblemBody(String address) {
    return 'Напишите на $address: что вы делали, что произошло и чего вы ожидали. Если это случилось в партии, пришлите и её PGN: «Написать с PGN» добавляет в письмо партии последнего турнира, или приложите файл, сохранённый кнопкой «Сохранить PGN».';
  }

  @override
  String get writeLetter => 'Написать письмо';

  @override
  String get writeLetterWithPgn => 'Написать с PGN';

  @override
  String get mailBodyTemplate =>
      'Что я делал(а):\n\nЧто произошло:\n\nЧего я ожидал(а):\n';

  @override
  String get mailPgnInClipboard =>
      'PGN слишком длинный для письма: он в буфере обмена, вставьте его под «PGN:».';

  @override
  String mailNoClient(String address) {
    return 'Почтовая программа не открылась: адрес $address в буфере обмена.';
  }

  @override
  String get endCheckmate => 'Мат';

  @override
  String endResignAdjudicated(String engine) {
    return 'Присуждение: $engine сообщил о проигранной позиции';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine сделал нелегальный ход: $move';
  }

  @override
  String endTime(String engine) {
    return 'У $engine кончилось время';
  }

  @override
  String endFailure(String engine) {
    return '$engine перестал работать';
  }

  @override
  String endResigned(String engine) {
    return '$engine сдался';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine заявил результат, которого правила не дают: $claim';
  }

  @override
  String get endVariantRule => 'Собственное правило игры';

  @override
  String get causeFirstMove =>
      'Сбой на первом же ходу: движок, вероятно, не знает этой игры или этой начальной позиции.';

  @override
  String get causeIllegal =>
      'Обычно это настройка, не подходящая к этой игре, или ошибка в движке.';

  @override
  String get causeTime =>
      'Если он опаздывает лишь на несколько миллисекунд, увеличьте запас времени.';

  @override
  String get causeFailure => 'Проверьте команду движка и его файлы.';

  @override
  String get causeFalseClaim =>
      'Движок считает правила этой игры иначе, чем Akhara.';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine не называет $game среди игр, в которые играет.';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine настроен на $value, а не на $game: проверьте вариант в его настройках.';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine не знает рокировки Chess960 (нет опции UCI_Chess960).';
  }

  @override
  String warnFailures(String ending) {
    return 'Второй сбой подряд: $ending.';
  }

  @override
  String get warnHeld => 'Продолжить турнир или остановить?';

  @override
  String get tryIt => 'Попробовать';

  @override
  String get mode => 'Режим';

  @override
  String get modeQuick => 'Быстрый матч';

  @override
  String get modeExact => 'Точное сравнение';

  @override
  String get modeNewVersion => 'Новая версия';

  @override
  String get modeQuickHint =>
      'По четыре партии на каждую пару движков, одна за другой: увидеть, кто играет лучше.';

  @override
  String get modeExactHint =>
      'По 200 партий на каждую пару: разница в силе с точностью около ±40 Elo.';

  @override
  String get modeNewVersionHint =>
      'Два движка, новая версия первая: матч остановится сам, как только ответ станет ясен.';

  @override
  String get modeOwnHint =>
      'Собственные настройки. Режим заменит круги, присуждение и SPRT.';

  @override
  String get advanced => 'Дополнительно';

  @override
  String get advancedHint => 'Присуждение, SPRT, запас времени, файл PGN';

  @override
  String get openingsBuiltIn => 'Встроенные дебюты';

  @override
  String get openingsPieces17 => 'Расстановки 17 фигур';

  @override
  String get openingsHint =>
      'Каждый дебют играют дважды со сменой цветов. Без дебютов движки часто повторяют одну и ту же партию.';

  @override
  String get openingsNone =>
      'Для этой игры нет встроенных дебютов. Без файла движки часто повторяют одну и ту же партию.';

  @override
  String get problemEngineTimeControl =>
      'Собственный контроль времени движка неверен: пишите секунды + добавка, с точкой, напр. 10+0.1.';

  @override
  String get problemTimeControl =>
      'Контроль времени: пишите секунды + добавка, с точкой, напр. 10+0.1.';

  @override
  String get problemSeed => 'Сид: целое число, до 19 цифр, или пусто.';

  @override
  String get problemOpeningsFile =>
      'Дебюты: выберите существующий файл или другие дебюты.';

  @override
  String get problemSprtBounds =>
      'SPRT: elo0 должно быть меньше elo1, alpha и beta — между 0 и 0.5.';

  @override
  String estimate(String games, String time) {
    return 'Партий: $games · около $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return 'Партий: до $games · самое большее около $time';
  }

  @override
  String durationSeconds(String n) {
    return '$n с';
  }

  @override
  String durationMinutes(String n) {
    return '$n мин';
  }

  @override
  String durationHours(String n) {
    return '$n ч';
  }

  @override
  String durationDays(String n) {
    return '$n дн';
  }

  @override
  String get history => 'История';

  @override
  String get historyEmpty =>
      'Турниров ещё нет. Каждый турнир сохраняется здесь с первой завершённой партии.';

  @override
  String get historyError => 'Не удалось сохранить турнир';

  @override
  String get removeTournamentTitle => 'Удалить турнир?';

  @override
  String removeTournamentMessage(String date) {
    return 'Турнир от $date и его партии будут удалены.';
  }

  @override
  String get statusInterrupted => 'Прерван';

  @override
  String get guideLiveResultsFour =>
      '«История» в главном меню хранит каждый турнир с таблицей, настройками и партиями, даже когда приложение закрыто.';

  @override
  String get limitClock => 'Часы';

  @override
  String get limitNodes => 'Узлы на ход';

  @override
  String get limitNodesHint =>
      'Без часов: на каждый ход движок перебирает столько позиций, поэтому результаты не зависят от загрузки компьютера. Только движки UCI.';

  @override
  String nodesValue(String nodes) {
    return '$nodes узлов на ход';
  }

  @override
  String estimateGames(String games) {
    return 'Партий: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return 'Партий: до $games';
  }

  @override
  String get problemNodesNeedUci =>
      'Узлы на ход требуют движков UCI: в xboard такого ограничения нет. Выберите часы.';

  @override
  String warnPgnUnwritten(String file) {
    return 'Не удаётся записать $file: возможно, диск полон? Партии сохранены и будут записаны, как только это получится.';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file неполон: последние партии не удалось записать. Сохраните PGN кнопкой ниже или из «Истории».';
  }
}
