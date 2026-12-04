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

  @override
  String get skipOnboarding => 'Pular';

  @override
  String get onboardingTabOverview => 'Visão geral';

  @override
  String get onboardingTabPieces => 'Peças';

  @override
  String get onboardingSectionsLabel => 'Seções';

  @override
  String get onboardingOverviewHighlightsTitle => 'O que esperar';

  @override
  String get onboardingPieceKnightLeaps => 'Saltos de cavalo';

  @override
  String get rulesAtAGlance => 'Regras em resumo';

  @override
  String get learnAkhara => 'Conheça o Akhara';

  @override
  String get guideFeaturePieces => '17 peças';

  @override
  String get guideFeatureEngines => 'Motores UCI';

  @override
  String get guideFeatureLive => 'Classificação ao vivo';

  @override
  String get guideOverviewTitle =>
      'Uma arena onde motores de xadrez jogam entre si.';

  @override
  String get guideOverviewBody =>
      'O Akhara organiza partidas e torneios entre motores UCI sobre a base de 17 peças; ele próprio não joga. O árbitro verifica cada lance, e você acompanha as partidas ao vivo e as guarda em PGN.';

  @override
  String get guideHighlightOne =>
      'Adicione um motor uma vez em Motores: o Akhara lê as opções UCI dele e guarda as suas definições.';

  @override
  String get guideHighlightTwo =>
      'Prepare um todos contra todos ou um gauntlet em Torneio e toque em Iniciar.';

  @override
  String get guideHighlightThree =>
      'Acompanhe cada partida em Partidas ao vivo: tabuleiro, relógios, classificação com Elo e o PGN para guardar.';

  @override
  String get guidePiecesTitle =>
      'Dezessete peças feitas de três partes simples.';

  @override
  String get guidePiecesBody =>
      'Na ortogonal, uma peça não se move, anda uma casa (W) ou qualquer distância (R); na diagonal, nada, uma casa (F) ou qualquer distância (B); e salta como um cavalo (N) ou não. 3 × 3 × 2 − 1 = 17: o rei, a dama, a torre, o bispo e o cavalo, e mais doze.';

  @override
  String get guidePieceOrthStep => 'Uma casa na ortogonal (W)';

  @override
  String get guidePieceOrthSlide => 'Qualquer distância na ortogonal (R)';

  @override
  String get guidePieceDiagStep => 'Uma casa na diagonal (F)';

  @override
  String get guidePieceDiagSlide => 'Qualquer distância na diagonal (B)';

  @override
  String get guidePieceKnight => 'Salta como um cavalo (N)';

  @override
  String get guidePieceRoyal => 'Real: nunca pode ficar em xeque';

  @override
  String guidePieceLetter(String letter) {
    return 'Letra FEN $letter';
  }

  @override
  String get guideStepsAndSlides => 'Passos e deslizes';

  @override
  String get guideRuleOne =>
      'De resto, as regras do xadrez: xeque, mate, afogamento e repetição como sempre.';

  @override
  String get guideRuleTwo =>
      'Um lado que não começa com o exército ortodoxo joga com regras de variante: sem roque, os peões também promovem a A, C e M, e cada peão pode avançar uma vez duas casas a partir de qualquer fileira.';

  @override
  String get guideRuleThree =>
      'Os peões nunca promovem às nove peças novas; com elas no tabuleiro, as regras dos cinquenta lances e do material insuficiente não se aplicam.';

  @override
  String get guideEnginesTitle =>
      'Adicione um motor uma vez e use-o em todos os torneios.';

  @override
  String get guideEnginesBody =>
      'Um motor é um programa que fala UCI. O Akhara o inicia como um processo separado, lê as opções que ele oferece, envia as que você altera e o substitui se falhar.';

  @override
  String get guideEnginesStepsTitle => 'Adicionar um motor';

  @override
  String get guideEnginesStepOne =>
      'Toque em Adicionar motor e preencha o nome e o comando: o executável e seus argumentos, mais uma pasta de trabalho se precisar.';

  @override
  String get guideEnginesStepTwo =>
      'Toque em Ler as opções do motor: as opções UCI aparecem abaixo, e as que você altera ficam marcadas com *.';

  @override
  String get guideEnginesStepThree =>
      'O Fairy-Stockfish aprende as 17 peças num arquivo de variante: defina VariantPath como akhara17.ini e UCI_Variant como akhara17 e leia as opções de novo.';

  @override
  String get guideEnginesStepFour =>
      'Um motor pode ter o próprio controle de tempo, reiniciar a cada partida ou jogar sem NNUE com um nome próprio.';

  @override
  String get guideTournamentTitle => 'Um torneio em dois passos.';

  @override
  String get guideTournamentBody =>
      'Primeiro o formato e os motores que jogam, depois as definições das partidas. Iniciar fica dourado assim que tudo estiver pronto.';

  @override
  String get guideTournamentEnginesTitle => 'Formato e motores';

  @override
  String get guideTournamentEnginesOne =>
      'Todos contra todos: cada motor joga contra todos os outros. Gauntlet: o primeiro motor joga contra cada um dos outros.';

  @override
  String get guideTournamentEnginesTwo =>
      'Toque num motor para incluí-lo ou retirá-lo. A engrenagem abre as definições ao lado da lista; o botão de cópia adiciona um segundo com outras definições, por exemplo sem NNUE.';

  @override
  String get guideTournamentGamesOne =>
      'As rodadas e quantas partidas correm ao mesmo tempo.';

  @override
  String get guideTournamentGamesTwo =>
      'Controle de tempo em segundos + incremento, p. ex. 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Aberturas de um arquivo FEN ou EPD, em ordem ou embaralhadas pela semente; vazio é a posição ortodoxa.';

  @override
  String get guideTournamentGamesFour =>
      'A adjudicação termina mais cedo as partidas claras: empate ou abandono quando as avaliações coincidem por alguns lances.';

  @override
  String get guideTournamentGamesFive =>
      'O SPRT com dois motores para a partida assim que o teste decide.';

  @override
  String get guideLiveTitle => 'Veja cada partida enquanto ela é jogada.';

  @override
  String get guideLiveBody =>
      'Partidas ao vivo mostra o torneio em andamento: o tabuleiro da partida escolhida, os dois relógios, os lances e a classificação conforme muda.';

  @override
  String get guideLiveResultsTitle => 'Classificação e resultados';

  @override
  String get guideLiveResultsOne =>
      'A classificação mostra pontos, vitórias-empates-derrotas e Elo com a margem de erro; com SPRT, uma barra mostra quanto o teste avançou.';

  @override
  String get guideLiveResultsTwo =>
      'As partidas terminadas ficam numa tabela; toque numa para revê-la no tabuleiro.';

  @override
  String get guideLiveResultsThree =>
      'Pausar suspende o torneio e Parar o encerra; Salvar PGN guarda as partidas terminadas.';

  @override
  String get guideLiveKeysTitle => 'Teclado';

  @override
  String get guideLiveKeysOne =>
      '← e → percorrem os lances; Home e End vão para o início e para o último lance.';

  @override
  String get guideLiveKeysTwo =>
      'Espaço para o tabuleiro no lance atual ou volta a acompanhar a partida.';
}
