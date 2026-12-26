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
  String get piecesSection => 'Piezas';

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
      'Segundos + incremento; vacío = el del torneo · nodes=100000';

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
  String get gameVariant => 'Juego';

  @override
  String get akharaGame => 'Akhara: las 17 piezas';

  @override
  String get variantHint =>
      'Otro juego lo arbitran las reglas de Fairy-Stockfish; los motores UCI reciben UCI_Variant (y VariantPath), los xboard «variant NAME»';

  @override
  String get variantFile => 'Archivo de variantes';

  @override
  String get variantFileHint =>
      'Un variants.ini; sus juegos se añaden a la lista';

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
  String get sprtGain => 'Mejora';

  @override
  String get sprtNoRegression => 'Sin regresión';

  @override
  String get sprtGainHint =>
      '¿Es el primer motor más fuerte que el segundo? Para un cambio que debe sumar fuerza.';

  @override
  String get sprtNoRegressionHint =>
      '¿El primer motor no es más débil que el segundo? Para una corrección o una simplificación.';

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
  String get problemMixedProtocols =>
      'Todos los motores deben hablar el mismo protocolo: todos en UCI o todos en xboard.';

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

  @override
  String get skipOnboarding => 'Omitir';

  @override
  String get onboardingTabOverview => 'Resumen';

  @override
  String get onboardingTabPieces => 'Piezas';

  @override
  String get onboardingSectionsLabel => 'Secciones';

  @override
  String get onboardingOverviewHighlightsTitle => 'Qué esperar';

  @override
  String get onboardingPieceKnightLeaps => 'Saltos de caballo';

  @override
  String get rulesAtAGlance => 'Las reglas de un vistazo';

  @override
  String get learnAkhara => 'Conoce Akhara';

  @override
  String get guideFeaturePieces => '17 piezas';

  @override
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => 'Clasificación en vivo';

  @override
  String get guideOverviewTitle =>
      'Una arena donde los motores de ajedrez juegan entre sí.';

  @override
  String get guideOverviewBody =>
      'Akhara organiza matches y torneos entre motores UCI o xboard, sobre la base de 17 piezas o en cualquier variante de Fairy-Stockfish; no juega por sí mismo. El árbitro comprueba cada jugada —lleva Fairy-Stockfish integrado, que arbitra cada variante con sus propias reglas—, y tú ves las partidas en vivo y las guardas en PGN.';

  @override
  String get guideHighlightOne =>
      'Añade un motor una vez en Motores, UCI o xboard: Akhara lee sus opciones y guarda tus ajustes.';

  @override
  String get guideHighlightTwo =>
      'Prepara un todos contra todos o un gauntlet en Torneo y pulsa Iniciar.';

  @override
  String get guideHighlightThree =>
      'Sigue cada partida en Partidas en vivo: tablero, relojes, clasificación con Elo y el PGN para guardar.';

  @override
  String get guidePiecesTitle =>
      'Diecisiete piezas hechas de tres partes simples.';

  @override
  String get guidePiecesBody =>
      'En ortogonal una pieza no se mueve, avanza una casilla (W) o cualquier distancia (R); en diagonal, nada, una casilla (F) o cualquier distancia (B); y salta como un caballo (N) o no. 3 × 3 × 2 − 1 = 17: el rey, la dama, la torre, el alfil y el caballo, y doce más.';

  @override
  String get guidePieceOrthStep => 'Una casilla en ortogonal (W)';

  @override
  String get guidePieceOrthSlide => 'Cualquier distancia en ortogonal (R)';

  @override
  String get guidePieceDiagStep => 'Una casilla en diagonal (F)';

  @override
  String get guidePieceDiagSlide => 'Cualquier distancia en diagonal (B)';

  @override
  String get guidePieceKnight => 'Salta como un caballo (N)';

  @override
  String get guidePieceRoyal => 'Real: nunca puede quedar en jaque';

  @override
  String guidePieceLetter(String letter) {
    return 'Letra FEN $letter';
  }

  @override
  String get guideStepsAndSlides => 'Pasos y deslizamientos';

  @override
  String get guideRuleOne =>
      'Por lo demás, las reglas del ajedrez: jaque, mate, ahogado y repetición como siempre.';

  @override
  String get guideRuleTwo =>
      'Un bando que no empieza con el ejército ortodoxo juega con reglas de variante: sin enroque, los peones también coronan en A, C y M, y cada peón puede avanzar una vez dos casillas desde cualquier fila.';

  @override
  String get guideRuleThree =>
      'Los peones nunca coronan en las nueve piezas nuevas; con ellas en el tablero, las reglas de los cincuenta movimientos y del material insuficiente no se aplican.';

  @override
  String get guideEnginesTitle =>
      'Añade un motor una vez y úsalo en cada torneo.';

  @override
  String get guideEnginesBody =>
      'Un motor es un programa que habla UCI o xboard. Akhara lo inicia como un proceso aparte, lee las opciones que ofrece, envía las que cambias y lo sustituye si falla.';

  @override
  String get guideEnginesStepsTitle => 'Añadir un motor';

  @override
  String get guideEnginesStepOne =>
      'Pulsa Añadir motor y elige el archivo del programa: Akhara averigua su protocolo (UCI o xboard), su nombre y sus opciones. Si necesita argumentos, añádelos al comando.';

  @override
  String get guideEnginesStepTwo =>
      'Las opciones (UCI option, xboard feature option) aparecen debajo, y las que cambias se marcan con *. Volver a leer las opciones consulta de nuevo al motor.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish aprende las 17 piezas de un archivo de variante: pon VariantPath en akhara17.ini y UCI_Variant en akhara17sides, y vuelve a leer las opciones. Por xboard: VariantPath igual y Variante en akhara17sides.';

  @override
  String get guideEnginesStepFour =>
      'Un motor puede tener su propio control de tiempo, reiniciarse en cada partida o jugar sin NNUE con su propio nombre.';

  @override
  String get guideTournamentTitle => 'Un torneo en dos pasos.';

  @override
  String get guideTournamentBody =>
      'Primero el formato y los motores que juegan, luego los ajustes de partida. Iniciar se vuelve dorado cuando todo está listo.';

  @override
  String get guideTournamentEnginesTitle => 'Formato y motores';

  @override
  String get guideTournamentEnginesOne =>
      'Todos contra todos: cada motor juega contra todos los demás. Gauntlet: el primer motor juega contra cada uno de los otros.';

  @override
  String get guideTournamentEnginesTwo =>
      'Toca un motor para añadirlo o quitarlo. El engranaje abre sus ajustes junto a la lista; el botón de copia añade un segundo con otros ajustes, por ejemplo sin NNUE.';

  @override
  String get guideTournamentGamesGame =>
      'Juego: la base de 17 piezas o cualquier variante de Fairy-Stockfish, integrada o de un variants.ini. La arbitran las reglas de Fairy-Stockfish, y los motores reciben el juego: UCI_Variant y VariantPath, o variant en xboard.';

  @override
  String get guideTournamentGamesOne =>
      'Las rondas y cuántas partidas se juegan a la vez.';

  @override
  String get guideTournamentGamesTwo =>
      'Control de tiempo en segundos + incremento, p. ej. 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Aperturas: las incluidas, las formaciones de las 17 piezas o un archivo FEN o EPD, en orden o barajadas según la semilla.';

  @override
  String get guideTournamentGamesFour =>
      'La adjudicación termina antes las partidas claras: tablas o abandono cuando las evaluaciones coinciden durante varias jugadas.';

  @override
  String get guideTournamentGamesFive =>
      'El SPRT con dos motores detiene el match en cuanto el test decide.';

  @override
  String get guideLiveTitle => 'Mira cada partida mientras se juega.';

  @override
  String get guideLiveBody =>
      'Partidas en vivo muestra el torneo en curso: el tablero de la partida que elijas, ambos relojes, las jugadas y la clasificación según cambia.';

  @override
  String get guideLiveResultsTitle => 'Clasificación y resultados';

  @override
  String get guideLiveResultsOne =>
      'La clasificación da puntos, victorias-tablas-derrotas y Elo con su margen de error; con SPRT, una barra muestra cuánto ha avanzado el test.';

  @override
  String get guideLiveResultsTwo =>
      'Las partidas terminadas se reúnen en una tabla; toca una para repasarla en el tablero.';

  @override
  String get guideLiveResultsThree =>
      'Pausa detiene el torneo y Detener lo termina; Guardar PGN conserva las partidas terminadas.';

  @override
  String get guideLiveKeysTitle => 'Teclado';

  @override
  String get guideLiveKeysOne =>
      '← y → recorren las jugadas; Inicio y Fin saltan al principio y a la última jugada.';

  @override
  String get guideLiveKeysTwo =>
      'Espacio detiene el tablero en la jugada actual o vuelve a seguir la partida.';

  @override
  String get engineProtocol => 'Protocolo';

  @override
  String get engineVariant => 'Variante';

  @override
  String get engineVariantHint =>
      'xboard: se envía como «variant NAME» antes de cada partida';

  @override
  String get onboardingTabProtocols => 'Protocolos';

  @override
  String get guideProtocolsTitle => 'Los comandos entre Akhara y un motor.';

  @override
  String get guideProtocolsBody =>
      'Cada motor habla UCI o xboard (CECP), según su Protocolo; las jugadas van en ambos sentidos en coordenadas (e2e4, e7e8q, e1g1). Todos los comandos de ambos protocolos: un punto relleno indica que Akhara lo usa; uno hueco, que no.';

  @override
  String get guideTermsTab => 'Términos';

  @override
  String get guideTermsTitle =>
      'Las palabras de los matches de motores, en lenguaje sencillo.';

  @override
  String get guideTermsBody =>
      'Qué significan los ajustes, la clasificación y la barra del test, y las reglas del ajedrez que terminan una partida.';

  @override
  String get termSprt =>
      'Test secuencial de razón de probabilidades: un match de dos motores que se detiene en cuanto el resultado está claro, en vez de tras un número fijo de partidas.';

  @override
  String get termHypotheses =>
      'Las dos respuestas entre las que elige el test. H0: el primer motor es más fuerte que el segundo solo en elo0; H1: en elo1.';

  @override
  String get termBounds =>
      'Los límites, en Elo, para el primer motor. [0, 5] pregunta si una versión nueva mejora; [-5, 0], si no es más débil. Cuanto más próximos los límites, más partidas hacen falta.';

  @override
  String get termErrors =>
      'Las probabilidades admitidas de un veredicto erróneo: alpha, aceptar H1 cuando H0 es cierta; beta, aceptar H0 cuando H1 es cierta. 0.05 es el 5 %.';

  @override
  String get termLlr =>
      'Logaritmo de la razón de verosimilitud: con cuánta fuerza las partidas apoyan H1 frente a H0. En el límite superior se acepta H1, en el inferior H0; con alpha y beta de 0.05 son ±2.94. Lo muestra la barra de Partidas en vivo.';

  @override
  String get termRounds =>
      'Con SPRT, lo máximo que puede durar el match. Si se acaban antes de alcanzar un límite, el test no da veredicto.';

  @override
  String get termElo =>
      'Diferencia de fuerza calculada a partir del resultado: 0 es un 50 % igualado, +100 cerca del 64 %, +200 cerca del 76 %. En la clasificación, frente a los rivales del motor en este torneo.';

  @override
  String get termMargin =>
      'El error del Elo, con un 95 % de confianza. Mientras sea mayor que el propio Elo, el resultado aún no muestra quién es más fuerte.';

  @override
  String get termWdl =>
      'Victorias, tablas y derrotas. Una victoria vale 1 punto; unas tablas, ½.';

  @override
  String get termLos =>
      'Probabilidad de superioridad: la probabilidad de que el motor sea más fuerte que sus rivales, según sus victorias y derrotas. La muestra la línea de comandos de akhara.';

  @override
  String get termTimeControl =>
      'El tiempo de cada motor. 10+0.1 son 10 segundos para la partida y 0.1 más por cada jugada.';

  @override
  String get termTimeMargin =>
      'Cuánto puede excederse un motor en su reloj antes de perder por tiempo.';

  @override
  String get termOpenings =>
      'Posiciones desde las que empiezan las partidas, para que sean distintas. Cada una se juega dos veces con los colores cambiados, así que ningún motor sale beneficiado.';

  @override
  String get termAdjudication =>
      'Fin anticipado de una partida según las evaluaciones de los motores: tablas cuando ambos ven igualdad, derrota para el que ve perdida su posición.';

  @override
  String get termCp =>
      'Centipeón, la centésima parte de un peón: una evaluación de 150 es una ventaja de peón y medio.';

  @override
  String get termNnue =>
      'Pequeña red neuronal con la que un motor evalúa las posiciones en el procesador. Sin ella, el motor usa su evaluación escrita a mano, si la tiene.';

  @override
  String get termDepthName => 'Profundidad';

  @override
  String get termDepth =>
      'Cuántas medias jugadas ha calculado el motor por adelantado. Una media jugada es la de un solo bando.';

  @override
  String get termFen =>
      'Una posición en una línea de texto: las piezas, a quién le toca, los derechos de enroque. EPD es lo mismo con anotaciones, para listas de aperturas.';

  @override
  String get termPgn =>
      'Formato de texto para partidas: jugadores, resultado y jugadas. Lo lee cualquier programa de ajedrez.';

  @override
  String get termsChessTitle => 'Reglas del ajedrez';

  @override
  String get termStalemateName => 'Ahogado';

  @override
  String get termStalemate =>
      'El bando al que le toca no tiene jugadas legales y no está en jaque: tablas.';

  @override
  String get termRepetitionName => 'Triple repetición';

  @override
  String get termRepetition =>
      'La misma posición aparece por tercera vez: tablas.';

  @override
  String get termFiftyName => 'Regla de los cincuenta movimientos';

  @override
  String get termFifty =>
      'Cincuenta movimientos de cada bando sin capturas ni movimientos de peón: tablas.';

  @override
  String get termMaterialName => 'Material insuficiente';

  @override
  String get termMaterial =>
      'A ningún bando le quedan piezas para dar mate, por ejemplo rey contra rey: tablas.';

  @override
  String get termPromotionName => 'Coronación';

  @override
  String get termPromotion =>
      'Un peón que llega a la última fila se convierte en otra pieza.';

  @override
  String get termCastlingName => 'Enroque';

  @override
  String get termCastling =>
      'El rey y una torre se mueven juntos, si ninguno se ha movido, no hay nada entre ellos y el rey no pasa por un jaque.';

  @override
  String get termEnPassantName => 'Captura al paso';

  @override
  String get termEnPassant =>
      'Un peón que acaba de avanzar dos casillas puede capturarse como si hubiera avanzado una, solo en la jugada siguiente.';

  @override
  String get protoUciToEngine => 'UCI: al motor';

  @override
  String get protoUciFromEngine => 'UCI: del motor';

  @override
  String get protoXboardToEngine => 'xboard: al motor';

  @override
  String get protoXboardFromEngine => 'xboard: del motor';

  @override
  String get protoXboardFeatures => 'xboard: features (capacidades)';

  @override
  String get protoUci1 => 'pasar a UCI; el motor responde id, option y uciok';

  @override
  String get protoUci2 => 'información extra del motor';

  @override
  String get protoUci3 => 'esperar a que el motor esté listo (readyok)';

  @override
  String get protoUci4 => 'fijar una opción; Akhara envía las que cambiaste';

  @override
  String get protoUci5 => 'registrar un motor protegido';

  @override
  String get protoUci6 => 'la siguiente posición es de una partida nueva';

  @override
  String get protoUci7 =>
      'la posición; Akhara envía fen y todas las jugadas desde el inicio';

  @override
  String get protoUci8 =>
      'buscar con ambos relojes e incrementos en milisegundos';

  @override
  String get protoUci9 => 'jugadas hasta el próximo control';

  @override
  String get protoUci10 =>
      'buscar hasta una profundidad, un número de nodos o un mate';

  @override
  String get protoUci11 => 'buscar exactamente este tiempo';

  @override
  String get protoUci12 => 'buscar hasta stop';

  @override
  String get protoUci13 => 'buscar solo estas jugadas';

  @override
  String get protoUci14 => 'pensar en el tiempo del rival';

  @override
  String get protoUci15 => 'detener la búsqueda ya';

  @override
  String get protoUci16 => 'el rival jugó la jugada esperada';

  @override
  String get protoUci17 =>
      'salir; Akhara detiene el proceso medio segundo después';

  @override
  String get protoUci18 => 'nombre y autor del motor';

  @override
  String get protoUci19 => 'fin del saludo inicial';

  @override
  String get protoUci20 => 'respuesta a isready';

  @override
  String get protoUci21 => 'una opción: check, spin, combo, string o button';

  @override
  String get protoUci22 => 'la jugada; el árbitro la comprueba';

  @override
  String get protoUci23 => 'la respuesta esperada; se ignora';

  @override
  String get protoUci24 =>
      'la evaluación; cuenta la última antes de la jugada para la adjudicación';

  @override
  String get protoUci25 => 'marca la evaluación como cota; se ignora la marca';

  @override
  String get protoUci26 => 'profundidad de búsqueda';

  @override
  String get protoUci27 => 'tiempo, nodos y velocidad';

  @override
  String get protoUci28 => 'la(s) variante(s) principal(es)';

  @override
  String get protoUci29 => 'la jugada que se analiza ahora';

  @override
  String get protoUci30 => 'uso del hash, aciertos en tablas, carga de CPU';

  @override
  String get protoUci31 => 'texto libre';

  @override
  String get protoUci32 => 'refutaciones y líneas en análisis';

  @override
  String get protoUci33 => 'estado de protección y registro';

  @override
  String get protoXb1 => 'pasar al modo xboard';

  @override
  String get protoXb2 =>
      'versión del protocolo; Akhara envía 2 y espera features 2 s; ninguna: versión 1';

  @override
  String get protoXb3 => 'respuesta a una feature; Akhara las acepta todas';

  @override
  String get protoXb4 => 'partida nueva desde la posición inicial';

  @override
  String get protoXb5 => 'jugar esta variante';

  @override
  String get protoXb6 =>
      'hacer las jugadas recibidas sin pensar; Akhara deja aquí un motor de versión 2';

  @override
  String get protoXb7 => 'pensar y jugar por el bando al que le toca';

  @override
  String get protoXb8 => 'jugar el otro bando y esperar';

  @override
  String get protoXb9 =>
      'protocolo 1: fijar el bando al que toca y el del motor';

  @override
  String get protoXb10 => 'control de tiempo; Akhara envía level 0 MIN:SS INC';

  @override
  String get protoXb11 => 'segundos fijos por jugada / profundidad fija';

  @override
  String get protoXb12 => 'contar el tiempo en nodos';

  @override
  String get protoXb13 => 'reloj propio y del rival en centésimas';

  @override
  String get protoXb14 => 'la jugada del rival; en SAN tras san=1';

  @override
  String get protoXb15 => 'jugar ya';

  @override
  String get protoXb16 => 'esperar pong N';

  @override
  String get protoXb17 => 'el rival ofrece tablas';

  @override
  String get protoXb18 => 'la partida ha terminado';

  @override
  String get protoXb19 =>
      'fijar la posición; Akhara la envía si el inicio no es ortodoxo';

  @override
  String get protoXb20 => 'protocolo 1: montar una posición pieza a pieza';

  @override
  String get protoXb21 => 'una pista / las jugadas del libro';

  @override
  String get protoXb22 => 'deshacer una / dos jugadas';

  @override
  String get protoXb23 =>
      'pensar en tiempo del rival sí / no; Akhara envía easy';

  @override
  String get protoXb24 => 'salida de pensamiento sí / no; Akhara envía post';

  @override
  String get protoXb25 => 'modo de análisis y salir de él';

  @override
  String get protoXb26 => 'sobre el rival y el servidor de ajedrez';

  @override
  String get protoXb27 => 'pausar y continuar';

  @override
  String get protoXb28 => 'memoria, hilos, tablas de finales';

  @override
  String get protoXb29 =>
      'fijar una opción; Akhara envía las cambiadas, una casilla como 1 o 0';

  @override
  String get protoXb30 => 'extras de análisis y resaltado del tablero';

  @override
  String get protoXb31 => 'salir';

  @override
  String get protoXb32 => 'las capacidades del motor; ver abajo';

  @override
  String get protoXb33 =>
      'la jugada: coordenadas, O-O o SAN; Akhara la traduce';

  @override
  String get protoXb34 =>
      'salida de pensamiento: evaluación en centipeones, 100000+N es mate en N';

  @override
  String get protoXb35 => 'respuesta a ping';

  @override
  String get protoXb36 => 'el motor abandona y pierde';

  @override
  String get protoXb37 =>
      'una reclamación de resultado; en lugar de una jugada pierde como falsa';

  @override
  String get protoXb38 => 'ofrece tablas; se ignora';

  @override
  String get protoXb39 =>
      'el motor rechaza una jugada que el árbitro aceptó; pierde';

  @override
  String get protoXb40 => 'un comando que el motor no conoce; se ignora';

  @override
  String get protoXb41 => 'respuesta a hint';

  @override
  String get protoXb42 => 'mensajes y preguntas al usuario';

  @override
  String get protoXb43 => 'mensajes en un servidor de ajedrez';

  @override
  String get protoXb44 =>
      'resaltados del tablero y montaje de variante para la GUI';

  @override
  String get protoXb45 => '1: el motor responde a ping';

  @override
  String get protoXb46 => '1: setboard en lugar de edit';

  @override
  String get protoXb47 => '1: las jugadas llegan como usermove MOVE';

  @override
  String get protoXb48 => '1: jugadas en SAN en ambos sentidos';

  @override
  String get protoXb49 => 'nombre del motor';

  @override
  String get protoXb50 => 'una opción, p. ej. Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: un proceso nuevo por partida';

  @override
  String get protoXb52 => '0: esperar más, 1: features completas';

  @override
  String get protoXb53 => '0: sin time ni otim; Akhara los envía igualmente';

  @override
  String get protoXb54 => 'cuáles de estos comandos conoce el motor';

  @override
  String get protoXb55 => 'si quiere white/black, ics y name';

  @override
  String get protoXb56 => 'señales que espera el motor';

  @override
  String get protoXb57 => 'las variantes que juega el motor';

  @override
  String get protoXb58 => 'cuáles de estos ajustes acepta el motor';

  @override
  String get protoXb59 => 'si el motor conoce estos extras';

  @override
  String get evalWhiteBetter => 'Mejor las blancas';

  @override
  String get evalBlackBetter => 'Mejor las negras';

  @override
  String get evalLevel => 'Igualdad';

  @override
  String evalDepth(int depth) {
    return 'profundidad $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get about => 'Acerca de';

  @override
  String get aboutLicenseTitle => 'Licencia';

  @override
  String get aboutLicenseBody =>
      'Akhara es software libre bajo la GNU General Public License, versión 3. Puede usarlo, estudiarlo, compartirlo y modificarlo; las copias y las versiones modificadas siguen bajo la misma licencia. Se ofrece sin ninguna garantía.';

  @override
  String get thirdPartyLicenses => 'Licencias de terceros';

  @override
  String get contributors => 'Colaboradores';

  @override
  String get contributorAuthor => 'autor';

  @override
  String get contributorNotation =>
      'la notación FEN para peones sin mover y promociones';

  @override
  String get contributorFairyStockfish =>
      'Fairy-Stockfish, integrado en el árbitro';

  @override
  String get contributorConsultant => 'consultor';

  @override
  String get reportProblem => 'Informar de un problema';

  @override
  String reportProblemBody(String address) {
    return 'Escribe a $address: qué hiciste, qué pasó y qué esperabas. Si ocurrió en una partida, envía también su PGN: «Escribir con PGN» pone en el mensaje las partidas del último torneo, o adjunta el archivo guardado con «Guardar PGN».';
  }

  @override
  String get writeLetter => 'Escribir un mensaje';

  @override
  String get writeLetterWithPgn => 'Escribir con PGN';

  @override
  String get mailBodyTemplate => 'Qué hice:\n\nQué pasó:\n\nQué esperaba:\n';

  @override
  String get mailPgnInClipboard =>
      'El PGN es demasiado largo para el mensaje: está en el portapapeles, pégalo debajo de «PGN:».';

  @override
  String mailNoClient(String address) {
    return 'No se abrió ninguna aplicación de correo: la dirección $address está en el portapapeles.';
  }

  @override
  String get endCheckmate => 'Jaque mate';

  @override
  String endResignAdjudicated(String engine) {
    return 'Adjudicación: $engine dio su posición por perdida';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine hizo una jugada ilegal: $move';
  }

  @override
  String endTime(String engine) {
    return '$engine agotó su tiempo';
  }

  @override
  String endFailure(String engine) {
    return '$engine dejó de funcionar';
  }

  @override
  String endResigned(String engine) {
    return '$engine abandonó';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine reclamó un resultado que las reglas no dan: $claim';
  }

  @override
  String get endVariantRule => 'Regla propia del juego';

  @override
  String get causeFirstMove =>
      'Falló en su primera jugada: probablemente no conoce este juego o esta posición inicial.';

  @override
  String get causeIllegal =>
      'Suele ser un ajuste que no corresponde a este juego o un error del motor.';

  @override
  String get causeTime =>
      'Si se retrasa solo unos milisegundos, aumenta el margen de tiempo.';

  @override
  String get causeFailure => 'Comprueba el comando del motor y sus archivos.';

  @override
  String get causeFalseClaim =>
      'El motor aplica las reglas de este juego de forma distinta a Akhara.';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine no incluye $game entre los juegos que juega.';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine está configurado para $value, no para $game: revisa la variante en sus ajustes.';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine no conoce el enroque de Chess960 (no tiene la opción UCI_Chess960).';
  }

  @override
  String warnFailures(String ending) {
    return 'Segundo fallo seguido: $ending.';
  }

  @override
  String get warnHeld => '¿Reanudar el torneo o detenerlo?';

  @override
  String get tryIt => 'Probar';

  @override
  String get mode => 'Modo';

  @override
  String get modeQuick => 'Partida rápida';

  @override
  String get modeExact => 'Comparación exacta';

  @override
  String get modeNewVersion => 'Nueva versión';

  @override
  String get modeQuickHint =>
      'Cuatro partidas por cada par de motores, una tras otra: ver quién juega mejor.';

  @override
  String get modeExactHint =>
      '200 partidas por cada par: la diferencia de fuerza con unos ±40 Elo de precisión.';

  @override
  String get modeNewVersionHint =>
      'Dos motores, la nueva versión primero: el encuentro se detiene solo cuando la respuesta está clara.';

  @override
  String get modeOwnHint =>
      'Ajustes propios. Un modo sustituye las rondas, la adjudicación y el SPRT.';

  @override
  String get advanced => 'Avanzado';

  @override
  String get advancedHint =>
      'Adjudicación, SPRT, margen de tiempo, archivo PGN';

  @override
  String get openingsBuiltIn => 'Aperturas incluidas';

  @override
  String get openingsPieces17 => 'Formaciones de las 17 piezas';

  @override
  String get openingsHint =>
      'Cada apertura se juega dos veces con los colores cambiados. Sin aperturas, los motores suelen repetir la misma partida.';

  @override
  String get openingsNone =>
      'Este juego no tiene aperturas incluidas. Sin un archivo, los motores suelen repetir la misma partida.';

  @override
  String get problemEngineTimeControl =>
      'El control de tiempo propio de un motor es incorrecto: escribe segundos + incremento, con punto, p. ej. 10+0.1.';

  @override
  String get problemTimeControl =>
      'Control de tiempo: escribe segundos + incremento, con punto, p. ej. 10+0.1.';

  @override
  String get problemSeed =>
      'Semilla: un número entero de hasta 19 cifras, o vacío.';

  @override
  String get problemOpeningsFile =>
      'Aperturas: elige un archivo que exista u otras aperturas.';

  @override
  String get problemSprtBounds =>
      'SPRT: elo0 debe ser menor que elo1, y alpha y beta estar entre 0 y 0.5.';

  @override
  String estimate(String games, String time) {
    return 'Partidas: $games · unos $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return 'Partidas: hasta $games · como mucho unos $time';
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
    return '$n d';
  }

  @override
  String get history => 'Historial';

  @override
  String get historyEmpty =>
      'Aún no hay torneos. Cada torneo se guarda aquí desde su primera partida terminada.';

  @override
  String get historyError => 'No se pudo guardar el torneo';

  @override
  String get removeTournamentTitle => '¿Eliminar el torneo?';

  @override
  String removeTournamentMessage(String date) {
    return 'Se eliminarán el torneo del $date y sus partidas.';
  }

  @override
  String get statusInterrupted => 'Interrumpido';

  @override
  String get guideLiveResultsFour =>
      'El Historial del menú principal guarda cada torneo con su clasificación, ajustes y partidas, también al cerrar la aplicación.';

  @override
  String get limitClock => 'Reloj';

  @override
  String get limitNodes => 'Nodos por jugada';

  @override
  String get limitNodesHint =>
      'Sin reloj: cada motor analiza este número de posiciones por jugada, así que los resultados no dependen de la carga del ordenador. Solo motores UCI.';

  @override
  String nodesValue(String nodes) {
    return '$nodes nodos por jugada';
  }

  @override
  String estimateGames(String games) {
    return 'Partidas: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return 'Partidas: hasta $games';
  }

  @override
  String get problemNodesNeedUci =>
      'Los nodos por jugada necesitan motores UCI: xboard no tiene ese límite. Elige un reloj.';

  @override
  String warnPgnUnwritten(String file) {
    return 'No se puede escribir $file: ¿está lleno el disco? Las partidas se conservan y se escribirán en cuanto sea posible.';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file está incompleto: no se pudieron escribir las últimas partidas. Guarda el PGN con el botón de abajo o desde el Historial.';
  }
}
