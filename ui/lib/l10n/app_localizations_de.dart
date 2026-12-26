// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get boardSection => 'Brett';

  @override
  String get piecesSection => 'Figuren';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get classic => 'Klassisch';

  @override
  String get contrast => 'Kontrast';

  @override
  String get cream => 'Creme';

  @override
  String get docs => 'Hilfe';

  @override
  String get emerald => 'Smaragd';

  @override
  String get language => 'Sprache';

  @override
  String get languageSystemDefault => 'Systemsprache';

  @override
  String get lavender => 'Lavendel';

  @override
  String get mahogany => 'Mahagoni';

  @override
  String get mainMenuGames => 'Partien';

  @override
  String get midnight => 'Mitternacht';

  @override
  String get mint => 'Minze';

  @override
  String get mist => 'Nebel';

  @override
  String get moveHistoryTitle => 'Zugliste';

  @override
  String get moveListEmpty => 'Hier erscheinen die Züge';

  @override
  String get ocean => 'Ozean';

  @override
  String get options => 'Optionen';

  @override
  String get paper => 'Papier';

  @override
  String get quickSelect => 'Schnellwahl';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get resetAllSettings => 'Alle Einstellungen zurücksetzen';

  @override
  String get resetSettingsMessage =>
      'Möchtest du wirklich alle Einstellungen auf die Standardwerte zurücksetzen?';

  @override
  String get resetSettingsTitle => 'Einstellungen zurücksetzen?';

  @override
  String get rosewood => 'Rosenholz';

  @override
  String get settings => 'Einstellungen';

  @override
  String get sky => 'Himmel';

  @override
  String get slate => 'Schiefer';

  @override
  String get uiSection => 'Oberfläche';

  @override
  String get walnut => 'Nussbaum';

  @override
  String get wood => 'Eiche';

  @override
  String get engines => 'Engines';

  @override
  String get engine => 'Engine';

  @override
  String get tournament => 'Turnier';

  @override
  String get liveGames => 'Live-Partien';

  @override
  String get addEngine => 'Engine hinzufügen';

  @override
  String get noEnginesYet =>
      'Noch keine Engines: füge eine mit „Engine hinzufügen“ hinzu.';

  @override
  String get selectEngineHint =>
      'Wähle links eine Engine, um sie zu bearbeiten.';

  @override
  String get noCommand => 'kein Befehl';

  @override
  String get engineName => 'Name';

  @override
  String get engineCommand => 'Befehl (Programm und Argumente)';

  @override
  String get engineDirectory => 'Arbeitsverzeichnis';

  @override
  String get engineOwnTimeControl => 'Eigene Bedenkzeit';

  @override
  String get engineOwnTimeControlHint =>
      'Sekunden + Inkrement; leer = die des Turniers · nodes=100000';

  @override
  String get engineRestart => 'Neuer Prozess für jede Partie';

  @override
  String get engineRestartSubtitle => 'Die Engine für jede Partie neu starten';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'An';

  @override
  String nnueOffSubtitle(String name) {
    return 'Aus: spielt als „$name“';
  }

  @override
  String get readOptions => 'Optionen von der Engine lesen';

  @override
  String get readOptionsAgain => 'Optionen erneut lesen';

  @override
  String get readingOptions => 'Lese Optionen…';

  @override
  String get uciOptions => 'UCI-Optionen';

  @override
  String get uciOptionsHint =>
      'Geänderte Optionen (*) werden an die Engine gesendet. Nach einer Änderung von VariantPath die Optionen erneut lesen.';

  @override
  String get remove => 'Entfernen';

  @override
  String get removeEngineTitle => 'Engine entfernen?';

  @override
  String removeEngineMessage(String name) {
    return '$name wird aus der Liste und aus dem Turnier entfernt.';
  }

  @override
  String get choose => 'Auswählen…';

  @override
  String get akharaBinary => 'akhara-Programm';

  @override
  String get akharaBinaryAutomatic => 'Leer = automatisch suchen';

  @override
  String akharaUsing(String path) {
    return 'Verwendet $path';
  }

  @override
  String get akharaNotFound => 'Nicht gefunden: wähle das akhara-Programm';

  @override
  String get playingEngines => 'Engines in Spielreihenfolge';

  @override
  String get playingEnginesHint =>
      'Tippe auf eine Engine, um sie hinzuzufügen oder herauszunehmen. Das Zahnrad öffnet ihre Einstellungen; der Kopieren-Knopf fügt eine zweite hinzu, die du anders einstellen kannst.';

  @override
  String get noEnginesForTournament =>
      'Noch keine Engines: füge sie unter Engines hinzu.';

  @override
  String ownTimeControlValue(String tc) {
    return 'Eigene Bedenkzeit $tc';
  }

  @override
  String get format => 'Format';

  @override
  String get roundRobin => 'Rundenturnier';

  @override
  String get gauntlet => 'Gauntlet';

  @override
  String get roundRobinHint => 'Jede Engine spielt gegen jede andere.';

  @override
  String get gauntletHint =>
      'Die erste Engine spielt gegen jede der anderen; die anderen spielen nicht gegeneinander.';

  @override
  String get next => 'Weiter';

  @override
  String get gameSettings => 'Partie-Einstellungen';

  @override
  String get games => 'Partien';

  @override
  String get engineSettingsHint =>
      'Tippe auf das Zahnrad einer Engine, um sie hier einzustellen: Spielstärke, NNUE, weitere Optionen.';

  @override
  String get rounds => 'Runden';

  @override
  String get gamesAtOnce => 'Partien gleichzeitig';

  @override
  String get event => 'Veranstaltung';

  @override
  String get time => 'Zeit';

  @override
  String get timeControl => 'Bedenkzeit';

  @override
  String get timeControlHint => 'Sekunden + Inkrement, z. B. 10+0.1';

  @override
  String get timeMargin => 'Spielraum (ms)';

  @override
  String get openings => 'Eröffnungen';

  @override
  String get openingsFile => 'FEN- / EPD-Datei';

  @override
  String get openingsFileHint => 'Leer = die normale Grundstellung';

  @override
  String get gameVariant => 'Spiel';

  @override
  String get akharaGame => 'Akhara: die 17 Figuren';

  @override
  String get variantHint =>
      'Ein anderes Spiel richten die Regeln von Fairy-Stockfish; UCI-Engines erhalten UCI_Variant (und VariantPath), xboard-Engines „variant NAME“';

  @override
  String get variantFile => 'Variantendatei';

  @override
  String get variantFileHint =>
      'Eine variants.ini; ihre Spiele kommen in die Liste';

  @override
  String get randomOrder => 'Zufällige Reihenfolge';

  @override
  String get randomOrderSubtitle =>
      'Die Eröffnungen einmal nach dem Seed mischen';

  @override
  String get seed => 'Seed';

  @override
  String get seedHint => 'Leer = zufällig';

  @override
  String get adjudication => 'Abbruchwertung';

  @override
  String get adjudicationHint => '0 = aus. Bewertungen in Hundertstel Bauern.';

  @override
  String get drawFromMove => 'Remis ab Zug';

  @override
  String get drawMoves => 'Remis: Züge';

  @override
  String get drawScore => 'Remis: |Bewertung|';

  @override
  String get resignMoves => 'Aufgabe: Züge';

  @override
  String get resignScore => 'Aufgabe: Bewertung';

  @override
  String get maxMoves => 'Höchstzahl Züge';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'Zwei Engines; die Runden sind die Obergrenze';

  @override
  String get sprtGain => 'Zugewinn';

  @override
  String get sprtNoRegression => 'Kein Rückschritt';

  @override
  String get sprtGainHint =>
      'Ist die erste Engine stärker als die zweite? Für eine Änderung, die Spielstärke bringen soll.';

  @override
  String get sprtNoRegressionHint =>
      'Ist die erste Engine nicht schwächer als die zweite? Für eine Korrektur oder Vereinfachung.';

  @override
  String get pgnFile => 'Partien anhängen an';

  @override
  String get pgnFileHint =>
      'Leer = nirgends; Live-Partien kann sie auch speichern';

  @override
  String get tournamentRunning => 'Ein Turnier läuft.';

  @override
  String get problemNoAkhara =>
      'akhara-Programm nicht gefunden: lege den Pfad in den Einstellungen fest.';

  @override
  String get problemTooFewEngines => 'Wähle mindestens zwei Engines.';

  @override
  String get problemSameName => 'Zwei gewählte Engines haben denselben Namen.';

  @override
  String get problemSprtNeedsTwo => 'SPRT braucht genau zwei Engines.';

  @override
  String get problemMixedProtocols =>
      'Alle Engines müssen dasselbe Protokoll sprechen: alle auf UCI oder alle auf xboard stellen.';

  @override
  String get noTournamentYet =>
      'Noch kein Turnier: richte eines unter Turnier ein.';

  @override
  String get statusRunning => 'Läuft';

  @override
  String get statusStarting => 'Startet';

  @override
  String get statusFinished => 'Beendet';

  @override
  String get statusStopped => 'Angehalten';

  @override
  String get statusPaused => 'Pausiert';

  @override
  String get statusFailed => 'Fehlgeschlagen';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total Partien';
  }

  @override
  String seedValue(int seed) {
    return 'Seed $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'Partie $number · Runde $round';
  }

  @override
  String get startPosition => 'Grundstellung';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'Zug $number: $san ($ms ms)';
  }

  @override
  String get standings => 'Tabelle';

  @override
  String get pointsShort => 'Pkt';

  @override
  String get winDrawLossShort => 'S-R-N';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis angenommen';
  }

  @override
  String get finishedGames => 'Gespielte Partien';

  @override
  String get stop => 'Anhalten';

  @override
  String get pauseTournament => 'Pause';

  @override
  String get resumeTournament => 'Fortsetzen';

  @override
  String get savePgn => 'PGN speichern';

  @override
  String get startTournament => 'Starten';

  @override
  String get skipOnboarding => 'Überspringen';

  @override
  String get onboardingTabOverview => 'Überblick';

  @override
  String get onboardingTabPieces => 'Figuren';

  @override
  String get onboardingSectionsLabel => 'Abschnitte';

  @override
  String get onboardingOverviewHighlightsTitle => 'Was dich erwartet';

  @override
  String get onboardingPieceKnightLeaps => 'Springersprünge';

  @override
  String get rulesAtAGlance => 'Regeln auf einen Blick';

  @override
  String get learnAkhara => 'Akhara kennenlernen';

  @override
  String get guideFeaturePieces => '17 Figuren';

  @override
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => 'Live-Tabelle';

  @override
  String get guideOverviewTitle =>
      'Eine Arena, in der Schach-Engines gegeneinander spielen.';

  @override
  String get guideOverviewBody =>
      'Akhara veranstaltet Matches und Turniere zwischen UCI- oder xboard-Engines, auf der Basis von 17 Figuren oder in jeder Variante von Fairy-Stockfish; selbst spielt es nicht. Der Schiedsrichter prüft jeden Zug – Fairy-Stockfish ist eingebaut und richtet jede Variante nach ihren eigenen Regeln –, du verfolgst die Partien live und speicherst sie als PGN.';

  @override
  String get guideHighlightOne =>
      'Füge eine Engine einmal unter Engines hinzu, UCI oder xboard: Akhara liest ihre Optionen und merkt sich deine Einstellungen.';

  @override
  String get guideHighlightTwo =>
      'Richte unter Turnier ein Rundenturnier oder einen Gauntlet ein und drücke Starten.';

  @override
  String get guideHighlightThree =>
      'Verfolge jede Partie unter Live-Partien: Brett, Uhren, Tabelle mit Elo und die PGN zum Speichern.';

  @override
  String get guidePiecesTitle => 'Siebzehn Figuren aus drei einfachen Teilen.';

  @override
  String get guidePiecesBody =>
      'Orthogonal zieht eine Figur gar nicht, einen Schritt (W) oder beliebig weit (R); diagonal gar nicht, einen Schritt (F) oder beliebig weit (B); und sie springt wie ein Springer (N) oder nicht. 3 × 3 × 2 − 1 = 17: König, Dame, Turm, Läufer und Springer und zwölf weitere.';

  @override
  String get guidePieceOrthStep => 'Einen Schritt orthogonal (W)';

  @override
  String get guidePieceOrthSlide => 'Beliebig weit orthogonal (R)';

  @override
  String get guidePieceDiagStep => 'Einen Schritt diagonal (F)';

  @override
  String get guidePieceDiagSlide => 'Beliebig weit diagonal (B)';

  @override
  String get guidePieceKnight => 'Springt wie ein Springer (N)';

  @override
  String get guidePieceRoyal => 'Königlich: darf nie im Schach stehen bleiben';

  @override
  String guidePieceLetter(String letter) {
    return 'FEN-Buchstabe $letter';
  }

  @override
  String get guideStepsAndSlides => 'Schritte und Linien';

  @override
  String get guideRuleOne =>
      'Sonst gelten die Schachregeln: Schach, Matt, Patt und Wiederholung wie gewohnt.';

  @override
  String get guideRuleTwo =>
      'Eine Seite, die nicht mit der orthodoxen Armee beginnt, spielt nach Variantenregeln: keine Rochade, Bauern verwandeln sich auch in A, C und M, und jeder Bauer darf einmal von jeder Reihe aus einen Doppelschritt machen.';

  @override
  String get guideRuleThree =>
      'Bauern verwandeln sich nie in die neun neuen Figuren; stehen sie auf dem Brett, gelten die 50-Züge-Regel und die Regel vom ungenügenden Material nicht.';

  @override
  String get guideEnginesTitle =>
      'Einmal hinzufügen, in jedem Turnier verwenden.';

  @override
  String get guideEnginesBody =>
      'Eine Engine ist ein Programm, das UCI oder xboard spricht. Akhara startet sie als eigenen Prozess, liest ihre Optionen, sendet die von dir geänderten und ersetzt sie, wenn sie ausfällt.';

  @override
  String get guideEnginesStepsTitle => 'Eine Engine hinzufügen';

  @override
  String get guideEnginesStepOne =>
      'Drücke Engine hinzufügen und wähle die Programmdatei der Engine: Akhara ermittelt Protokoll (UCI oder xboard), Namen und Optionen selbst. Braucht sie Argumente, ergänze sie im Befehl.';

  @override
  String get guideEnginesStepTwo =>
      'Die Optionen (UCI option, xboard feature option) erscheinen darunter, und die von dir geänderten sind mit * markiert. Optionen erneut lesen fragt die Engine noch einmal.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish lernt die 17 Figuren aus einer Variantendatei: setze VariantPath auf akhara17.ini und UCI_Variant auf akhara17sides und lies die Optionen erneut. Über xboard: VariantPath ebenso und Variante auf akhara17sides.';

  @override
  String get guideEnginesStepFour =>
      'Eine Engine kann eine eigene Bedenkzeit haben, für jede Partie neu starten oder mit ausgeschaltetem NNUE unter eigenem Namen spielen.';

  @override
  String get guideTournamentTitle => 'Ein Turnier in zwei Schritten.';

  @override
  String get guideTournamentBody =>
      'Zuerst das Format und die spielenden Engines, dann die Partie-Einstellungen. Starten wird golden, sobald alles bereit ist.';

  @override
  String get guideTournamentEnginesTitle => 'Format und Engines';

  @override
  String get guideTournamentEnginesOne =>
      'Rundenturnier: jede Engine spielt gegen jede. Gauntlet: die erste Engine spielt gegen jede der anderen.';

  @override
  String get guideTournamentEnginesTwo =>
      'Tippe auf eine Engine, um sie aufzunehmen oder herauszunehmen. Das Zahnrad öffnet ihre Einstellungen neben der Liste; die Kopier-Taste fügt eine zweite mit anderen Einstellungen hinzu, etwa ohne NNUE.';

  @override
  String get guideTournamentGamesGame =>
      'Spiel: die Basis von 17 Figuren oder jede Variante von Fairy-Stockfish, eingebaut oder aus einer variants.ini. Fairy-Stockfish richtet sie nach ihren Regeln, und die Engines erfahren das Spiel: UCI_Variant und VariantPath oder variant bei xboard.';

  @override
  String get guideTournamentGamesOne =>
      'Runden und wie viele Partien gleichzeitig laufen.';

  @override
  String get guideTournamentGamesTwo =>
      'Bedenkzeit in Sekunden + Inkrement, z. B. 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Eröffnungen: die eingebauten, die Aufstellungen der 17 Figuren oder eine FEN- oder EPD-Datei, der Reihe nach oder nach dem Seed gemischt.';

  @override
  String get guideTournamentGamesFour =>
      'Die Abschätzung beendet klare Partien früher: Remis oder Aufgabe, sobald die Bewertungen eine Anzahl Züge lang übereinstimmen.';

  @override
  String get guideTournamentGamesFive =>
      'SPRT mit zwei Engines beendet das Match, sobald der Test entschieden hat.';

  @override
  String get guideLiveTitle => 'Verfolge jede Partie, während sie läuft.';

  @override
  String get guideLiveBody =>
      'Live-Partien zeigt das laufende Turnier: das Brett der gewählten Partie, beide Uhren, die Züge und die Tabelle, wie sie sich ändert.';

  @override
  String get guideLiveResultsTitle => 'Tabelle und Ergebnisse';

  @override
  String get guideLiveResultsOne =>
      'Die Tabelle zeigt Punkte, Siege-Remis-Niederlagen und Elo mit Fehler; bei SPRT zeigt ein Balken, wie weit der Test ist.';

  @override
  String get guideLiveResultsTwo =>
      'Beendete Partien sammeln sich in einer Tabelle; tippe eine an, um sie auf dem Brett nachzuspielen.';

  @override
  String get guideLiveResultsThree =>
      'Pause hält das Turnier an, Anhalten beendet es; PGN speichern sichert die beendeten Partien.';

  @override
  String get guideLiveKeysTitle => 'Tastatur';

  @override
  String get guideLiveKeysOne =>
      '← und → gehen durch die Züge; Pos1 und Ende springen zum Anfang und zum letzten Zug.';

  @override
  String get guideLiveKeysTwo =>
      'Die Leertaste hält das Brett beim aktuellen Zug an oder folgt der Partie wieder.';

  @override
  String get engineProtocol => 'Protokoll';

  @override
  String get engineVariant => 'Variante';

  @override
  String get engineVariantHint =>
      'xboard: vor jeder Partie als „variant NAME“ gesendet';

  @override
  String get onboardingTabProtocols => 'Protokolle';

  @override
  String get guideProtocolsTitle =>
      'Die Befehle zwischen Akhara und einer Engine.';

  @override
  String get guideProtocolsBody =>
      'Jede Engine spricht UCI oder xboard (CECP), wie unter Protokoll eingestellt; Züge gehen in beide Richtungen in Koordinaten (e2e4, e7e8q, e1g1). Alle Befehle beider Protokolle: ein gefüllter Punkt heißt, Akhara nutzt ihn, ein leerer, nicht.';

  @override
  String get guideTermsTab => 'Begriffe';

  @override
  String get guideTermsTitle =>
      'Die Wörter der Engine-Matches, einfach erklärt.';

  @override
  String get guideTermsBody =>
      'Was die Einstellungen, die Tabelle und der Testbalken bedeuten und nach welchen Schachregeln eine Partie endet.';

  @override
  String get termSprt =>
      'Sequenzieller Quotiententest: ein Match zweier Engines, das endet, sobald das Ergebnis klar ist, statt nach einer festen Zahl von Partien.';

  @override
  String get termHypotheses =>
      'Die zwei Antworten, zwischen denen der Test wählt. H0: Die erste Engine ist nur um elo0 stärker als die zweite; H1: um elo1.';

  @override
  String get termBounds =>
      'Die Grenzen in Elo für die erste Engine. [0, 5] fragt, ob eine neue Version stärker ist; [-5, 0], ob sie nicht schwächer ist. Je enger die Grenzen, desto mehr Partien sind nötig.';

  @override
  String get termErrors =>
      'Die zugelassenen Wahrscheinlichkeiten eines falschen Urteils: alpha, H1 anzunehmen, obwohl H0 stimmt; beta, H0 anzunehmen, obwohl H1 stimmt. 0.05 sind 5 %.';

  @override
  String get termLlr =>
      'Logarithmisches Likelihood-Verhältnis: wie stark die Partien für H1 und gegen H0 sprechen. An der oberen Grenze wird H1 angenommen, an der unteren H0; bei alpha und beta von 0.05 liegen sie bei ±2.94. Der Balken unter Live-Partien zeigt es.';

  @override
  String get termRounds =>
      'Beim SPRT die längste Dauer des Matches. Sind sie vor Erreichen einer Grenze zu Ende, gibt es kein Urteil.';

  @override
  String get termElo =>
      'Unterschied der Spielstärke, aus dem Ergebnis berechnet: 0 sind ausgeglichene 50 %, +100 etwa 64 %, +200 etwa 76 %. In der Tabelle gegenüber den Gegnern der Engine in diesem Turnier.';

  @override
  String get termMargin =>
      'Der Fehler der Elo bei 95 % Konfidenz. Solange er größer ist als die Elo selbst, zeigt das Ergebnis noch nicht, wer stärker ist.';

  @override
  String get termWdl =>
      'Siege, Remis und Niederlagen. Ein Sieg zählt 1 Punkt, ein Remis ½.';

  @override
  String get termLos =>
      'Überlegenheitswahrscheinlichkeit: die Chance, dass die Engine stärker ist als ihre Gegner, nach Siegen und Niederlagen. Die Kommandozeile von akhara gibt sie aus.';

  @override
  String get termTimeControl =>
      'Die Zeit jeder Engine. 10+0.1 heißt 10 Sekunden für die Partie und 0.1 mehr für jeden Zug.';

  @override
  String get termTimeMargin =>
      'Wie weit eine Engine ihre Uhr überziehen darf, bevor sie durch Zeit verliert.';

  @override
  String get termOpenings =>
      'Stellungen, mit denen die Partien beginnen, damit sie sich unterscheiden. Jede wird zweimal mit vertauschten Farben gespielt, sodass keine Engine davon profitiert.';

  @override
  String get termAdjudication =>
      'Vorzeitiges Ende einer Partie nach den Bewertungen der Engines: Remis, wenn beide Ausgleich sehen, Verlust für die, die ihre Stellung als verloren ansieht.';

  @override
  String get termCp =>
      'Centipawn, ein Hundertstel Bauer: Eine Bewertung von 150 ist ein Vorteil von anderthalb Bauern.';

  @override
  String get termNnue =>
      'Ein kleines neuronales Netz, mit dem eine Engine Stellungen auf dem Prozessor bewertet. Ohne es nutzt sie ihre von Hand geschriebene Bewertung, falls sie eine hat.';

  @override
  String get termDepthName => 'Tiefe';

  @override
  String get termDepth =>
      'Wie viele Halbzüge die Engine vorausgerechnet hat. Ein Halbzug ist der Zug einer Seite.';

  @override
  String get termFen =>
      'Eine Stellung in einer Textzeile: die Figuren, wer am Zug ist, Rochaderechte. EPD ist dasselbe mit Anmerkungen, für Listen von Eröffnungen.';

  @override
  String get termPgn =>
      'Textformat für Partien: Spieler, Ergebnis und Züge. Jedes Schachprogramm liest es.';

  @override
  String get termsChessTitle => 'Schachregeln';

  @override
  String get termStalemateName => 'Patt';

  @override
  String get termStalemate =>
      'Die Seite am Zug hat keinen legalen Zug und steht nicht im Schach: Remis.';

  @override
  String get termRepetitionName => 'Dreifache Stellungswiederholung';

  @override
  String get termRepetition =>
      'Dieselbe Stellung entsteht zum dritten Mal: Remis.';

  @override
  String get termFiftyName => '50-Züge-Regel';

  @override
  String get termFifty =>
      'Fünfzig Züge jeder Seite ohne Schlagen und ohne Bauernzug: Remis.';

  @override
  String get termMaterialName => 'Ungenügendes Material';

  @override
  String get termMaterial =>
      'Keine Seite hat noch genug Figuren zum Mattsetzen, etwa König gegen König: Remis.';

  @override
  String get termPromotionName => 'Umwandlung';

  @override
  String get termPromotion =>
      'Ein Bauer, der die letzte Reihe erreicht, wird zu einer anderen Figur.';

  @override
  String get termCastlingName => 'Rochade';

  @override
  String get termCastling =>
      'König und Turm ziehen zusammen, wenn beide noch nicht gezogen haben, nichts zwischen ihnen steht und der König nicht durch ein Schach zieht.';

  @override
  String get termEnPassantName => 'En passant';

  @override
  String get termEnPassant =>
      'Ein Bauer, der gerade einen Doppelschritt gemacht hat, kann geschlagen werden, als wäre er nur ein Feld gezogen, aber nur im unmittelbar nächsten Zug.';

  @override
  String get protoUciToEngine => 'UCI: an die Engine';

  @override
  String get protoUciFromEngine => 'UCI: von der Engine';

  @override
  String get protoXboardToEngine => 'xboard: an die Engine';

  @override
  String get protoXboardFromEngine => 'xboard: von der Engine';

  @override
  String get protoXboardFeatures => 'xboard: Features';

  @override
  String get protoUci1 =>
      'auf UCI umschalten; die Engine antwortet mit id, option und uciok';

  @override
  String get protoUci2 => 'zusätzliche Ausgaben der Engine';

  @override
  String get protoUci3 => 'warten, bis die Engine bereit ist (readyok)';

  @override
  String get protoUci4 => 'eine Option setzen; Akhara sendet die geänderten';

  @override
  String get protoUci5 => 'eine kopiergeschützte Engine registrieren';

  @override
  String get protoUci6 => 'die nächste Stellung stammt aus einer neuen Partie';

  @override
  String get protoUci7 =>
      'die Stellung; Akhara sendet fen und alle Züge seit dem Start';

  @override
  String get protoUci8 =>
      'Suche mit beiden Uhren und Inkrementen in Millisekunden';

  @override
  String get protoUci9 => 'Züge bis zur nächsten Zeitkontrolle';

  @override
  String get protoUci10 =>
      'Suche bis zu einer Tiefe, Knotenzahl oder einem Matt';

  @override
  String get protoUci11 => 'genau so lange suchen';

  @override
  String get protoUci12 => 'suchen bis stop';

  @override
  String get protoUci13 => 'nur diese Züge untersuchen';

  @override
  String get protoUci14 => 'in der Zeit des Gegners denken';

  @override
  String get protoUci15 => 'die Suche jetzt beenden';

  @override
  String get protoUci16 => 'der Gegner zog den erwarteten Zug';

  @override
  String get protoUci17 =>
      'beenden; Akhara stoppt den Prozess eine halbe Sekunde später';

  @override
  String get protoUci18 => 'Name und Autor der Engine';

  @override
  String get protoUci19 => 'Ende des Handshakes';

  @override
  String get protoUci20 => 'Antwort auf isready';

  @override
  String get protoUci21 =>
      'eine Option: check, spin, combo, string oder button';

  @override
  String get protoUci22 => 'der Zug; der Schiedsrichter prüft ihn';

  @override
  String get protoUci23 => 'die erwartete Antwort; ignoriert';

  @override
  String get protoUci24 =>
      'die Bewertung; die letzte vor dem Zug zählt für die Adjudikation';

  @override
  String get protoUci25 => 'kennzeichnet die Bewertung als Schranke; ignoriert';

  @override
  String get protoUci26 => 'Suchtiefe';

  @override
  String get protoUci27 => 'Zeit, Knoten und Geschwindigkeit';

  @override
  String get protoUci28 => 'die Hauptvariante(n)';

  @override
  String get protoUci29 => 'der gerade untersuchte Zug';

  @override
  String get protoUci30 => 'Hash-Auslastung, Tablebase-Treffer, CPU-Last';

  @override
  String get protoUci31 => 'freier Text';

  @override
  String get protoUci32 => 'Widerlegungen und untersuchte Linien';

  @override
  String get protoUci33 => 'Status von Kopierschutz und Registrierung';

  @override
  String get protoXb1 => 'in den xboard-Modus schalten';

  @override
  String get protoXb2 =>
      'Protokollversion; Akhara sendet 2 und wartet 2 s auf features; keine: Version 1';

  @override
  String get protoXb3 => 'Antwort auf ein feature; Akhara akzeptiert jedes';

  @override
  String get protoXb4 => 'neue Partie aus der Startstellung';

  @override
  String get protoXb5 => 'diese Variante spielen';

  @override
  String get protoXb6 =>
      'gegebene Züge ausführen, nicht denken; Akhara hält eine Engine der Version 2 hier';

  @override
  String get protoXb7 => 'für die Seite am Zug denken und ziehen';

  @override
  String get protoXb8 => 'die andere Seite spielen und warten';

  @override
  String get protoXb9 =>
      'Protokoll 1: Seite am Zug und Seite der Engine setzen';

  @override
  String get protoXb10 => 'Bedenkzeit; Akhara sendet level 0 MIN:SS INC';

  @override
  String get protoXb11 => 'feste Sekunden pro Zug / feste Tiefe';

  @override
  String get protoXb12 => 'Zeit in Knoten zählen';

  @override
  String get protoXb13 => 'eigene und gegnerische Uhr in Hundertstelsekunden';

  @override
  String get protoXb14 => 'der Zug des Gegners; SAN nach san=1';

  @override
  String get protoXb15 => 'sofort ziehen';

  @override
  String get protoXb16 => 'auf pong N warten';

  @override
  String get protoXb17 => 'der Gegner bietet Remis an';

  @override
  String get protoXb18 => 'die Partie ist beendet';

  @override
  String get protoXb19 =>
      'die Stellung setzen; Akhara sendet sie, wenn der Start nicht orthodox ist';

  @override
  String get protoXb20 => 'Protokoll 1: eine Stellung Stück für Stück aufbauen';

  @override
  String get protoXb21 => 'ein Tipp / die Buchzüge';

  @override
  String get protoXb22 => 'einen / zwei Züge zurücknehmen';

  @override
  String get protoXb23 => 'Pondern an / aus; Akhara sendet easy';

  @override
  String get protoXb24 => 'Denkausgabe an / aus; Akhara sendet post';

  @override
  String get protoXb25 => 'Analysemodus und ihn verlassen';

  @override
  String get protoXb26 => 'über den Gegner und den Schachserver';

  @override
  String get protoXb27 => 'anhalten und fortsetzen';

  @override
  String get protoXb28 => 'Speicher, Threads, Endspieltabellen';

  @override
  String get protoXb29 =>
      'eine Option setzen; Akhara sendet die geänderten, ein Kästchen als 1 oder 0';

  @override
  String get protoXb30 => 'Extras für Analyse und Brettmarkierung';

  @override
  String get protoXb31 => 'beenden';

  @override
  String get protoXb32 => 'die Features der Engine; siehe unten';

  @override
  String get protoXb33 =>
      'der Zug: Koordinaten, O-O oder SAN; Akhara übersetzt ihn';

  @override
  String get protoXb34 =>
      'Denkausgabe: Bewertung in Centipawns, 100000+N ist Matt in N';

  @override
  String get protoXb35 => 'Antwort auf ping';

  @override
  String get protoXb36 => 'die Engine gibt auf und verliert';

  @override
  String get protoXb37 =>
      'ein Ergebnisanspruch; statt eines Zuges verliert er als falscher Anspruch';

  @override
  String get protoXb38 => 'bietet Remis an; ignoriert';

  @override
  String get protoXb39 =>
      'die Engine lehnt einen vom Schiedsrichter akzeptierten Zug ab; sie verliert';

  @override
  String get protoXb40 => 'ein Befehl, den die Engine nicht kennt; ignoriert';

  @override
  String get protoXb41 => 'Antwort auf hint';

  @override
  String get protoXb42 => 'Meldungen und Fragen an den Nutzer';

  @override
  String get protoXb43 => 'Nachrichten auf einem Schachserver';

  @override
  String get protoXb44 => 'Brettmarkierungen und Variantenaufbau für die GUI';

  @override
  String get protoXb45 => '1: die Engine beantwortet ping';

  @override
  String get protoXb46 => '1: setboard statt edit';

  @override
  String get protoXb47 => '1: Züge kommen als usermove MOVE';

  @override
  String get protoXb48 => '1: Züge in beide Richtungen in SAN';

  @override
  String get protoXb49 => 'Name der Engine';

  @override
  String get protoXb50 => 'eine Option, z. B. Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: ein neuer Prozess für jede Partie';

  @override
  String get protoXb52 => '0: länger warten, 1: Features vollständig';

  @override
  String get protoXb53 => '0: kein time und otim; Akhara sendet sie trotzdem';

  @override
  String get protoXb54 => 'welche dieser Befehle die Engine kennt';

  @override
  String get protoXb55 => 'ob sie white/black, ics und name will';

  @override
  String get protoXb56 => 'Signale, die die Engine erwartet';

  @override
  String get protoXb57 => 'die Varianten, die die Engine spielt';

  @override
  String get protoXb58 => 'welche dieser Einstellungen die Engine annimmt';

  @override
  String get protoXb59 => 'ob die Engine diese Extras kennt';

  @override
  String get evalWhiteBetter => 'Weiß steht besser';

  @override
  String get evalBlackBetter => 'Schwarz steht besser';

  @override
  String get evalLevel => 'Ausgeglichen';

  @override
  String evalDepth(int depth) {
    return 'Tiefe $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get about => 'Über';

  @override
  String get aboutLicenseTitle => 'Lizenz';

  @override
  String get aboutLicenseBody =>
      'Akhara ist freie Software unter der GNU General Public License, Version 3. Sie dürfen sie nutzen, untersuchen, weitergeben und verändern; Kopien und veränderte Fassungen bleiben unter derselben Lizenz. Es gibt keine Gewährleistung.';

  @override
  String get thirdPartyLicenses => 'Lizenzen von Drittanbietern';

  @override
  String get contributors => 'Mitwirkende';

  @override
  String get contributorAuthor => 'Autor';

  @override
  String get contributorNotation =>
      'die FEN-Schreibweise für ungezogene Bauern und Umwandlungen';

  @override
  String get contributorFairyStockfish =>
      'Fairy-Stockfish, im Schiedsrichter eingebaut';

  @override
  String get contributorConsultant => 'Berater';

  @override
  String get reportProblem => 'Ein Problem melden';

  @override
  String reportProblemBody(String address) {
    return 'Schreib an $address: was du getan hast, was passiert ist und was du erwartet hast. Wenn es in einer Partie geschah, schick auch ihr PGN: „Mit PGN schreiben“ fügt die Partien des letzten Turniers in den Brief ein, oder hänge die mit „PGN speichern“ gesicherte Datei an.';
  }

  @override
  String get writeLetter => 'Brief schreiben';

  @override
  String get writeLetterWithPgn => 'Mit PGN schreiben';

  @override
  String get mailBodyTemplate =>
      'Was ich getan habe:\n\nWas passiert ist:\n\nWas ich erwartet habe:\n';

  @override
  String get mailPgnInClipboard =>
      'Das PGN ist zu lang für den Brief: Es liegt in der Zwischenablage, füge es unter „PGN:“ ein.';

  @override
  String mailNoClient(String address) {
    return 'Keine Mail-App geöffnet: Die Adresse $address liegt in der Zwischenablage.';
  }

  @override
  String get endCheckmate => 'Schachmatt';

  @override
  String endResignAdjudicated(String engine) {
    return 'Abbruchwertung: $engine meldete eine verlorene Stellung';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine machte einen regelwidrigen Zug: $move';
  }

  @override
  String endTime(String engine) {
    return '$engine hat die Zeit überschritten';
  }

  @override
  String endFailure(String engine) {
    return '$engine funktioniert nicht mehr';
  }

  @override
  String endResigned(String engine) {
    return '$engine gab auf';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine beanspruchte ein Ergebnis, das die Regeln nicht hergeben: $claim';
  }

  @override
  String get endVariantRule => 'Eigene Regel des Spiels';

  @override
  String get causeFirstMove =>
      'Fehler schon beim ersten Zug: Die Engine kennt dieses Spiel oder diese Startstellung vermutlich nicht.';

  @override
  String get causeIllegal =>
      'Meist eine Einstellung, die nicht zu diesem Spiel passt, oder ein Fehler in der Engine.';

  @override
  String get causeTime =>
      'Kommt sie nur wenige Millisekunden zu spät, erhöhe den Zeitspielraum.';

  @override
  String get causeFailure => 'Prüfe den Befehl der Engine und ihre Dateien.';

  @override
  String get causeFalseClaim =>
      'Die Engine legt die Regeln dieses Spiels anders aus als Akhara.';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine führt $game nicht unter den Spielen auf, die sie spielt.';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine ist auf $value eingestellt, nicht auf $game: Prüfe die Variante in ihren Einstellungen.';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine kennt die Chess960-Rochade nicht (keine Option UCI_Chess960).';
  }

  @override
  String warnFailures(String ending) {
    return 'Zweiter Ausfall in Folge: $ending.';
  }

  @override
  String get warnHeld => 'Turnier fortsetzen oder anhalten?';

  @override
  String get tryIt => 'Ausprobieren';

  @override
  String get mode => 'Modus';

  @override
  String get modeQuick => 'Schnelles Match';

  @override
  String get modeExact => 'Genauer Vergleich';

  @override
  String get modeNewVersion => 'Neue Version';

  @override
  String get modeQuickHint =>
      'Vier Partien je Engine-Paar, eine nach der anderen: sehen, wer besser spielt.';

  @override
  String get modeExactHint =>
      '200 Partien je Paar: der Unterschied in der Spielstärke auf etwa ±40 Elo genau.';

  @override
  String get modeNewVersionHint =>
      'Zwei Engines, die neue Version zuerst: Das Match endet von selbst, sobald die Antwort klar ist.';

  @override
  String get modeOwnHint =>
      'Eigene Einstellungen. Ein Modus ersetzt Runden, Abbruchwertung und SPRT.';

  @override
  String get advanced => 'Erweitert';

  @override
  String get advancedHint => 'Abbruchwertung, SPRT, Zeitspielraum, PGN-Datei';

  @override
  String get openingsBuiltIn => 'Eingebaute Eröffnungen';

  @override
  String get openingsPieces17 => 'Aufstellungen der 17 Figuren';

  @override
  String get openingsHint =>
      'Jede Eröffnung wird zweimal mit vertauschten Farben gespielt. Ohne Eröffnungen wiederholen Engines oft dieselbe Partie.';

  @override
  String get openingsNone =>
      'Für dieses Spiel gibt es keine eingebauten Eröffnungen. Ohne Datei wiederholen Engines oft dieselbe Partie.';

  @override
  String get problemEngineTimeControl =>
      'Die eigene Bedenkzeit einer Engine ist falsch: Sekunden + Inkrement, mit Punkt, z. B. 10+0.1.';

  @override
  String get problemTimeControl =>
      'Bedenkzeit: Sekunden + Inkrement, mit Punkt, z. B. 10+0.1.';

  @override
  String get problemSeed =>
      'Seed: eine ganze Zahl mit bis zu 19 Ziffern oder leer.';

  @override
  String get problemOpeningsFile =>
      'Eröffnungen: Wähle eine vorhandene Datei oder andere Eröffnungen.';

  @override
  String get problemSprtBounds =>
      'SPRT: elo0 muss kleiner als elo1 sein, alpha und beta zwischen 0 und 0.5.';

  @override
  String estimate(String games, String time) {
    return 'Partien: $games · etwa $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return 'Partien: bis zu $games · höchstens etwa $time';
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
    return '$n h';
  }

  @override
  String durationDays(String n) {
    return '$n T.';
  }

  @override
  String get history => 'Verlauf';

  @override
  String get historyEmpty =>
      'Noch keine Turniere. Jedes Turnier wird ab der ersten beendeten Partie hier aufbewahrt.';

  @override
  String get historyError => 'Das Turnier konnte nicht gespeichert werden';

  @override
  String get removeTournamentTitle => 'Turnier löschen?';

  @override
  String removeTournamentMessage(String date) {
    return 'Das Turnier vom $date und seine Partien werden gelöscht.';
  }

  @override
  String get statusInterrupted => 'Unterbrochen';

  @override
  String get guideLiveResultsFour =>
      'Der Verlauf im Hauptmenü bewahrt jedes Turnier mit Tabelle, Einstellungen und Partien auf, auch wenn die App geschlossen ist.';

  @override
  String get limitClock => 'Uhr';

  @override
  String get limitNodes => 'Knoten pro Zug';

  @override
  String get limitNodesHint =>
      'Ohne Uhr: Jede Engine durchsucht pro Zug so viele Stellungen; die Ergebnisse hängen nicht von der Auslastung des Computers ab. Nur UCI-Engines.';

  @override
  String nodesValue(String nodes) {
    return '$nodes Knoten pro Zug';
  }

  @override
  String estimateGames(String games) {
    return 'Partien: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return 'Partien: bis zu $games';
  }

  @override
  String get problemNodesNeedUci =>
      'Knoten pro Zug brauchen UCI-Engines: xboard kennt diese Grenze nicht. Wähle eine Uhr.';

  @override
  String warnPgnUnwritten(String file) {
    return '$file kann nicht geschrieben werden: Ist der Datenträger voll? Die Partien bleiben erhalten und werden geschrieben, sobald es geht.';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file ist unvollständig: Die letzten Partien konnten nicht geschrieben werden. Speichere die PGN mit der Schaltfläche unten oder im Verlauf.';
  }
}
