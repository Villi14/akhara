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
  String get piecesSection => 'Peças';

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
      'Segundos + incremento; vazio = o do torneio · nodes=100000';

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
  String get gameVariant => 'Jogo';

  @override
  String get akharaGame => 'Akhara: as 17 peças';

  @override
  String get variantHint =>
      'Outro jogo é arbitrado pelas regras do Fairy-Stockfish; os motores UCI recebem UCI_Variant (e VariantPath), os xboard “variant NAME”';

  @override
  String get variantFile => 'Arquivo de variantes';

  @override
  String get variantFileHint =>
      'Um variants.ini; os jogos dele entram na lista';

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
  String get sprtGain => 'Ganho';

  @override
  String get sprtNoRegression => 'Sem regressão';

  @override
  String get sprtGainHint =>
      'O primeiro motor é mais forte que o segundo? Para uma mudança que deve somar força.';

  @override
  String get sprtNoRegressionHint =>
      'O primeiro motor não é mais fraco que o segundo? Para uma correção ou simplificação.';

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
  String get problemMixedProtocols =>
      'Todos os motores devem falar o mesmo protocolo: todos em UCI ou todos em xboard.';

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
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => 'Classificação ao vivo';

  @override
  String get guideOverviewTitle =>
      'Uma arena onde motores de xadrez jogam entre si.';

  @override
  String get guideOverviewBody =>
      'O Akhara organiza partidas e torneios entre motores UCI ou xboard, sobre a base de 17 peças ou em qualquer variante do Fairy-Stockfish; ele próprio não joga. O árbitro verifica cada lance — tem o Fairy-Stockfish embutido, que arbitra cada variante pelas suas próprias regras —, e você acompanha as partidas ao vivo e as guarda em PGN.';

  @override
  String get guideHighlightOne =>
      'Adicione um motor uma vez em Motores, UCI ou xboard: o Akhara lê as opções dele e guarda as suas definições.';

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
      'Um motor é um programa que fala UCI ou xboard. O Akhara o inicia como um processo separado, lê as opções que ele oferece, envia as que você altera e o substitui se falhar.';

  @override
  String get guideEnginesStepsTitle => 'Adicionar um motor';

  @override
  String get guideEnginesStepOne =>
      'Toque em Adicionar motor e escolha o arquivo do programa: a Akhara descobre o protocolo (UCI ou xboard), o nome e as opções. Se ele precisar de argumentos, acrescente-os ao comando.';

  @override
  String get guideEnginesStepTwo =>
      'As opções (UCI option, xboard feature option) aparecem abaixo, e as que você altera ficam marcadas com *. Ler as opções de novo consulta o motor outra vez.';

  @override
  String get guideEnginesStepThree =>
      'O Fairy-Stockfish aprende as 17 peças num arquivo de variante: defina VariantPath como akhara17.ini e UCI_Variant como akhara17sides e leia as opções de novo. Por xboard: VariantPath igual e Variante como akhara17sides.';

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
  String get guideTournamentGamesGame =>
      'Jogo: a base de 17 peças ou qualquer variante do Fairy-Stockfish, embutida ou de um variants.ini. As regras do Fairy-Stockfish o arbitram, e os motores recebem o jogo: UCI_Variant e VariantPath, ou variant no xboard.';

  @override
  String get guideTournamentGamesOne =>
      'As rodadas e quantas partidas correm ao mesmo tempo.';

  @override
  String get guideTournamentGamesTwo =>
      'Controle de tempo em segundos + incremento, p. ex. 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Aberturas: as incluídas, as formações das 17 peças ou um arquivo FEN ou EPD, em ordem ou embaralhadas pela semente.';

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

  @override
  String get engineProtocol => 'Protocolo';

  @override
  String get engineVariant => 'Variante';

  @override
  String get engineVariantHint =>
      'xboard: enviado como “variant NAME” antes de cada partida';

  @override
  String get onboardingTabProtocols => 'Protocolos';

  @override
  String get guideProtocolsTitle => 'Os comandos entre o Akhara e um motor.';

  @override
  String get guideProtocolsBody =>
      'Cada motor fala UCI ou xboard (CECP), conforme o seu Protocolo; os lances seguem nos dois sentidos em coordenadas (e2e4, e7e8q, e1g1). Todos os comandos dos dois protocolos: um ponto cheio indica o que o Akhara usa; um vazio, o que não usa.';

  @override
  String get guideTermsTab => 'Termos';

  @override
  String get guideTermsTitle =>
      'As palavras das partidas entre motores, em linguagem simples.';

  @override
  String get guideTermsBody =>
      'O que significam as configurações, a classificação e a barra do teste, e as regras do xadrez que encerram uma partida.';

  @override
  String get termSprt =>
      'Teste sequencial da razão de probabilidades: um match de dois motores que para assim que o resultado fica claro, em vez de após um número fixo de partidas.';

  @override
  String get termHypotheses =>
      'As duas respostas entre as quais o teste escolhe. H0: o primeiro motor é mais forte que o segundo apenas em elo0; H1: em elo1.';

  @override
  String get termBounds =>
      'Os limites, em Elo, para o primeiro motor. [0, 5] pergunta se uma versão nova melhora; [-5, 0], se não é mais fraca. Quanto mais próximos os limites, mais partidas são necessárias.';

  @override
  String get termErrors =>
      'As probabilidades aceitas de um veredito errado: alpha, aceitar H1 quando H0 é verdadeira; beta, aceitar H0 quando H1 é verdadeira. 0.05 é 5%.';

  @override
  String get termLlr =>
      'Logaritmo da razão de verossimilhança: com que força as partidas apoiam H1 contra H0. No limite superior aceita-se H1, no inferior H0; com alpha e beta de 0.05 são ±2.94. A barra em Partidas ao vivo mostra-o.';

  @override
  String get termRounds =>
      'Com SPRT, o máximo que o match pode durar. Se acabarem antes de se atingir um limite, o teste não dá veredito.';

  @override
  String get termElo =>
      'Diferença de força calculada a partir do resultado: 0 é um 50% equilibrado, +100 cerca de 64%, +200 cerca de 76%. Na classificação, em relação aos adversários do motor neste torneio.';

  @override
  String get termMargin =>
      'O erro do Elo, com 95% de confiança. Enquanto for maior que o próprio Elo, o resultado ainda não mostra quem é mais forte.';

  @override
  String get termWdl =>
      'Vitórias, empates e derrotas. Uma vitória vale 1 ponto; um empate, ½.';

  @override
  String get termLos =>
      'Probabilidade de superioridade: a chance de o motor ser mais forte que os adversários, segundo as suas vitórias e derrotas. A linha de comando do akhara mostra-a.';

  @override
  String get termTimeControl =>
      'O tempo de cada motor. 10+0.1 são 10 segundos para a partida e mais 0.1 por lance.';

  @override
  String get termTimeMargin =>
      'Quanto um motor pode exceder o seu relógio antes de perder por tempo.';

  @override
  String get termOpenings =>
      'Posições de onde as partidas começam, para que sejam diferentes. Cada uma é jogada duas vezes com as cores trocadas, para que nenhum motor se beneficie dela.';

  @override
  String get termAdjudication =>
      'Fim antecipado de uma partida segundo as avaliações dos motores: empate quando ambos veem igualdade, derrota para o que vê a sua posição como perdida.';

  @override
  String get termCp =>
      'Centipeão, um centésimo de peão: uma avaliação de 150 é uma vantagem de um peão e meio.';

  @override
  String get termNnue =>
      'Pequena rede neural com que um motor avalia as posições no processador. Sem ela, o motor usa a sua avaliação escrita à mão, se tiver uma.';

  @override
  String get termDepthName => 'Profundidade';

  @override
  String get termDepth =>
      'Quantos meios-lances o motor calculou à frente. Um meio-lance é o lance de um só lado.';

  @override
  String get termFen =>
      'Uma posição em uma linha de texto: as peças, quem joga, os direitos de roque. EPD é o mesmo com anotações, para listas de aberturas.';

  @override
  String get termPgn =>
      'Formato de texto para partidas: jogadores, resultado e lances. Qualquer programa de xadrez o lê.';

  @override
  String get termsChessTitle => 'Regras do xadrez';

  @override
  String get termStalemateName => 'Afogamento';

  @override
  String get termStalemate =>
      'O lado que joga não tem lances legais e não está em xeque: empate.';

  @override
  String get termRepetitionName => 'Tripla repetição';

  @override
  String get termRepetition =>
      'A mesma posição ocorre pela terceira vez: empate.';

  @override
  String get termFiftyName => 'Regra dos cinquenta lances';

  @override
  String get termFifty =>
      'Cinquenta lances de cada lado sem captura nem lance de peão: empate.';

  @override
  String get termMaterialName => 'Material insuficiente';

  @override
  String get termMaterial =>
      'Nenhum lado tem peças suficientes para dar mate, por exemplo rei contra rei: empate.';

  @override
  String get termPromotionName => 'Promoção';

  @override
  String get termPromotion =>
      'Um peão que chega à última fileira torna-se outra peça.';

  @override
  String get termCastlingName => 'Roque';

  @override
  String get termCastling =>
      'O rei e uma torre movem-se juntos, se nenhum se moveu, não há nada entre eles e o rei não passa por um xeque.';

  @override
  String get termEnPassantName => 'Captura en passant';

  @override
  String get termEnPassant =>
      'Um peão que acabou de avançar duas casas pode ser capturado como se tivesse avançado uma, apenas no lance seguinte.';

  @override
  String get protoUciToEngine => 'UCI: para o motor';

  @override
  String get protoUciFromEngine => 'UCI: do motor';

  @override
  String get protoXboardToEngine => 'xboard: para o motor';

  @override
  String get protoXboardFromEngine => 'xboard: do motor';

  @override
  String get protoXboardFeatures => 'xboard: features (capacidades)';

  @override
  String get protoUci1 => 'passar a UCI; o motor responde id, option e uciok';

  @override
  String get protoUci2 => 'informação extra do motor';

  @override
  String get protoUci3 => 'esperar que o motor esteja pronto (readyok)';

  @override
  String get protoUci4 => 'definir uma opção; o Akhara envia as que alterou';

  @override
  String get protoUci5 => 'registar um motor protegido';

  @override
  String get protoUci6 => 'a próxima posição é de uma partida nova';

  @override
  String get protoUci7 =>
      'a posição; o Akhara envia fen e todos os lances desde o início';

  @override
  String get protoUci8 =>
      'pesquisar com os dois relógios e incrementos em milissegundos';

  @override
  String get protoUci9 => 'lances até o próximo controlo';

  @override
  String get protoUci10 =>
      'pesquisar até uma profundidade, número de nós ou mate';

  @override
  String get protoUci11 => 'pesquisar exatamente este tempo';

  @override
  String get protoUci12 => 'pesquisar até stop';

  @override
  String get protoUci13 => 'pesquisar só estes lances';

  @override
  String get protoUci14 => 'pensar no tempo do adversário';

  @override
  String get protoUci15 => 'parar a pesquisa agora';

  @override
  String get protoUci16 => 'o adversário jogou o lance esperado';

  @override
  String get protoUci17 => 'sair; o Akhara para o processo meio segundo depois';

  @override
  String get protoUci18 => 'nome e autor do motor';

  @override
  String get protoUci19 => 'fim do aperto de mão';

  @override
  String get protoUci20 => 'resposta a isready';

  @override
  String get protoUci21 => 'uma opção: check, spin, combo, string ou button';

  @override
  String get protoUci22 => 'o lance; o árbitro verifica-o';

  @override
  String get protoUci23 => 'a resposta esperada; ignorada';

  @override
  String get protoUci24 =>
      'a avaliação; a última antes do lance conta para a adjudicação';

  @override
  String get protoUci25 => 'marca a avaliação como limite; a marca é ignorada';

  @override
  String get protoUci26 => 'profundidade da pesquisa';

  @override
  String get protoUci27 => 'tempo, nós e velocidade';

  @override
  String get protoUci28 => 'a(s) variante(s) principal(is)';

  @override
  String get protoUci29 => 'o lance pesquisado agora';

  @override
  String get protoUci30 => 'uso do hash, acertos em tabelas, carga da CPU';

  @override
  String get protoUci31 => 'texto livre';

  @override
  String get protoUci32 => 'refutações e linhas em análise';

  @override
  String get protoUci33 => 'estado da proteção e do registo';

  @override
  String get protoXb1 => 'passar ao modo xboard';

  @override
  String get protoXb2 =>
      'versão do protocolo; o Akhara envia 2 e espera features 2 s; nenhuma: versão 1';

  @override
  String get protoXb3 => 'resposta a uma feature; o Akhara aceita todas';

  @override
  String get protoXb4 => 'partida nova a partir da posição inicial';

  @override
  String get protoXb5 => 'jogar esta variante';

  @override
  String get protoXb6 =>
      'fazer os lances recebidos sem pensar; o Akhara mantém aqui um motor de versão 2';

  @override
  String get protoXb7 => 'pensar e jogar pelo lado a jogar';

  @override
  String get protoXb8 => 'jogar o outro lado e esperar';

  @override
  String get protoXb9 => 'protocolo 1: definir o lado a jogar e o do motor';

  @override
  String get protoXb10 =>
      'controlo de tempo; o Akhara envia level 0 MIN:SS INC';

  @override
  String get protoXb11 => 'segundos fixos por lance / profundidade fixa';

  @override
  String get protoXb12 => 'contar o tempo em nós';

  @override
  String get protoXb13 => 'relógio próprio e do adversário em centésimos';

  @override
  String get protoXb14 => 'o lance do adversário; em SAN após san=1';

  @override
  String get protoXb15 => 'jogar já';

  @override
  String get protoXb16 => 'esperar pong N';

  @override
  String get protoXb17 => 'o adversário propõe empate';

  @override
  String get protoXb18 => 'a partida terminou';

  @override
  String get protoXb19 =>
      'definir a posição; o Akhara envia-a quando o início não é ortodoxo';

  @override
  String get protoXb20 => 'protocolo 1: montar uma posição peça a peça';

  @override
  String get protoXb21 => 'uma dica / os lances do livro';

  @override
  String get protoXb22 => 'anular um / dois lances';

  @override
  String get protoXb23 =>
      'pensar no tempo do adversário sim / não; o Akhara envia easy';

  @override
  String get protoXb24 => 'saída de pensamento sim / não; o Akhara envia post';

  @override
  String get protoXb25 => 'modo de análise e sair dele';

  @override
  String get protoXb26 => 'sobre o adversário e o servidor de xadrez';

  @override
  String get protoXb27 => 'pausar e continuar';

  @override
  String get protoXb28 => 'memória, threads, tabelas de finais';

  @override
  String get protoXb29 =>
      'definir uma opção; o Akhara envia as alteradas, uma caixa como 1 ou 0';

  @override
  String get protoXb30 => 'extras de análise e realce do tabuleiro';

  @override
  String get protoXb31 => 'sair';

  @override
  String get protoXb32 => 'as capacidades do motor; ver abaixo';

  @override
  String get protoXb33 => 'o lance: coordenadas, O-O ou SAN; o Akhara traduz';

  @override
  String get protoXb34 =>
      'saída de pensamento: avaliação em centipeões, 100000+N é mate em N';

  @override
  String get protoXb35 => 'resposta a ping';

  @override
  String get protoXb36 => 'o motor desiste e perde';

  @override
  String get protoXb37 =>
      'uma reclamação de resultado; em vez de um lance perde como falsa';

  @override
  String get protoXb38 => 'propõe empate; ignorado';

  @override
  String get protoXb39 =>
      'o motor recusa um lance que o árbitro aceitou; perde';

  @override
  String get protoXb40 => 'um comando que o motor não conhece; ignorado';

  @override
  String get protoXb41 => 'resposta a hint';

  @override
  String get protoXb42 => 'mensagens e perguntas ao utilizador';

  @override
  String get protoXb43 => 'mensagens num servidor de xadrez';

  @override
  String get protoXb44 =>
      'realces do tabuleiro e montagem de variante para a GUI';

  @override
  String get protoXb45 => '1: o motor responde a ping';

  @override
  String get protoXb46 => '1: setboard em vez de edit';

  @override
  String get protoXb47 => '1: os lances chegam como usermove MOVE';

  @override
  String get protoXb48 => '1: lances em SAN nos dois sentidos';

  @override
  String get protoXb49 => 'nome do motor';

  @override
  String get protoXb50 => 'uma opção, p. ex. Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: um processo novo por partida';

  @override
  String get protoXb52 => '0: esperar mais, 1: features completas';

  @override
  String get protoXb53 => '0: sem time nem otim; o Akhara envia-os mesmo assim';

  @override
  String get protoXb54 => 'quais destes comandos o motor conhece';

  @override
  String get protoXb55 => 'se quer white/black, ics e name';

  @override
  String get protoXb56 => 'sinais que o motor espera';

  @override
  String get protoXb57 => 'as variantes que o motor joga';

  @override
  String get protoXb58 => 'quais destas definições o motor aceita';

  @override
  String get protoXb59 => 'se o motor conhece estes extras';

  @override
  String get evalWhiteBetter => 'Brancas melhor';

  @override
  String get evalBlackBetter => 'Pretas melhor';

  @override
  String get evalLevel => 'Igual';

  @override
  String evalDepth(int depth) {
    return 'profundidade $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get about => 'Sobre';

  @override
  String get aboutLicenseTitle => 'Licença';

  @override
  String get aboutLicenseBody =>
      'O Akhara é software livre sob a GNU General Public License, versão 3. Você pode usá-lo, estudá-lo, compartilhá-lo e modificá-lo; cópias e versões modificadas permanecem sob a mesma licença. É fornecido sem qualquer garantia.';

  @override
  String get thirdPartyLicenses => 'Licenças de terceiros';

  @override
  String get contributors => 'Colaboradores';

  @override
  String get contributorAuthor => 'autor';

  @override
  String get contributorNotation =>
      'a notação FEN para peões não movidos e promoções';

  @override
  String get contributorFairyStockfish =>
      'Fairy-Stockfish, integrado ao árbitro';

  @override
  String get contributorConsultant => 'consultor';

  @override
  String get reportProblem => 'Relatar um problema';

  @override
  String reportProblemBody(String address) {
    return 'Escreva para $address: o que você fez, o que aconteceu e o que esperava. Se aconteceu numa partida, envie também o PGN dela: “Escrever com PGN” coloca no e-mail as partidas do último torneio, ou anexe o arquivo salvo com “Salvar PGN”.';
  }

  @override
  String get writeLetter => 'Escrever um e-mail';

  @override
  String get writeLetterWithPgn => 'Escrever com PGN';

  @override
  String get mailBodyTemplate =>
      'O que eu fiz:\n\nO que aconteceu:\n\nO que eu esperava:\n';

  @override
  String get mailPgnInClipboard =>
      'O PGN é longo demais para o e-mail: ele está na área de transferência, cole-o abaixo de “PGN:”.';

  @override
  String mailNoClient(String address) {
    return 'Nenhum aplicativo de e-mail abriu: o endereço $address está na área de transferência.';
  }

  @override
  String get endCheckmate => 'Xeque-mate';

  @override
  String endResignAdjudicated(String engine) {
    return 'Adjudicação: $engine informou uma posição perdida';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine fez um lance ilegal: $move';
  }

  @override
  String endTime(String engine) {
    return '$engine esgotou o tempo';
  }

  @override
  String endFailure(String engine) {
    return '$engine parou de funcionar';
  }

  @override
  String endResigned(String engine) {
    return '$engine abandonou';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine reivindicou um resultado que as regras não dão: $claim';
  }

  @override
  String get endVariantRule => 'Regra própria do jogo';

  @override
  String get causeFirstMove =>
      'Falhou logo no primeiro lance: provavelmente não conhece este jogo ou esta posição inicial.';

  @override
  String get causeIllegal =>
      'Costuma ser uma configuração que não serve para este jogo ou um erro do motor.';

  @override
  String get causeTime =>
      'Se ele se atrasa só alguns milissegundos, aumente a margem de tempo.';

  @override
  String get causeFailure => 'Verifique o comando do motor e os seus arquivos.';

  @override
  String get causeFalseClaim =>
      'O motor aplica as regras deste jogo de modo diferente da Akhara.';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine não inclui $game entre os jogos que joga.';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine está configurado para $value, não para $game: verifique a variante nas configurações dele.';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine não conhece o roque do Chess960 (não tem a opção UCI_Chess960).';
  }

  @override
  String warnFailures(String ending) {
    return 'Segunda falha seguida: $ending.';
  }

  @override
  String get warnHeld => 'Retomar o torneio ou parar?';

  @override
  String get tryIt => 'Experimentar';

  @override
  String get mode => 'Modo';

  @override
  String get modeQuick => 'Partida rápida';

  @override
  String get modeExact => 'Comparação exata';

  @override
  String get modeNewVersion => 'Nova versão';

  @override
  String get modeQuickHint =>
      'Quatro partidas para cada par de motores, uma de cada vez: ver quem joga melhor.';

  @override
  String get modeExactHint =>
      '200 partidas para cada par: a diferença de força com cerca de ±40 Elo de precisão.';

  @override
  String get modeNewVersionHint =>
      'Dois motores, a nova versão primeiro: o confronto para sozinho assim que a resposta fica clara.';

  @override
  String get modeOwnHint =>
      'Configurações próprias. Um modo substitui as rodadas, a adjudicação e o SPRT.';

  @override
  String get advanced => 'Avançado';

  @override
  String get advancedHint => 'Adjudicação, SPRT, margem de tempo, arquivo PGN';

  @override
  String get openingsBuiltIn => 'Aberturas incluídas';

  @override
  String get openingsPieces17 => 'Formações das 17 peças';

  @override
  String get openingsHint =>
      'Cada abertura é jogada duas vezes com as cores trocadas. Sem aberturas, os motores costumam repetir a mesma partida.';

  @override
  String get openingsNone =>
      'Este jogo não tem aberturas incluídas. Sem um arquivo, os motores costumam repetir a mesma partida.';

  @override
  String get problemEngineTimeControl =>
      'O controle de tempo próprio de um motor está errado: escreva segundos + incremento, com ponto, ex. 10+0.1.';

  @override
  String get problemTimeControl =>
      'Controle de tempo: escreva segundos + incremento, com ponto, ex. 10+0.1.';

  @override
  String get problemSeed =>
      'Semente: um número inteiro de até 19 algarismos, ou vazio.';

  @override
  String get problemOpeningsFile =>
      'Aberturas: escolha um arquivo que exista ou outras aberturas.';

  @override
  String get problemSprtBounds =>
      'SPRT: elo0 deve ser menor que elo1, e alpha e beta ficar entre 0 e 0.5.';

  @override
  String estimate(String games, String time) {
    return 'Partidas: $games · cerca de $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return 'Partidas: até $games · no máximo cerca de $time';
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
  String get history => 'Histórico';

  @override
  String get historyEmpty =>
      'Ainda não há torneios. Cada torneio fica guardado aqui desde a primeira partida terminada.';

  @override
  String get historyError => 'Não foi possível guardar o torneio';

  @override
  String get removeTournamentTitle => 'Remover o torneio?';

  @override
  String removeTournamentMessage(String date) {
    return 'O torneio de $date e as suas partidas serão removidos.';
  }

  @override
  String get statusInterrupted => 'Interrompido';

  @override
  String get guideLiveResultsFour =>
      'O Histórico no menu principal guarda cada torneio com a classificação, as configurações e as partidas, mesmo depois de fechar o aplicativo.';

  @override
  String get limitClock => 'Relógio';

  @override
  String get limitNodes => 'Nós por lance';

  @override
  String get limitNodesHint =>
      'Sem relógio: cada motor analisa este número de posições por lance, então os resultados não dependem da carga do computador. Apenas motores UCI.';

  @override
  String nodesValue(String nodes) {
    return '$nodes nós por lance';
  }

  @override
  String estimateGames(String games) {
    return 'Partidas: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return 'Partidas: até $games';
  }

  @override
  String get problemNodesNeedUci =>
      'Nós por lance exigem motores UCI: o xboard não tem esse limite. Escolha um relógio.';

  @override
  String warnPgnUnwritten(String file) {
    return 'Não é possível gravar $file: o disco está cheio? As partidas estão guardadas e serão gravadas assim que possível.';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file está incompleto: não foi possível gravar as últimas partidas. Salve o PGN com o botão abaixo ou pelo Histórico.';
  }
}
