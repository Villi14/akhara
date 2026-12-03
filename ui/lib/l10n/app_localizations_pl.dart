// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get boardSection => 'Szachownica';

  @override
  String get cancel => 'Anuluj';

  @override
  String get classic => 'Klasyczny';

  @override
  String get contrast => 'Kontrast';

  @override
  String get cream => 'Krem';

  @override
  String get docs => 'Pomoc';

  @override
  String get emerald => 'Szmaragd';

  @override
  String get language => 'Język';

  @override
  String get languageSystemDefault => 'Język systemu';

  @override
  String get lavender => 'Lawenda';

  @override
  String get mahogany => 'Mahoń';

  @override
  String get mainMenuGames => 'Partie';

  @override
  String get midnight => 'Północ';

  @override
  String get mint => 'Mięta';

  @override
  String get mist => 'Mgła';

  @override
  String get moveHistoryTitle => 'Historia ruchów';

  @override
  String get moveListEmpty => 'Tutaj pojawią się ruchy';

  @override
  String get ocean => 'Ocean';

  @override
  String get options => 'Opcje';

  @override
  String get paper => 'Papier';

  @override
  String get quickSelect => 'Szybki wybór';

  @override
  String get reset => 'Przywróć';

  @override
  String get resetAllSettings => 'Przywróć wszystkie ustawienia';

  @override
  String get resetSettingsMessage =>
      'Czy na pewno chcesz przywrócić wszystkie ustawienia domyślne?';

  @override
  String get resetSettingsTitle => 'Przywrócić ustawienia?';

  @override
  String get rosewood => 'Palisander';

  @override
  String get settings => 'Ustawienia';

  @override
  String get sky => 'Niebo';

  @override
  String get slate => 'Łupek';

  @override
  String get uiSection => 'Interfejs';

  @override
  String get walnut => 'Orzech';

  @override
  String get wood => 'Dąb';

  @override
  String get engines => 'Silniki';

  @override
  String get engine => 'Silnik';

  @override
  String get tournament => 'Turniej';

  @override
  String get liveGames => 'Partie na żywo';

  @override
  String get addEngine => 'Dodaj silnik';

  @override
  String get noEnginesYet =>
      'Brak silników: dodaj jeden przyciskiem „Dodaj silnik”.';

  @override
  String get selectEngineHint => 'Wybierz silnik po lewej, aby go edytować.';

  @override
  String get noCommand => 'brak polecenia';

  @override
  String get engineName => 'Nazwa';

  @override
  String get engineCommand => 'Polecenie (program i argumenty)';

  @override
  String get engineDirectory => 'Katalog roboczy';

  @override
  String get engineOwnTimeControl => 'Własne tempo';

  @override
  String get engineOwnTimeControlHint =>
      'Sekundy + dodatek; puste = tempo turnieju';

  @override
  String get engineRestart => 'Nowy proces w każdej partii';

  @override
  String get engineRestartSubtitle =>
      'Uruchamiaj silnik od nowa w każdej partii';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'Włączone';

  @override
  String nnueOffSubtitle(String name) {
    return 'Wyłączone: gra jako „$name”';
  }

  @override
  String get readOptions => 'Odczytaj opcje silnika';

  @override
  String get readOptionsAgain => 'Odczytaj opcje ponownie';

  @override
  String get readingOptions => 'Odczytuję opcje…';

  @override
  String get uciOptions => 'Opcje UCI';

  @override
  String get uciOptionsHint =>
      'Zmienione opcje (*) są wysyłane do silnika. Po zmianie VariantPath odczytaj opcje ponownie.';

  @override
  String get remove => 'Usuń';

  @override
  String get removeEngineTitle => 'Usunąć silnik?';

  @override
  String removeEngineMessage(String name) {
    return '$name zostanie usunięty z listy i z turnieju.';
  }

  @override
  String get choose => 'Wybierz…';

  @override
  String get akharaBinary => 'Program akhara';

  @override
  String get akharaBinaryAutomatic => 'Puste = znajdź automatycznie';

  @override
  String akharaUsing(String path) {
    return 'Używany $path';
  }

  @override
  String get akharaNotFound => 'Nie znaleziono: wybierz program akhara';

  @override
  String get playingEngines => 'Silniki w kolejności gry';

  @override
  String get playingEnginesHint =>
      'Dotknij silnika, aby go dodać lub wycofać. Zębatka otwiera jego ustawienia; przycisk kopiowania dodaje drugi, do innych ustawień.';

  @override
  String get noEnginesForTournament =>
      'Brak silników: dodaj je w sekcji Silniki.';

  @override
  String ownTimeControlValue(String tc) {
    return 'Własne tempo $tc';
  }

  @override
  String get format => 'Format';

  @override
  String get roundRobin => 'Kołowy';

  @override
  String get gauntlet => 'Gauntlet';

  @override
  String get roundRobinHint => 'Każdy silnik gra z każdym.';

  @override
  String get gauntletHint =>
      'Pierwszy silnik gra z każdym z pozostałych; pozostałe nie grają ze sobą.';

  @override
  String get next => 'Dalej';

  @override
  String get gameSettings => 'Ustawienia partii';

  @override
  String get games => 'Partie';

  @override
  String get engineSettingsHint =>
      'Dotknij zębatki silnika, aby ustawić go tutaj: siłę gry, NNUE, inne opcje.';

  @override
  String get rounds => 'Rundy';

  @override
  String get gamesAtOnce => 'Partie naraz';

  @override
  String get event => 'Wydarzenie';

  @override
  String get time => 'Czas';

  @override
  String get timeControl => 'Tempo';

  @override
  String get timeControlHint => 'Sekundy + dodatek, np. 10+0.1';

  @override
  String get timeMargin => 'Zapas (ms)';

  @override
  String get openings => 'Debiuty';

  @override
  String get openingsFile => 'Plik FEN / EPD';

  @override
  String get openingsFileHint => 'Puste = zwykła pozycja początkowa';

  @override
  String get randomOrder => 'Losowa kolejność';

  @override
  String get randomOrderSubtitle => 'Przetasuj debiuty raz, według ziarna';

  @override
  String get seed => 'Ziarno';

  @override
  String get seedHint => 'Puste = losowe';

  @override
  String get adjudication => 'Rozstrzyganie';

  @override
  String get adjudicationHint => '0 = wyłączone. Oceny w setnych piona.';

  @override
  String get drawFromMove => 'Remis od ruchu';

  @override
  String get drawMoves => 'Remis: ruchy';

  @override
  String get drawScore => 'Remis: |ocena|';

  @override
  String get resignMoves => 'Poddanie: ruchy';

  @override
  String get resignScore => 'Poddanie: ocena';

  @override
  String get maxMoves => 'Maks. ruchów';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'Dwa silniki; rundy to górna granica';

  @override
  String get pgnFile => 'Dopisuj partie do';

  @override
  String get pgnFileHint =>
      'Puste = nigdzie; Partie na żywo też mogą je zapisać';

  @override
  String get tournamentRunning => 'Trwa turniej.';

  @override
  String get problemNoAkhara =>
      'Nie znaleziono programu akhara: podaj ścieżkę w Ustawieniach.';

  @override
  String get problemTooFewEngines => 'Wybierz co najmniej dwa silniki.';

  @override
  String get problemSameName => 'Dwa wybrane silniki mają tę samą nazwę.';

  @override
  String get problemSprtNeedsTwo => 'SPRT wymaga dokładnie dwóch silników.';

  @override
  String get noTournamentYet => 'Brak turnieju: przygotuj go w sekcji Turniej.';

  @override
  String get statusRunning => 'Trwa';

  @override
  String get statusStarting => 'Uruchamianie';

  @override
  String get statusFinished => 'Zakończony';

  @override
  String get statusStopped => 'Zatrzymany';

  @override
  String get statusPaused => 'Wstrzymano';

  @override
  String get statusFailed => 'Błąd';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total partii';
  }

  @override
  String seedValue(int seed) {
    return 'Ziarno $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'Partia $number · runda $round';
  }

  @override
  String get startPosition => 'Pozycja początkowa';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'Ruch $number: $san ($ms ms)';
  }

  @override
  String get standings => 'Tabela';

  @override
  String get pointsShort => 'Pkt';

  @override
  String get winDrawLossShort => 'W-R-P';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis przyjęta';
  }

  @override
  String get finishedGames => 'Rozegrane partie';

  @override
  String get stop => 'Zatrzymaj';

  @override
  String get pauseTournament => 'Pauza';

  @override
  String get resumeTournament => 'Wznów';

  @override
  String get savePgn => 'Zapisz PGN';

  @override
  String get startTournament => 'Rozpocznij';
}
