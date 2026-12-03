// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get boardSection => 'Tabuleiro';

  @override
  String get cancel => 'Cancelar';

  @override
  String get classic => 'Clássico';

  @override
  String get contrast => 'Contraste';

  @override
  String get cream => 'Creme';

  @override
  String get docs => 'Documentação';

  @override
  String get emerald => 'Esmeralda';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystemDefault => 'Idioma do sistema';

  @override
  String get lavender => 'Lavanda';

  @override
  String get mahogany => 'Mogno';

  @override
  String get mainMenuGames => 'Jogos';

  @override
  String get midnight => 'Meia-noite';

  @override
  String get mint => 'Menta';

  @override
  String get mist => 'Névoa';

  @override
  String get moveHistoryTitle => 'Histórico de lances';

  @override
  String get moveListEmpty => 'Os lances aparecerão aqui';

  @override
  String get ocean => 'Oceano';

  @override
  String get options => 'Opções';

  @override
  String get paper => 'Papel';

  @override
  String get quickSelect => 'Seleção rápida';

  @override
  String get reset => 'Redefinir';

  @override
  String get resetAllSettings => 'Redefinir todas as configurações';

  @override
  String get resetSettingsMessage =>
      'Tem certeza de que quer redefinir todas as configurações para o padrão?';

  @override
  String get resetSettingsTitle => 'Redefinir configurações?';

  @override
  String get rosewood => 'Jacarandá';

  @override
  String get settings => 'Configurações';

  @override
  String get sky => 'Céu';

  @override
  String get slate => 'Ardósia';

  @override
  String get uiSection => 'Interface';

  @override
  String get walnut => 'Nogueira';

  @override
  String get wood => 'Carvalho';

  @override
  String get engines => 'Motores';

  @override
  String get engine => 'Motor';

  @override
  String get tournament => 'Torneio';

  @override
  String get liveGames => 'Partidas ao vivo';

  @override
  String get addEngine => 'Adicionar motor';

  @override
  String get noEnginesYet =>
      'Ainda não há motores: adicione um com «Adicionar motor».';

  @override
  String get selectEngineHint => 'Escolha um motor à esquerda para editá-lo.';

  @override
  String get noCommand => 'sem comando';

  @override
  String get engineName => 'Nome';

  @override
  String get engineCommand => 'Comando (programa e argumentos)';

  @override
  String get engineDirectory => 'Pasta de trabalho';

  @override
  String get engineOwnTimeControl => 'Controle de tempo próprio';

  @override
  String get engineOwnTimeControlHint =>
      'Segundos + incremento; vazio = o do torneio';

  @override
  String get engineRestart => 'Novo processo a cada partida';

  @override
  String get engineRestartSubtitle => 'Iniciar o motor de novo a cada partida';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'Ligado';

  @override
  String nnueOffSubtitle(String name) {
    return 'Desligado: joga como «$name»';
  }

  @override
  String get readOptions => 'Ler as opções do motor';

  @override
  String get readOptionsAgain => 'Ler as opções de novo';

  @override
  String get readingOptions => 'Lendo opções…';

  @override
  String get uciOptions => 'Opções UCI';

  @override
  String get uciOptionsHint =>
      'As opções alteradas (*) são enviadas ao motor. Depois de mudar VariantPath, leia as opções de novo.';

  @override
  String get remove => 'Remover';

  @override
  String get removeEngineTitle => 'Remover o motor?';

  @override
  String removeEngineMessage(String name) {
    return '$name será removido da lista e do torneio.';
  }

  @override
  String get choose => 'Escolher…';

  @override
  String get akharaBinary => 'Programa akhara';

  @override
  String get akharaBinaryAutomatic => 'Vazio = encontrado automaticamente';

  @override
  String akharaUsing(String path) {
    return 'Usando $path';
  }

  @override
  String get akharaNotFound => 'Não encontrado: escolha o programa akhara';

  @override
  String get playingEngines => 'Motores na ordem de jogo';

  @override
  String get playingEnginesHint =>
      'Toque num motor para adicioná-lo ou retirá-lo. A engrenagem abre as suas definições; o botão copiar adiciona outro para configurar de outra forma.';

  @override
  String get noEnginesForTournament =>
      'Ainda não há motores: adicione-os em Motores.';

  @override
  String ownTimeControlValue(String tc) {
    return 'Controle de tempo próprio $tc';
  }

  @override
  String get format => 'Formato';

  @override
  String get roundRobin => 'Todos contra todos';

  @override
  String get gauntlet => 'Gauntlet';

  @override
  String get roundRobinHint => 'Cada motor joga contra todos os outros.';

  @override
  String get gauntletHint =>
      'O primeiro motor joga contra cada um dos outros; os outros não jogam entre si.';

  @override
  String get next => 'Seguinte';

  @override
  String get gameSettings => 'Definições das partidas';

  @override
  String get games => 'Partidas';

  @override
  String get engineSettingsHint =>
      'Toque na engrenagem de um motor para configurá-lo aqui: força, NNUE, outras opções.';

  @override
  String get rounds => 'Rodadas';

  @override
  String get gamesAtOnce => 'Partidas ao mesmo tempo';

  @override
  String get event => 'Evento';

  @override
  String get time => 'Tempo';

  @override
  String get timeControl => 'Controle de tempo';

  @override
  String get timeControlHint => 'Segundos + incremento, ex. 10+0.1';

  @override
  String get timeMargin => 'Margem (ms)';

  @override
  String get openings => 'Aberturas';

  @override
  String get openingsFile => 'Arquivo FEN / EPD';

  @override
  String get openingsFileHint => 'Vazio = a posição inicial ortodoxa';

  @override
  String get randomOrder => 'Ordem aleatória';

  @override
  String get randomOrderSubtitle =>
      'Embaralhar as aberturas uma vez, pela semente';

  @override
  String get seed => 'Semente';

  @override
  String get seedHint => 'Vazio = aleatória';

  @override
  String get adjudication => 'Adjudicação';

  @override
  String get adjudicationHint =>
      '0 = desligado. Avaliações em centésimos de peão.';

  @override
  String get drawFromMove => 'Empate a partir do lance';

  @override
  String get drawMoves => 'Empate: lances';

  @override
  String get drawScore => 'Empate: |avaliação|';

  @override
  String get resignMoves => 'Abandono: lances';

  @override
  String get resignScore => 'Abandono: avaliação';

  @override
  String get maxMoves => 'Máximo de lances';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'Dois motores; as rodadas são o limite superior';

  @override
  String get pgnFile => 'Acrescentar partidas a';

  @override
  String get pgnFileHint =>
      'Vazio = nenhum; Partidas ao vivo também pode salvá-las';

  @override
  String get tournamentRunning => 'Há um torneio em andamento.';

  @override
  String get problemNoAkhara =>
      'Programa akhara não encontrado: defina o caminho em Configurações.';

  @override
  String get problemTooFewEngines => 'Escolha pelo menos dois motores.';

  @override
  String get problemSameName => 'Dois motores escolhidos têm o mesmo nome.';

  @override
  String get problemSprtNeedsTwo =>
      'O SPRT precisa de exatamente dois motores.';

  @override
  String get noTournamentYet =>
      'Ainda não há torneio: configure um em Torneio.';

  @override
  String get statusRunning => 'Em andamento';

  @override
  String get statusStarting => 'Iniciando';

  @override
  String get statusFinished => 'Concluído';

  @override
  String get statusStopped => 'Parado';

  @override
  String get statusPaused => 'Pausado';

  @override
  String get statusFailed => 'Falhou';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total partidas';
  }

  @override
  String seedValue(int seed) {
    return 'Semente $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'Partida $number · rodada $round';
  }

  @override
  String get startPosition => 'Posição inicial';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'Lance $number: $san ($ms ms)';
  }

  @override
  String get standings => 'Classificação';

  @override
  String get pointsShort => 'Pts';

  @override
  String get winDrawLossShort => 'V-E-D';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis aceita';
  }

  @override
  String get finishedGames => 'Partidas jogadas';

  @override
  String get stop => 'Parar';

  @override
  String get pauseTournament => 'Pausar';

  @override
  String get resumeTournament => 'Retomar';

  @override
  String get savePgn => 'Salvar PGN';

  @override
  String get startTournament => 'Iniciar';
}
