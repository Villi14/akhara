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
  String get piecesSection => 'Figury';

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
      'Sekundy + dodatek; puste = tempo turnieju · nodes=100000';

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
  String get gameVariant => 'Gra';

  @override
  String get akharaGame => 'Akhara: 17 bierek';

  @override
  String get variantHint =>
      'Inną grę sędziują zasady Fairy-Stockfisha; silniki UCI dostają UCI_Variant (i VariantPath), silniki xboard „variant NAME”';

  @override
  String get variantFile => 'Plik wariantów';

  @override
  String get variantFileHint =>
      'Plik variants.ini; jego gry dołączają do listy';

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
  String get sprtGain => 'Zysk';

  @override
  String get sprtNoRegression => 'Bez regresji';

  @override
  String get sprtGainHint =>
      'Czy pierwszy silnik jest silniejszy od drugiego? Dla zmiany, która ma dodać siły.';

  @override
  String get sprtNoRegressionHint =>
      'Czy pierwszy silnik nie jest słabszy od drugiego? Dla poprawki lub uproszczenia.';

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
  String get problemMixedProtocols =>
      'Wszystkie silniki muszą mówić tym samym protokołem: ustaw wszystkim UCI albo wszystkim xboard.';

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
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => 'Tabela na żywo';

  @override
  String get guideOverviewTitle =>
      'Arena, w której silniki szachowe grają między sobą.';

  @override
  String get guideOverviewBody =>
      'Akhara rozgrywa mecze i turnieje między silnikami UCI lub xboard, na bazie 17 figur albo w dowolnym wariancie Fairy-Stockfisha; sama nie gra. Sędzia sprawdza każdy ruch — ma wbudowanego Fairy-Stockfisha, który sędziuje każdy wariant według jego własnych zasad — a ty oglądasz partie na żywo i zapisujesz je w PGN.';

  @override
  String get guideHighlightOne =>
      'Dodaj silnik raz w sekcji Silniki, UCI lub xboard: Akhara odczyta jego opcje i zapamięta twoje ustawienia.';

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
      'Silnik to program mówiący protokołem UCI albo xboard. Akhara uruchamia go jako osobny proces, odczytuje jego opcje, wysyła te zmienione przez ciebie i zastępuje go, gdy zawiedzie.';

  @override
  String get guideEnginesStepsTitle => 'Dodawanie silnika';

  @override
  String get guideEnginesStepOne =>
      'Naciśnij Dodaj silnik i wybierz plik programu silnika: Akhara sama ustali jego protokół (UCI lub xboard), nazwę i opcje. Jeśli potrzebuje argumentów, dopisz je do polecenia.';

  @override
  String get guideEnginesStepTwo =>
      'Opcje (UCI option, xboard feature option) pojawią się niżej, a zmienione przez ciebie są oznaczone *. Odczytaj opcje ponownie pyta silnik od nowa.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish poznaje 17 figur z pliku wariantu: ustaw VariantPath na akhara17.ini i UCI_Variant na akhara17sides, a potem odczytaj opcje ponownie. Przez xboard: VariantPath tak samo, a Wariant na akhara17sides.';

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
  String get guideTournamentGamesGame =>
      'Gra: baza 17 figur lub dowolny wariant Fairy-Stockfisha, wbudowany albo z variants.ini. Sędziują ją zasady Fairy-Stockfisha, a silniki dostają grę: UCI_Variant i VariantPath albo variant w xboard.';

  @override
  String get guideTournamentGamesOne =>
      'Liczba rund i ile partii toczy się jednocześnie.';

  @override
  String get guideTournamentGamesTwo =>
      'Tempo w sekundach + dodatek, np. 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Debiuty: wbudowane, ustawienia 17 figur albo plik FEN lub EPD, po kolei albo pomieszane według ziarna.';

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

  @override
  String get engineProtocol => 'Protokół';

  @override
  String get engineVariant => 'Wariant';

  @override
  String get engineVariantHint =>
      'xboard: wysyłany jako „variant NAME” przed każdą partią';

  @override
  String get onboardingTabProtocols => 'Protokoły';

  @override
  String get guideProtocolsTitle => 'Polecenia między Akharą a silnikiem.';

  @override
  String get guideProtocolsBody =>
      'Każdy silnik mówi UCI albo xboard (CECP), zgodnie z polem Protokół; ruchy w obie strony zapisuje się współrzędnymi (e2e4, e7e8q, e1g1). Wszystkie polecenia obu protokołów: pełna kropka oznacza, że Akhara ich używa, pusta — że nie.';

  @override
  String get guideTermsTab => 'Pojęcia';

  @override
  String get guideTermsTitle => 'Słowa z meczów silników prostym językiem.';

  @override
  String get guideTermsBody =>
      'Co znaczą ustawienia, tabela i pasek testu oraz według jakich zasad szachów kończy się partia.';

  @override
  String get termSprt =>
      'Sekwencyjny test ilorazu prawdopodobieństw: mecz dwóch silników, który kończy się, gdy tylko wynik jest jasny, a nie po ustalonej liczbie partii.';

  @override
  String get termHypotheses =>
      'Dwie odpowiedzi, między którymi wybiera test. H0: pierwszy silnik jest silniejszy od drugiego tylko o elo0; H1: o elo1.';

  @override
  String get termBounds =>
      'Granice w Elo dla pierwszego silnika. [0, 5] pyta, czy nowa wersja zyskuje; [-5, 0], czy nie jest słabsza. Im bliżej siebie granice, tym więcej partii potrzeba.';

  @override
  String get termErrors =>
      'Dopuszczalne prawdopodobieństwa błędnego werdyktu: alpha — przyjąć H1, gdy prawdziwa jest H0; beta — przyjąć H0, gdy prawdziwa jest H1. 0.05 to 5%.';

  @override
  String get termLlr =>
      'Logarytm ilorazu wiarygodności: jak mocno partie przemawiają za H1 przeciw H0. Na górnej granicy przyjmuje się H1, na dolnej H0; przy alpha i beta 0.05 są to ±2.94. Pokazuje to pasek w Partiach na żywo.';

  @override
  String get termRounds =>
      'Przy SPRT to najdłuższy możliwy mecz. Jeśli skończą się przed osiągnięciem granicy, test nie daje werdyktu.';

  @override
  String get termElo =>
      'Różnica siły obliczona z wyniku: 0 to równe 50%, +100 około 64%, +200 około 76%. W tabeli — względem rywali silnika w tym turnieju.';

  @override
  String get termMargin =>
      'Błąd Elo przy ufności 95%. Dopóki jest większy od samego Elo, wynik nie pokazuje jeszcze, kto jest silniejszy.';

  @override
  String get termWdl =>
      'Wygrane, remisy i porażki. Wygrana to 1 punkt, remis ½.';

  @override
  String get termLos =>
      'Prawdopodobieństwo przewagi: szansa, że silnik jest silniejszy od rywali, według jego wygranych i porażek. Podaje je wiersz poleceń akhara.';

  @override
  String get termTimeControl =>
      'Czas każdego silnika. 10+0.1 to 10 sekund na partię i 0.1 więcej za każdy ruch.';

  @override
  String get termTimeMargin =>
      'O ile silnik może przekroczyć swój czas, zanim przegra na czas.';

  @override
  String get termOpenings =>
      'Pozycje, od których zaczynają się partie, by się różniły. Każdą gra się dwa razy z zamianą kolorów, więc żaden silnik na niej nie zyskuje.';

  @override
  String get termAdjudication =>
      'Wcześniejsze zakończenie partii według ocen samych silników: remis, gdy oba widzą równość, porażka tego, który uważa swoją pozycję za przegraną.';

  @override
  String get termCp =>
      'Centypion, setna część piona: ocena 150 to przewaga półtora piona.';

  @override
  String get termNnue =>
      'Mała sieć neuronowa, którą silnik ocenia pozycje na procesorze. Bez niej silnik używa oceny napisanej ręcznie, jeśli ją ma.';

  @override
  String get termDepthName => 'Głębokość';

  @override
  String get termDepth =>
      'Ile półruchów naprzód policzył silnik. Półruch to ruch jednej strony.';

  @override
  String get termFen =>
      'Pozycja w jednym wierszu tekstu: figury, strona na posunięciu, prawa do roszady. EPD to to samo z uwagami, do list debiutów.';

  @override
  String get termPgn =>
      'Tekstowy format partii: gracze, wynik i ruchy. Czyta go każdy program szachowy.';

  @override
  String get termsChessTitle => 'Zasady szachów';

  @override
  String get termStalemateName => 'Pat';

  @override
  String get termStalemate =>
      'Strona na posunięciu nie ma dozwolonego ruchu i nie jest szachowana: remis.';

  @override
  String get termRepetitionName => 'Trzykrotne powtórzenie';

  @override
  String get termRepetition => 'Ta sama pozycja powstaje po raz trzeci: remis.';

  @override
  String get termFiftyName => 'Zasada pięćdziesięciu ruchów';

  @override
  String get termFifty =>
      'Pięćdziesiąt ruchów każdej strony bez bicia i bez ruchu pionem: remis.';

  @override
  String get termMaterialName => 'Niewystarczający materiał';

  @override
  String get termMaterial =>
      'Żadna strona nie ma już figur, by dać mata, na przykład król przeciw królowi: remis.';

  @override
  String get termPromotionName => 'Promocja';

  @override
  String get termPromotion =>
      'Pion, który dojdzie do ostatniej linii, staje się inną figurą.';

  @override
  String get termCastlingName => 'Roszada';

  @override
  String get termCastling =>
      'Król i wieża ruszają się razem, jeśli żadne się jeszcze nie ruszyło, nic między nimi nie stoi i król nie przechodzi przez szach.';

  @override
  String get termEnPassantName => 'Bicie w przelocie';

  @override
  String get termEnPassant =>
      'Piona, który właśnie ruszył o dwa pola, można zbić tak, jakby ruszył o jedno, ale tylko w następnym ruchu.';

  @override
  String get protoUciToEngine => 'UCI: do silnika';

  @override
  String get protoUciFromEngine => 'UCI: od silnika';

  @override
  String get protoXboardToEngine => 'xboard: do silnika';

  @override
  String get protoXboardFromEngine => 'xboard: od silnika';

  @override
  String get protoXboardFeatures => 'xboard: features (możliwości)';

  @override
  String get protoUci1 => 'przejść na UCI; silnik odpowiada id, option i uciok';

  @override
  String get protoUci2 => 'dodatkowe informacje od silnika';

  @override
  String get protoUci3 => 'poczekać, aż silnik będzie gotowy (readyok)';

  @override
  String get protoUci4 => 'ustawić opcję; Akhara wysyła zmienione przez Ciebie';

  @override
  String get protoUci5 => 'rejestracja zabezpieczonego silnika';

  @override
  String get protoUci6 => 'następna pozycja pochodzi z nowej partii';

  @override
  String get protoUci7 =>
      'pozycja; Akhara wysyła fen i wszystkie ruchy od początku';

  @override
  String get protoUci8 => 'szukaj z oboma zegarami i dodatkami w milisekundach';

  @override
  String get protoUci9 => 'ruchów do następnej kontroli';

  @override
  String get protoUci10 => 'szukaj do głębokości, liczby węzłów lub mata';

  @override
  String get protoUci11 => 'szukaj dokładnie tak długo';

  @override
  String get protoUci12 => 'szukaj do stop';

  @override
  String get protoUci13 => 'szukaj tylko wśród tych ruchów';

  @override
  String get protoUci14 => 'myśleć w czasie przeciwnika';

  @override
  String get protoUci15 => 'zatrzymać szukanie teraz';

  @override
  String get protoUci16 => 'przeciwnik zagrał oczekiwany ruch';

  @override
  String get protoUci17 =>
      'zakończyć; Akhara zatrzymuje proces pół sekundy później';

  @override
  String get protoUci18 => 'nazwa i autor silnika';

  @override
  String get protoUci19 => 'koniec powitania';

  @override
  String get protoUci20 => 'odpowiedź na isready';

  @override
  String get protoUci21 => 'opcja: check, spin, combo, string lub button';

  @override
  String get protoUci22 => 'ruch; sędzia go sprawdza';

  @override
  String get protoUci23 => 'oczekiwana odpowiedź; pomijana';

  @override
  String get protoUci24 =>
      'ocena; do rozstrzygnięcia liczy się ostatnia przed ruchem';

  @override
  String get protoUci25 => 'oznacza ocenę jako granicę; znacznik pomijany';

  @override
  String get protoUci26 => 'głębokość szukania';

  @override
  String get protoUci27 => 'czas, węzły i szybkość';

  @override
  String get protoUci28 => 'główny wariant (warianty)';

  @override
  String get protoUci29 => 'ruch analizowany teraz';

  @override
  String get protoUci30 =>
      'zapełnienie hasza, trafienia w tablice, obciążenie CPU';

  @override
  String get protoUci31 => 'dowolny tekst';

  @override
  String get protoUci32 => 'odparcia i analizowane linie';

  @override
  String get protoUci33 => 'stan zabezpieczenia i rejestracji';

  @override
  String get protoXb1 => 'przejść w tryb xboard';

  @override
  String get protoXb2 =>
      'wersja protokołu; Akhara wysyła 2 i czeka 2 s na features; brak: wersja 1';

  @override
  String get protoXb3 => 'odpowiedź na feature; Akhara przyjmuje każdą';

  @override
  String get protoXb4 => 'nowa partia z pozycji początkowej';

  @override
  String get protoXb5 => 'grać ten wariant';

  @override
  String get protoXb6 =>
      'wykonywać otrzymane ruchy, nie myśleć; Akhara trzyma tu silnik wersji 2';

  @override
  String get protoXb7 => 'myśleć i grać za stronę na posunięciu';

  @override
  String get protoXb8 => 'grać drugą stroną i czekać';

  @override
  String get protoXb9 =>
      'protokół 1: ustalić stronę na posunięciu i stronę silnika';

  @override
  String get protoXb10 => 'tempo gry; Akhara wysyła level 0 MIN:SS INC';

  @override
  String get protoXb11 => 'stałe sekundy na ruch / stała głębokość';

  @override
  String get protoXb12 => 'liczyć czas w węzłach';

  @override
  String get protoXb13 => 'własny zegar i zegar przeciwnika w setnych sekundy';

  @override
  String get protoXb14 => 'ruch przeciwnika; w SAN po san=1';

  @override
  String get protoXb15 => 'ruszyć się natychmiast';

  @override
  String get protoXb16 => 'czekać na pong N';

  @override
  String get protoXb17 => 'przeciwnik proponuje remis';

  @override
  String get protoXb18 => 'partia zakończona';

  @override
  String get protoXb19 =>
      'ustawić pozycję; Akhara wysyła ją, gdy start nie jest ortodoksyjny';

  @override
  String get protoXb20 => 'protokół 1: ustawić pozycję figura po figurze';

  @override
  String get protoXb21 => 'podpowiedź / ruchy z książki';

  @override
  String get protoXb22 => 'cofnąć jeden / dwa ruchy';

  @override
  String get protoXb23 =>
      'myślenie w czasie przeciwnika wł. / wył.; Akhara wysyła easy';

  @override
  String get protoXb24 => 'wynik myślenia wł. / wył.; Akhara wysyła post';

  @override
  String get protoXb25 => 'tryb analizy i wyjście z niego';

  @override
  String get protoXb26 => 'o przeciwniku i serwerze szachowym';

  @override
  String get protoXb27 => 'wstrzymać i wznowić';

  @override
  String get protoXb28 => 'pamięć, wątki, tablice końcówek';

  @override
  String get protoXb29 =>
      'ustawić opcję; Akhara wysyła zmienione, pole wyboru jako 1 lub 0';

  @override
  String get protoXb30 => 'dodatki do analizy i podświetlania planszy';

  @override
  String get protoXb31 => 'zakończyć';

  @override
  String get protoXb32 => 'możliwości silnika; zob. niżej';

  @override
  String get protoXb33 => 'ruch: współrzędne, O-O lub SAN; Akhara go tłumaczy';

  @override
  String get protoXb34 =>
      'wynik myślenia: ocena w centypionach, 100000+N to mat w N';

  @override
  String get protoXb35 => 'odpowiedź na ping';

  @override
  String get protoXb36 => 'silnik się poddaje i przegrywa';

  @override
  String get protoXb37 =>
      'zgłoszenie wyniku; zamiast ruchu przegrywa jako fałszywe';

  @override
  String get protoXb38 => 'propozycja remisu; pomijana';

  @override
  String get protoXb39 =>
      'silnik odrzuca ruch przyjęty przez sędziego; przegrywa';

  @override
  String get protoXb40 => 'polecenie nieznane silnikowi; pomijane';

  @override
  String get protoXb41 => 'odpowiedź na hint';

  @override
  String get protoXb42 => 'komunikaty i pytania do użytkownika';

  @override
  String get protoXb43 => 'wiadomości na serwerze szachowym';

  @override
  String get protoXb44 => 'podświetlenia planszy i ustawienie wariantu dla GUI';

  @override
  String get protoXb45 => '1: silnik odpowiada na ping';

  @override
  String get protoXb46 => '1: setboard zamiast edit';

  @override
  String get protoXb47 => '1: ruchy przychodzą jako usermove MOVE';

  @override
  String get protoXb48 => '1: ruchy w SAN w obie strony';

  @override
  String get protoXb49 => 'nazwa silnika';

  @override
  String get protoXb50 => 'jedna opcja, np. Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: nowy proces na każdą partię';

  @override
  String get protoXb52 => '0: czekać dłużej, 1: features kompletne';

  @override
  String get protoXb53 => '0: bez time i otim; Akhara i tak je wysyła';

  @override
  String get protoXb54 => 'które z tych poleceń zna silnik';

  @override
  String get protoXb55 => 'czy chce white/black, ics i name';

  @override
  String get protoXb56 => 'sygnały, których oczekuje silnik';

  @override
  String get protoXb57 => 'warianty, w które gra silnik';

  @override
  String get protoXb58 => 'które z tych ustawień przyjmuje silnik';

  @override
  String get protoXb59 => 'czy silnik zna te dodatki';

  @override
  String get evalWhiteBetter => 'Lepiej stoją białe';

  @override
  String get evalBlackBetter => 'Lepiej stoją czarne';

  @override
  String get evalLevel => 'Równo';

  @override
  String evalDepth(int depth) {
    return 'głębokość $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get about => 'O aplikacji';

  @override
  String get aboutLicenseTitle => 'Licencja';

  @override
  String get aboutLicenseBody =>
      'Akhara to wolne oprogramowanie na licencji GNU General Public License, wersja 3. Można ją używać, badać, udostępniać i zmieniać; kopie i zmienione wersje pozostają na tej samej licencji. Nie jest objęta żadną gwarancją.';

  @override
  String get thirdPartyLicenses => 'Licencje komponentów zewnętrznych';

  @override
  String get contributors => 'Współtwórcy';

  @override
  String get contributorAuthor => 'autor';

  @override
  String get contributorNotation => 'zapis FEN nieruszonych pionów i promocji';

  @override
  String get contributorFairyStockfish =>
      'Fairy-Stockfish, wbudowany w sędziego';

  @override
  String get contributorConsultant => 'konsultant';

  @override
  String get reportProblem => 'Zgłoś problem';

  @override
  String reportProblemBody(String address) {
    return 'Napisz na $address: co zrobiłeś, co się stało i czego oczekiwałeś. Jeśli stało się to w partii, wyślij też jej PGN: „Napisz z PGN” wstawia do listu partie ostatniego turnieju, albo załącz plik zapisany przyciskiem „Zapisz PGN”.';
  }

  @override
  String get writeLetter => 'Napisz list';

  @override
  String get writeLetterWithPgn => 'Napisz z PGN';

  @override
  String get mailBodyTemplate =>
      'Co zrobiłem(-am):\n\nCo się stało:\n\nCzego oczekiwałem(-am):\n';

  @override
  String get mailPgnInClipboard =>
      'PGN jest za długi na list: jest w schowku, wklej go pod „PGN:”.';

  @override
  String mailNoClient(String address) {
    return 'Nie otworzył się żaden program pocztowy: adres $address jest w schowku.';
  }

  @override
  String get endCheckmate => 'Mat';

  @override
  String endResignAdjudicated(String engine) {
    return 'Rozstrzygnięcie: $engine zgłosił przegraną pozycję';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine wykonał nielegalny ruch: $move';
  }

  @override
  String endTime(String engine) {
    return '$engine przekroczył czas';
  }

  @override
  String endFailure(String engine) {
    return '$engine przestał działać';
  }

  @override
  String endResigned(String engine) {
    return '$engine poddał partię';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine zgłosił wynik, którego zasady nie dają: $claim';
  }

  @override
  String get endVariantRule => 'Własna zasada gry';

  @override
  String get causeFirstMove =>
      'Błąd już w pierwszym ruchu: silnik prawdopodobnie nie zna tej gry lub tej pozycji początkowej.';

  @override
  String get causeIllegal =>
      'Zwykle to ustawienie niepasujące do tej gry albo błąd w silniku.';

  @override
  String get causeTime =>
      'Jeśli spóźnia się tylko o kilka milisekund, zwiększ zapas czasu.';

  @override
  String get causeFailure => 'Sprawdź polecenie silnika i jego pliki.';

  @override
  String get causeFalseClaim =>
      'Silnik liczy zasady tej gry inaczej niż Akhara.';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine nie wymienia $game wśród gier, w które gra.';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine jest ustawiony na $value, a nie na $game: sprawdź wariant w jego ustawieniach.';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine nie zna roszady Chess960 (brak opcji UCI_Chess960).';
  }

  @override
  String warnFailures(String ending) {
    return 'Druga awaria z rzędu: $ending.';
  }

  @override
  String get warnHeld => 'Wznowić turniej czy zatrzymać?';

  @override
  String get tryIt => 'Wypróbuj';

  @override
  String get mode => 'Tryb';

  @override
  String get modeQuick => 'Szybki mecz';

  @override
  String get modeExact => 'Dokładne porównanie';

  @override
  String get modeNewVersion => 'Nowa wersja';

  @override
  String get modeQuickHint =>
      'Cztery partie na każdą parę silników, jedna po drugiej: zobacz, kto gra lepiej.';

  @override
  String get modeExactHint =>
      '200 partii na każdą parę: różnica siły z dokładnością do około ±40 Elo.';

  @override
  String get modeNewVersionHint =>
      'Dwa silniki, nowa wersja pierwsza: mecz zatrzyma się sam, gdy odpowiedź będzie jasna.';

  @override
  String get modeOwnHint =>
      'Własne ustawienia. Tryb zastąpi rundy, rozstrzyganie i SPRT.';

  @override
  String get advanced => 'Zaawansowane';

  @override
  String get advancedHint => 'Rozstrzyganie, SPRT, zapas czasu, plik PGN';

  @override
  String get openingsBuiltIn => 'Wbudowane debiuty';

  @override
  String get openingsPieces17 => 'Ustawienia 17 figur';

  @override
  String get openingsHint =>
      'Każdy debiut gra się dwa razy ze zmianą kolorów. Bez debiutów silniki często powtarzają tę samą partię.';

  @override
  String get openingsNone =>
      'Ta gra nie ma wbudowanych debiutów. Bez pliku silniki często powtarzają tę samą partię.';

  @override
  String get problemEngineTimeControl =>
      'Własne tempo silnika jest błędne: wpisz sekundy + dodatek, z kropką, np. 10+0.1.';

  @override
  String get problemTimeControl =>
      'Tempo: wpisz sekundy + dodatek, z kropką, np. 10+0.1.';

  @override
  String get problemSeed => 'Ziarno: liczba całkowita do 19 cyfr albo puste.';

  @override
  String get problemOpeningsFile =>
      'Debiuty: wybierz istniejący plik albo inne debiuty.';

  @override
  String get problemSprtBounds =>
      'SPRT: elo0 musi być mniejsze od elo1, a alpha i beta między 0 a 0.5.';

  @override
  String estimate(String games, String time) {
    return 'Partie: $games · około $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return 'Partie: do $games · najwyżej około $time';
  }

  @override
  String durationSeconds(String n) {
    return '$n s';
  }

  @override
  String durationMinutes(String n) {
    return '$n min';
  }

  @override
  String durationHours(String n) {
    return '$n godz.';
  }

  @override
  String durationDays(String n) {
    return '$n d';
  }

  @override
  String get history => 'Historia';

  @override
  String get historyEmpty =>
      'Nie ma jeszcze turniejów. Każdy turniej jest tu zapisywany od pierwszej zakończonej partii.';

  @override
  String get historyError => 'Nie udało się zapisać turnieju';

  @override
  String get removeTournamentTitle => 'Usunąć turniej?';

  @override
  String removeTournamentMessage(String date) {
    return 'Turniej z $date i jego partie zostaną usunięte.';
  }

  @override
  String get statusInterrupted => 'Przerwany';

  @override
  String get guideLiveResultsFour =>
      'Historia w menu głównym przechowuje każdy turniej z tabelą, ustawieniami i partiami, także po zamknięciu aplikacji.';

  @override
  String get limitClock => 'Zegar';

  @override
  String get limitNodes => 'Węzły na ruch';

  @override
  String get limitNodesHint =>
      'Bez zegara: na każdy ruch silnik przeszukuje tyle pozycji, więc wyniki nie zależą od obciążenia komputera. Tylko silniki UCI.';

  @override
  String nodesValue(String nodes) {
    return '$nodes węzłów na ruch';
  }

  @override
  String estimateGames(String games) {
    return 'Partie: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return 'Partie: do $games';
  }

  @override
  String get problemNodesNeedUci =>
      'Węzły na ruch wymagają silników UCI: xboard nie ma takiego limitu. Wybierz zegar.';

  @override
  String warnPgnUnwritten(String file) {
    return 'Nie można zapisać $file: czy dysk jest pełny? Partie są zachowane i zostaną zapisane, gdy tylko się uda.';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file jest niekompletny: ostatnich partii nie udało się zapisać. Zapisz PGN przyciskiem poniżej lub z Historii.';
  }
}
