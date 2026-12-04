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

  @override
  String get skipOnboarding => 'Pomiń';

  @override
  String get onboardingTabOverview => 'Przegląd';

  @override
  String get onboardingTabPieces => 'Figury';

  @override
  String get onboardingSectionsLabel => 'Sekcje';

  @override
  String get onboardingOverviewHighlightsTitle => 'Czego się spodziewać';

  @override
  String get onboardingPieceKnightLeaps => 'Skoki skoczka';

  @override
  String get rulesAtAGlance => 'Zasady w skrócie';

  @override
  String get learnAkhara => 'Poznaj Akhara';

  @override
  String get guideFeaturePieces => '17 figur';

  @override
  String get guideFeatureEngines => 'Silniki UCI';

  @override
  String get guideFeatureLive => 'Tabela na żywo';

  @override
  String get guideOverviewTitle =>
      'Arena, w której silniki szachowe grają między sobą.';

  @override
  String get guideOverviewBody =>
      'Akhara rozgrywa mecze i turnieje między silnikami UCI na bazie 17 figur; sama nie gra. Sędzia sprawdza każdy ruch, a ty oglądasz partie na żywo i zapisujesz je w PGN.';

  @override
  String get guideHighlightOne =>
      'Dodaj silnik raz w sekcji Silniki: Akhara odczyta jego opcje UCI i zapamięta twoje ustawienia.';

  @override
  String get guideHighlightTwo =>
      'Przygotuj turniej kołowy lub gauntlet w sekcji Turniej i naciśnij Rozpocznij.';

  @override
  String get guideHighlightThree =>
      'Śledź każdą partię w sekcji Partie na żywo: plansza, zegary, tabela z Elo i PGN do zapisania.';

  @override
  String get guidePiecesTitle => 'Siedemnaście figur z trzech prostych części.';

  @override
  String get guidePiecesBody =>
      'Ortogonalnie figura nie rusza się wcale, idzie o jedno pole (W) albo dowolnie daleko (R); po przekątnej wcale, o jedno pole (F) albo dowolnie daleko (B); i skacze jak skoczek (N) albo nie. 3 × 3 × 2 − 1 = 17: król, hetman, wieża, goniec i skoczek oraz dwanaście innych.';

  @override
  String get guidePieceOrthStep => 'O jedno pole ortogonalnie (W)';

  @override
  String get guidePieceOrthSlide => 'Dowolnie daleko ortogonalnie (R)';

  @override
  String get guidePieceDiagStep => 'O jedno pole po przekątnej (F)';

  @override
  String get guidePieceDiagSlide => 'Dowolnie daleko po przekątnej (B)';

  @override
  String get guidePieceKnight => 'Skacze jak skoczek (N)';

  @override
  String get guidePieceRoyal => 'Królewska: nie wolno jej zostawić w szachu';

  @override
  String guidePieceLetter(String letter) {
    return 'Litera FEN $letter';
  }

  @override
  String get guideStepsAndSlides => 'Kroki i ruchy po linii';

  @override
  String get guideRuleOne =>
      'Poza tym zasady szachów: szach, mat, pat i powtórzenie działają jak zwykle.';

  @override
  String get guideRuleTwo =>
      'Strona, która nie zaczyna ortodoksyjną armią, gra według zasad wariantu: bez roszady, piony promują także na A, C i M, a każdy pion może raz ruszyć o dwa pola z dowolnej linii.';

  @override
  String get guideRuleThree =>
      'Piony nigdy nie promują na dziewięć nowych figur; gdy są one na planszy, zasady pięćdziesięciu ruchów i niewystarczającego materiału nie obowiązują.';

  @override
  String get guideEnginesTitle =>
      'Dodaj silnik raz i używaj go w każdym turnieju.';

  @override
  String get guideEnginesBody =>
      'Silnik to program mówiący protokołem UCI. Akhara uruchamia go jako osobny proces, odczytuje jego opcje, wysyła te zmienione przez ciebie i zastępuje go, gdy zawiedzie.';

  @override
  String get guideEnginesStepsTitle => 'Dodawanie silnika';

  @override
  String get guideEnginesStepOne =>
      'Naciśnij Dodaj silnik i wpisz nazwę oraz polecenie: plik wykonywalny i jego argumenty, a w razie potrzeby katalog roboczy.';

  @override
  String get guideEnginesStepTwo =>
      'Naciśnij Odczytaj opcje silnika: jego opcje UCI pojawią się niżej, a zmienione przez ciebie są oznaczone *.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish poznaje 17 figur z pliku wariantu: ustaw VariantPath na akhara17.ini i UCI_Variant na akhara17, a potem odczytaj opcje ponownie.';

  @override
  String get guideEnginesStepFour =>
      'Silnik może mieć własne tempo, startować od nowa w każdej partii albo grać z wyłączonym NNUE pod własną nazwą.';

  @override
  String get guideTournamentTitle => 'Turniej w dwóch krokach.';

  @override
  String get guideTournamentBody =>
      'Najpierw format i grające silniki, potem ustawienia partii. Rozpocznij robi się złoty, gdy wszystko jest gotowe.';

  @override
  String get guideTournamentEnginesTitle => 'Format i silniki';

  @override
  String get guideTournamentEnginesOne =>
      'Kołowy: każdy silnik gra z każdym. Gauntlet: pierwszy silnik gra z każdym z pozostałych.';

  @override
  String get guideTournamentEnginesTwo =>
      'Dotknij silnika, aby go dodać lub usunąć. Zębatka otwiera jego ustawienia obok listy; przycisk kopii dodaje drugi egzemplarz z innymi ustawieniami, np. bez NNUE.';

  @override
  String get guideTournamentGamesOne =>
      'Liczba rund i ile partii toczy się jednocześnie.';

  @override
  String get guideTournamentGamesTwo =>
      'Tempo w sekundach + dodatek, np. 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Otwarcia z pliku FEN lub EPD, po kolei albo pomieszane według ziarna; puste to pozycja ortodoksyjna.';

  @override
  String get guideTournamentGamesFour =>
      'Rozstrzyganie kończy jasne partie wcześniej: remis lub poddanie, gdy oceny zgadzają się przez kilka ruchów.';

  @override
  String get guideTournamentGamesFive =>
      'SPRT dla dwóch silników kończy mecz, gdy tylko test rozstrzygnie.';

  @override
  String get guideLiveTitle => 'Oglądaj każdą partię na bieżąco.';

  @override
  String get guideLiveBody =>
      'Partie na żywo pokazują trwający turniej: planszę wybranej partii, oba zegary, ruchy i tabelę na bieżąco.';

  @override
  String get guideLiveResultsTitle => 'Tabela i wyniki';

  @override
  String get guideLiveResultsOne =>
      'Tabela podaje punkty, wygrane-remisy-porażki i Elo z błędem; przy SPRT pasek pokazuje, jak daleko jest test.';

  @override
  String get guideLiveResultsTwo =>
      'Zakończone partie trafiają do tabeli; dotknij partii, aby odtworzyć ją na planszy.';

  @override
  String get guideLiveResultsThree =>
      'Pauza wstrzymuje turniej, a Zatrzymaj go kończy; Zapisz PGN zachowuje zakończone partie.';

  @override
  String get guideLiveKeysTitle => 'Klawiatura';

  @override
  String get guideLiveKeysOne =>
      '← i → przechodzą po ruchach; Home i End skaczą na początek i do ostatniego ruchu.';

  @override
  String get guideLiveKeysTwo =>
      'Spacja zatrzymuje planszę na bieżącym ruchu albo znów śledzi partię.';
}
