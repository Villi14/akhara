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
      'Sekunden + Inkrement; leer = die des Turniers';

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
}
