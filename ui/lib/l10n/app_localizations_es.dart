// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get boardSection => 'Tablero';

  @override
  String get cancel => 'Cancelar';

  @override
  String get classic => 'Clásico';

  @override
  String get contrast => 'Contraste';

  @override
  String get cream => 'Crema';

  @override
  String get docs => 'Documentación';

  @override
  String get emerald => 'Esmeralda';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystemDefault => 'Idioma del sistema';

  @override
  String get lavender => 'Lavanda';

  @override
  String get mahogany => 'Caoba';

  @override
  String get mainMenuGames => 'Partidas';

  @override
  String get midnight => 'Medianoche';

  @override
  String get mint => 'Menta';

  @override
  String get mist => 'Niebla';

  @override
  String get moveHistoryTitle => 'Historial de jugadas';

  @override
  String get moveListEmpty => 'Aquí aparecerán las jugadas';

  @override
  String get ocean => 'Océano';

  @override
  String get options => 'Opciones';

  @override
  String get paper => 'Papel';

  @override
  String get quickSelect => 'Selección rápida';

  @override
  String get reset => 'Restablecer';

  @override
  String get resetAllSettings => 'Restablecer todos los ajustes';

  @override
  String get resetSettingsMessage =>
      '¿Seguro que quieres restablecer todos los ajustes a sus valores predeterminados?';

  @override
  String get resetSettingsTitle => '¿Restablecer los ajustes?';

  @override
  String get rosewood => 'Palisandro';

  @override
  String get settings => 'Ajustes';

  @override
  String get sky => 'Cielo';

  @override
  String get slate => 'Pizarra';

  @override
  String get uiSection => 'Interfaz';

  @override
  String get walnut => 'Nogal';

  @override
  String get wood => 'Roble';

  @override
  String get engines => 'Motores';

  @override
  String get engine => 'Motor';

  @override
  String get tournament => 'Torneo';

  @override
  String get liveGames => 'Partidas en vivo';

  @override
  String get addEngine => 'Añadir motor';

  @override
  String get noEnginesYet =>
      'Aún no hay motores: añade uno con «Añadir motor».';

  @override
  String get selectEngineHint => 'Elige un motor a la izquierda para editarlo.';

  @override
  String get noCommand => 'sin comando';

  @override
  String get engineName => 'Nombre';

  @override
  String get engineCommand => 'Comando (programa y argumentos)';

  @override
  String get engineDirectory => 'Carpeta de trabajo';

  @override
  String get engineOwnTimeControl => 'Control de tiempo propio';

  @override
  String get engineOwnTimeControlHint =>
      'Segundos + incremento; vacío = el del torneo';

  @override
  String get engineRestart => 'Proceso nuevo en cada partida';

  @override
  String get engineRestartSubtitle =>
      'Iniciar el motor de nuevo en cada partida';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'Activado';

  @override
  String nnueOffSubtitle(String name) {
    return 'Desactivado: juega como «$name»';
  }

  @override
  String get readOptions => 'Leer las opciones del motor';

  @override
  String get readOptionsAgain => 'Volver a leer las opciones';

  @override
  String get readingOptions => 'Leyendo opciones…';

  @override
  String get uciOptions => 'Opciones UCI';

  @override
  String get uciOptionsHint =>
      'Las opciones cambiadas (*) se envían al motor. Tras cambiar VariantPath, vuelve a leer las opciones.';

  @override
  String get remove => 'Quitar';

  @override
  String get removeEngineTitle => '¿Quitar el motor?';

  @override
  String removeEngineMessage(String name) {
    return '$name se quitará de la lista y del torneo.';
  }

  @override
  String get choose => 'Elegir…';

  @override
  String get akharaBinary => 'Programa akhara';

  @override
  String get akharaBinaryAutomatic => 'Vacío = se busca automáticamente';

  @override
  String akharaUsing(String path) {
    return 'Usando $path';
  }

  @override
  String get akharaNotFound => 'No encontrado: elige el programa akhara';

  @override
  String get playingEngines => 'Motores en orden de juego';

  @override
  String get playingEnginesHint =>
      'Toca un motor para añadirlo o quitarlo. El engranaje abre sus ajustes; el botón de copiar añade otro para configurarlo distinto.';

  @override
  String get noEnginesForTournament =>
      'Aún no hay motores: añádelos en Motores.';

  @override
  String ownTimeControlValue(String tc) {
    return 'Control de tiempo propio $tc';
  }

  @override
  String get format => 'Formato';

  @override
  String get roundRobin => 'Todos contra todos';

  @override
  String get gauntlet => 'Gauntlet';

  @override
  String get roundRobinHint => 'Cada motor juega contra todos los demás.';

  @override
  String get gauntletHint =>
      'El primer motor juega contra cada uno de los demás; los demás no juegan entre sí.';

  @override
  String get next => 'Siguiente';

  @override
  String get gameSettings => 'Ajustes de partida';

  @override
  String get games => 'Partidas';

  @override
  String get engineSettingsHint =>
      'Toca el engranaje de un motor para configurarlo aquí: fuerza, NNUE, otras opciones.';

  @override
  String get rounds => 'Rondas';

  @override
  String get gamesAtOnce => 'Partidas a la vez';

  @override
  String get event => 'Evento';

  @override
  String get time => 'Tiempo';

  @override
  String get timeControl => 'Control de tiempo';

  @override
  String get timeControlHint => 'Segundos + incremento, p. ej. 10+0.1';

  @override
  String get timeMargin => 'Margen (ms)';

  @override
  String get openings => 'Aperturas';

  @override
  String get openingsFile => 'Archivo FEN / EPD';

  @override
  String get openingsFileHint => 'Vacío = la posición inicial ortodoxa';

  @override
  String get randomOrder => 'Orden aleatorio';

  @override
  String get randomOrderSubtitle =>
      'Barajar las aperturas una vez, según la semilla';

  @override
  String get seed => 'Semilla';

  @override
  String get seedHint => 'Vacío = aleatoria';

  @override
  String get adjudication => 'Adjudicación';

  @override
  String get adjudicationHint =>
      '0 = desactivado. Evaluaciones en centésimas de peón.';

  @override
  String get drawFromMove => 'Tablas desde la jugada';

  @override
  String get drawMoves => 'Tablas: jugadas';

  @override
  String get drawScore => 'Tablas: |evaluación|';

  @override
  String get resignMoves => 'Abandono: jugadas';

  @override
  String get resignScore => 'Abandono: evaluación';

  @override
  String get maxMoves => 'Máximo de jugadas';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'Dos motores; las rondas son el límite superior';

  @override
  String get pgnFile => 'Añadir partidas a';

  @override
  String get pgnFileHint =>
      'Vacío = ninguno; Partidas en vivo también puede guardarlas';

  @override
  String get tournamentRunning => 'Hay un torneo en curso.';

  @override
  String get problemNoAkhara =>
      'No se encontró el programa akhara: indica su ruta en Ajustes.';

  @override
  String get problemTooFewEngines => 'Elige al menos dos motores.';

  @override
  String get problemSameName => 'Dos motores elegidos tienen el mismo nombre.';

  @override
  String get problemSprtNeedsTwo => 'El SPRT necesita exactamente dos motores.';

  @override
  String get noTournamentYet => 'Aún no hay torneo: prepáralo en Torneo.';

  @override
  String get statusRunning => 'En curso';

  @override
  String get statusStarting => 'Iniciando';

  @override
  String get statusFinished => 'Terminado';

  @override
  String get statusStopped => 'Detenido';

  @override
  String get statusPaused => 'En pausa';

  @override
  String get statusFailed => 'Falló';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total partidas';
  }

  @override
  String seedValue(int seed) {
    return 'Semilla $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'Partida $number · ronda $round';
  }

  @override
  String get startPosition => 'Posición inicial';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'Jugada $number: $san ($ms ms)';
  }

  @override
  String get standings => 'Clasificación';

  @override
  String get pointsShort => 'Pts';

  @override
  String get winDrawLossShort => 'G-T-P';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis aceptada';
  }

  @override
  String get finishedGames => 'Partidas jugadas';

  @override
  String get stop => 'Detener';

  @override
  String get pauseTournament => 'Pausa';

  @override
  String get resumeTournament => 'Reanudar';

  @override
  String get savePgn => 'Guardar PGN';

  @override
  String get startTournament => 'Iniciar';
}
