// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get boardSection => 'Échiquier';

  @override
  String get piecesSection => 'Pièces';

  @override
  String get cancel => 'Annuler';

  @override
  String get classic => 'Classique';

  @override
  String get contrast => 'Contraste';

  @override
  String get cream => 'Crème';

  @override
  String get docs => 'Documentation';

  @override
  String get emerald => 'Émeraude';

  @override
  String get language => 'Langue';

  @override
  String get languageSystemDefault => 'Langue du système';

  @override
  String get lavender => 'Lavande';

  @override
  String get mahogany => 'Acajou';

  @override
  String get mainMenuGames => 'Parties';

  @override
  String get midnight => 'Minuit';

  @override
  String get mint => 'Menthe';

  @override
  String get mist => 'Brume';

  @override
  String get moveHistoryTitle => 'Historique des coups';

  @override
  String get moveListEmpty => 'Les coups s\'afficheront ici';

  @override
  String get ocean => 'Océan';

  @override
  String get options => 'Options';

  @override
  String get paper => 'Papier';

  @override
  String get quickSelect => 'Sélection rapide';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get resetAllSettings => 'Réinitialiser tous les paramètres';

  @override
  String get resetSettingsMessage =>
      'Voulez-vous vraiment rétablir tous les paramètres par défaut ?';

  @override
  String get resetSettingsTitle => 'Réinitialiser les paramètres ?';

  @override
  String get rosewood => 'Palissandre';

  @override
  String get settings => 'Paramètres';

  @override
  String get sky => 'Ciel';

  @override
  String get slate => 'Ardoise';

  @override
  String get uiSection => 'Interface';

  @override
  String get walnut => 'Noyer';

  @override
  String get wood => 'Chêne';

  @override
  String get engines => 'Moteurs';

  @override
  String get engine => 'Moteur';

  @override
  String get tournament => 'Tournoi';

  @override
  String get liveGames => 'Parties en direct';

  @override
  String get addEngine => 'Ajouter un moteur';

  @override
  String get noEnginesYet =>
      'Aucun moteur : ajoutez-en un avec « Ajouter un moteur ».';

  @override
  String get selectEngineHint =>
      'Choisissez un moteur à gauche pour le modifier.';

  @override
  String get noCommand => 'aucune commande';

  @override
  String get engineName => 'Nom';

  @override
  String get engineCommand => 'Commande (programme et arguments)';

  @override
  String get engineDirectory => 'Dossier de travail';

  @override
  String get engineOwnTimeControl => 'Cadence propre';

  @override
  String get engineOwnTimeControlHint =>
      'Secondes + incrément ; vide = celle du tournoi · nodes=100000';

  @override
  String get engineRestart => 'Nouveau processus à chaque partie';

  @override
  String get engineRestartSubtitle => 'Relancer le moteur pour chaque partie';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'Activé';

  @override
  String nnueOffSubtitle(String name) {
    return 'Désactivé : joue sous le nom « $name »';
  }

  @override
  String get readOptions => 'Lire les options du moteur';

  @override
  String get readOptionsAgain => 'Relire les options';

  @override
  String get readingOptions => 'Lecture des options…';

  @override
  String get uciOptions => 'Options UCI';

  @override
  String get uciOptionsHint =>
      'Les options modifiées (*) sont envoyées au moteur. Après avoir changé VariantPath, relisez les options.';

  @override
  String get remove => 'Supprimer';

  @override
  String get removeEngineTitle => 'Supprimer le moteur ?';

  @override
  String removeEngineMessage(String name) {
    return '$name sera retiré de la liste et du tournoi.';
  }

  @override
  String get choose => 'Choisir…';

  @override
  String get akharaBinary => 'Programme akhara';

  @override
  String get akharaBinaryAutomatic => 'Vide = trouvé automatiquement';

  @override
  String akharaUsing(String path) {
    return 'Utilise $path';
  }

  @override
  String get akharaNotFound => 'Introuvable : choisissez le programme akhara';

  @override
  String get playingEngines => 'Moteurs dans l’ordre de jeu';

  @override
  String get playingEnginesHint =>
      'Touchez un moteur pour l’ajouter ou le retirer. L’engrenage ouvre ses réglages ; le bouton copier en ajoute un second à régler autrement.';

  @override
  String get noEnginesForTournament =>
      'Aucun moteur : ajoutez-les dans Moteurs.';

  @override
  String ownTimeControlValue(String tc) {
    return 'Cadence propre $tc';
  }

  @override
  String get format => 'Format';

  @override
  String get roundRobin => 'Toutes rondes';

  @override
  String get gauntlet => 'Gauntlet';

  @override
  String get roundRobinHint => 'Chaque moteur joue contre tous les autres.';

  @override
  String get gauntletHint =>
      'Le premier moteur joue contre chacun des autres ; les autres ne jouent pas entre eux.';

  @override
  String get next => 'Suivant';

  @override
  String get gameSettings => 'Réglages des parties';

  @override
  String get games => 'Parties';

  @override
  String get engineSettingsHint =>
      'Touchez l’engrenage d’un moteur pour le régler ici : force, NNUE, autres options.';

  @override
  String get rounds => 'Rondes';

  @override
  String get gamesAtOnce => 'Parties simultanées';

  @override
  String get event => 'Événement';

  @override
  String get time => 'Temps';

  @override
  String get timeControl => 'Cadence';

  @override
  String get timeControlHint => 'Secondes + incrément, ex. 10+0.1';

  @override
  String get timeMargin => 'Marge (ms)';

  @override
  String get openings => 'Ouvertures';

  @override
  String get openingsFile => 'Fichier FEN / EPD';

  @override
  String get openingsFileHint => 'Vide = la position initiale orthodoxe';

  @override
  String get gameVariant => 'Jeu';

  @override
  String get akharaGame => 'Akhara : les 17 pièces';

  @override
  String get variantHint =>
      'Un autre jeu est arbitré par les règles de Fairy-Stockfish ; les moteurs UCI reçoivent UCI_Variant (et VariantPath), les moteurs xboard « variant NAME »';

  @override
  String get variantFile => 'Fichier de variantes';

  @override
  String get variantFileHint =>
      'Un variants.ini ; ses jeux s’ajoutent à la liste';

  @override
  String get randomOrder => 'Ordre aléatoire';

  @override
  String get randomOrderSubtitle =>
      'Mélanger les ouvertures une fois, selon la graine';

  @override
  String get seed => 'Graine';

  @override
  String get seedHint => 'Vide = aléatoire';

  @override
  String get adjudication => 'Arbitrage';

  @override
  String get adjudicationHint =>
      '0 = désactivé. Évaluations en centièmes de pion.';

  @override
  String get drawFromMove => 'Nulle à partir du coup';

  @override
  String get drawMoves => 'Nulle : coups';

  @override
  String get drawScore => 'Nulle : |évaluation|';

  @override
  String get resignMoves => 'Abandon : coups';

  @override
  String get resignScore => 'Abandon : évaluation';

  @override
  String get maxMoves => 'Coups maximum';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'Deux moteurs ; les rondes sont la limite haute';

  @override
  String get sprtGain => 'Gain';

  @override
  String get sprtNoRegression => 'Sans régression';

  @override
  String get sprtGainHint =>
      'Le premier moteur est-il plus fort que le second ? Pour un changement censé apporter de la force.';

  @override
  String get sprtNoRegressionHint =>
      'Le premier moteur n\'est-il pas plus faible que le second ? Pour une correction ou une simplification.';

  @override
  String get pgnFile => 'Ajouter les parties à';

  @override
  String get pgnFileHint =>
      'Vide = aucun ; Parties en direct peut aussi les enregistrer';

  @override
  String get tournamentRunning => 'Un tournoi est en cours.';

  @override
  String get problemNoAkhara =>
      'Programme akhara introuvable : indiquez son chemin dans Réglages.';

  @override
  String get problemTooFewEngines => 'Choisissez au moins deux moteurs.';

  @override
  String get problemSameName => 'Deux moteurs choisis portent le même nom.';

  @override
  String get problemSprtNeedsTwo => 'Le SPRT demande exactement deux moteurs.';

  @override
  String get problemMixedProtocols =>
      'Tous les moteurs doivent parler le même protocole : tous en UCI ou tous en xboard.';

  @override
  String get noTournamentYet =>
      'Aucun tournoi : configurez-en un dans Tournoi.';

  @override
  String get statusRunning => 'En cours';

  @override
  String get statusStarting => 'Démarrage';

  @override
  String get statusFinished => 'Terminé';

  @override
  String get statusStopped => 'Arrêté';

  @override
  String get statusPaused => 'En pause';

  @override
  String get statusFailed => 'Échec';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total parties';
  }

  @override
  String seedValue(int seed) {
    return 'Graine $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'Partie $number · ronde $round';
  }

  @override
  String get startPosition => 'Position initiale';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'Coup $number : $san ($ms ms)';
  }

  @override
  String get standings => 'Classement';

  @override
  String get pointsShort => 'Pts';

  @override
  String get winDrawLossShort => 'G-N-P';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis acceptée';
  }

  @override
  String get finishedGames => 'Parties jouées';

  @override
  String get stop => 'Arrêter';

  @override
  String get pauseTournament => 'Pause';

  @override
  String get resumeTournament => 'Reprendre';

  @override
  String get savePgn => 'Enregistrer le PGN';

  @override
  String get startTournament => 'Lancer';

  @override
  String get skipOnboarding => 'Passer';

  @override
  String get onboardingTabOverview => 'Aperçu';

  @override
  String get onboardingTabPieces => 'Pièces';

  @override
  String get onboardingSectionsLabel => 'Sections';

  @override
  String get onboardingOverviewHighlightsTitle => 'À quoi s\'attendre';

  @override
  String get onboardingPieceKnightLeaps => 'Sauts de cavalier';

  @override
  String get rulesAtAGlance => 'Les règles en bref';

  @override
  String get learnAkhara => 'Découvrir Akhara';

  @override
  String get guideFeaturePieces => '17 pièces';

  @override
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => 'Classement en direct';

  @override
  String get guideOverviewTitle =>
      'Une arène où les moteurs d\'échecs s\'affrontent.';

  @override
  String get guideOverviewBody =>
      'Akhara organise des matchs et des tournois entre moteurs UCI ou xboard, sur la base de 17 pièces ou dans toute variante de Fairy-Stockfish ; il ne joue pas lui-même. L\'arbitre vérifie chaque coup — Fairy-Stockfish y est intégré et arbitre chaque variante selon ses propres règles —, vous suivez les parties en direct et les gardez en PGN.';

  @override
  String get guideHighlightOne =>
      'Ajoutez un moteur une fois dans Moteurs, UCI ou xboard : Akhara lit ses options et garde vos réglages.';

  @override
  String get guideHighlightTwo =>
      'Préparez un tournoi toutes rondes ou un gauntlet dans Tournoi, puis appuyez sur Lancer.';

  @override
  String get guideHighlightThree =>
      'Suivez chaque partie dans Parties en direct : échiquier, pendules, classement avec Elo et le PGN à enregistrer.';

  @override
  String get guidePiecesTitle =>
      'Dix-sept pièces faites de trois éléments simples.';

  @override
  String get guidePiecesBody =>
      'Orthogonalement, une pièce ne bouge pas, avance d\'une case (W) ou d\'autant qu\'elle veut (R) ; en diagonale, pas du tout, d\'une case (F) ou d\'autant qu\'elle veut (B) ; et elle saute comme un cavalier (N) ou non. 3 × 3 × 2 − 1 = 17 : le roi, la dame, la tour, le fou et le cavalier, et douze autres.';

  @override
  String get guidePieceOrthStep => 'D\'une case orthogonalement (W)';

  @override
  String get guidePieceOrthSlide =>
      'D\'autant de cases qu\'elle veut orthogonalement (R)';

  @override
  String get guidePieceDiagStep => 'D\'une case en diagonale (F)';

  @override
  String get guidePieceDiagSlide =>
      'D\'autant de cases qu\'elle veut en diagonale (B)';

  @override
  String get guidePieceKnight => 'Saute comme un cavalier (N)';

  @override
  String get guidePieceRoyal => 'Royale : ne doit jamais rester en échec';

  @override
  String guidePieceLetter(String letter) {
    return 'Lettre FEN $letter';
  }

  @override
  String get guideStepsAndSlides => 'Pas et glissements';

  @override
  String get guideRuleOne =>
      'Pour le reste, les règles des échecs : échec, mat, pat et répétition comme d’habitude.';

  @override
  String get guideRuleTwo =>
      'Un camp qui ne commence pas avec l\'armée orthodoxe joue selon les règles de variante : pas de roque, les pions se promeuvent aussi en A, C et M, et chaque pion peut avancer une fois de deux cases depuis n\'importe quelle rangée.';

  @override
  String get guideRuleThree =>
      'Les pions ne se promeuvent jamais en l\'une des neuf nouvelles pièces ; quand elles sont sur l\'échiquier, les règles des cinquante coups et du matériel insuffisant ne s\'appliquent pas.';

  @override
  String get guideEnginesTitle =>
      'Ajoutez un moteur une fois, utilisez-le dans chaque tournoi.';

  @override
  String get guideEnginesBody =>
      'Un moteur est un programme qui parle UCI ou xboard. Akhara le lance dans un processus à part, lit les options qu\'il propose, envoie celles que vous modifiez et le remplace s\'il tombe en panne.';

  @override
  String get guideEnginesStepsTitle => 'Ajouter un moteur';

  @override
  String get guideEnginesStepOne =>
      'Appuyez sur Ajouter un moteur et choisissez le fichier du programme : Akhara trouve son protocole (UCI ou xboard), son nom et ses options. S\'il lui faut des arguments, ajoutez-les à la commande.';

  @override
  String get guideEnginesStepTwo =>
      'Les options (UCI option, xboard feature option) apparaissent en dessous, et celles que vous modifiez sont marquées d’un *. Relire les options interroge de nouveau le moteur.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish apprend les 17 pièces dans un fichier de variante : mettez VariantPath sur akhara17.ini et UCI_Variant sur akhara17sides, puis relisez les options. En xboard : VariantPath de même et Variante sur akhara17sides.';

  @override
  String get guideEnginesStepFour =>
      'Un moteur peut avoir sa propre cadence, repartir de zéro à chaque partie ou jouer sans NNUE sous son propre nom.';

  @override
  String get guideTournamentTitle => 'Un tournoi en deux étapes.';

  @override
  String get guideTournamentBody =>
      'D\'abord le format et les moteurs qui jouent, puis les réglages des parties. Lancer devient doré dès que tout est prêt.';

  @override
  String get guideTournamentEnginesTitle => 'Format et moteurs';

  @override
  String get guideTournamentEnginesOne =>
      'Toutes rondes : chaque moteur joue contre tous les autres. Gauntlet : le premier moteur joue contre chacun des autres.';

  @override
  String get guideTournamentEnginesTwo =>
      'Touchez un moteur pour l\'ajouter ou le retirer. L\'engrenage ouvre ses réglages à côté de la liste ; le bouton de copie en ajoute un second avec d\'autres réglages, par exemple sans NNUE.';

  @override
  String get guideTournamentGamesGame =>
      'Jeu : la base de 17 pièces ou toute variante de Fairy-Stockfish, intégrée ou d\'un variants.ini. Les règles de Fairy-Stockfish l\'arbitrent, et les moteurs reçoivent le jeu : UCI_Variant et VariantPath, ou variant en xboard.';

  @override
  String get guideTournamentGamesOne =>
      'Les rondes, et combien de parties se jouent en même temps.';

  @override
  String get guideTournamentGamesTwo =>
      'Cadence en secondes + incrément, p. ex. 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Ouvertures : celles d\'Akhara, les armées des 17 pièces ou un fichier FEN ou EPD, dans l\'ordre ou mélangées selon la graine.';

  @override
  String get guideTournamentGamesFour =>
      'L\'arbitrage termine tôt les parties claires : nulle ou abandon une fois que les évaluations concordent pendant un certain nombre de coups.';

  @override
  String get guideTournamentGamesFive =>
      'Le SPRT à deux moteurs arrête le match dès que le test a tranché.';

  @override
  String get guideLiveTitle =>
      'Regardez chaque partie pendant qu’elle se joue.';

  @override
  String get guideLiveBody =>
      'Parties en direct montre le tournoi en cours : l\'échiquier de la partie choisie, les deux pendules, les coups et le classement à mesure qu\'il change.';

  @override
  String get guideLiveResultsTitle => 'Classement et résultats';

  @override
  String get guideLiveResultsOne =>
      'Le classement donne les points, victoires-nulles-défaites et l\'Elo avec sa marge d\'erreur ; avec le SPRT, une barre montre où en est le test.';

  @override
  String get guideLiveResultsTwo =>
      'Les parties terminées s\'ajoutent à un tableau ; touchez-en une pour la rejouer sur l\'échiquier.';

  @override
  String get guideLiveResultsThree =>
      'Pause suspend le tournoi et Arrêter le termine ; Enregistrer le PGN garde les parties terminées.';

  @override
  String get guideLiveKeysTitle => 'Clavier';

  @override
  String get guideLiveKeysOne =>
      '← et → parcourent les coups ; Début et Fin vont au départ et au dernier coup.';

  @override
  String get guideLiveKeysTwo =>
      'Espace fige l\'échiquier sur le coup actuel, ou suit de nouveau la partie.';

  @override
  String get engineProtocol => 'Protocole';

  @override
  String get engineVariant => 'Variante';

  @override
  String get engineVariantHint =>
      'xboard : envoyé comme « variant NAME » avant chaque partie';

  @override
  String get onboardingTabProtocols => 'Protocoles';

  @override
  String get guideProtocolsTitle => 'Les commandes entre Akhara et un moteur.';

  @override
  String get guideProtocolsBody =>
      'Chaque moteur parle UCI ou xboard (CECP), selon son Protocole ; les coups circulent dans les deux sens en coordonnées (e2e4, e7e8q, e1g1). Toutes les commandes des deux protocoles : un point plein signale ce qu\'Akhara utilise, un point creux ce qu\'il n\'utilise pas.';

  @override
  String get guideTermsTab => 'Termes';

  @override
  String get guideTermsTitle =>
      'Les mots des matchs de moteurs, en langage simple.';

  @override
  String get guideTermsBody =>
      'Ce que signifient les réglages, le classement et la barre du test, et les règles des échecs qui terminent une partie.';

  @override
  String get termSprt =>
      'Test séquentiel du rapport de probabilités : un match de deux moteurs qui s\'arrête dès que le résultat est clair, au lieu d\'un nombre fixe de parties.';

  @override
  String get termHypotheses =>
      'Les deux réponses entre lesquelles le test choisit. H0 : le premier moteur n\'est plus fort que le second que de elo0 ; H1 : de elo1.';

  @override
  String get termBounds =>
      'Les bornes, en Elo, pour le premier moteur. [0, 5] demande si une nouvelle version progresse ; [-5, 0], si elle n\'est pas plus faible. Plus les bornes sont proches, plus il faut de parties.';

  @override
  String get termErrors =>
      'Les risques admis de verdict erroné : alpha, accepter H1 alors que H0 est vraie ; beta, accepter H0 alors que H1 est vraie. 0.05, c\'est 5 %.';

  @override
  String get termLlr =>
      'Logarithme du rapport de vraisemblance : à quel point les parties parlent pour H1 contre H0. À la borne supérieure, H1 est acceptée, à l\'inférieure, H0 ; avec alpha et beta à 0.05, elles valent ±2.94. La barre des parties en direct le montre.';

  @override
  String get termRounds =>
      'Avec le SPRT, la durée maximale du match. Si elles s\'épuisent avant qu\'une borne soit atteinte, le test ne donne pas de verdict.';

  @override
  String get termElo =>
      'Écart de force calculé d\'après le score : 0 pour 50 %, +100 pour environ 64 %, +200 pour environ 76 %. Au classement, par rapport aux adversaires du moteur dans ce tournoi.';

  @override
  String get termMargin =>
      'L\'erreur de l\'Elo, à 95 % de confiance. Tant qu\'elle dépasse l\'Elo lui-même, le résultat ne montre pas encore qui est le plus fort.';

  @override
  String get termWdl =>
      'Victoires, nulles et défaites. Une victoire vaut 1 point, une nulle ½.';

  @override
  String get termLos =>
      'Probabilité de supériorité : la chance que le moteur soit plus fort que ses adversaires, d\'après ses victoires et défaites. La ligne de commande akhara l\'affiche.';

  @override
  String get termTimeControl =>
      'Le temps dont dispose chaque moteur. 10+0.1 : 10 secondes pour la partie et 0.1 de plus à chaque coup.';

  @override
  String get termTimeMargin =>
      'De combien un moteur peut dépasser son temps avant de perdre à la pendule.';

  @override
  String get termOpenings =>
      'Positions de départ des parties, pour qu\'elles diffèrent. Chacune est jouée deux fois en inversant les couleurs, si bien qu\'aucun moteur n\'en profite.';

  @override
  String get termAdjudication =>
      'Fin anticipée d\'une partie d\'après les évaluations des moteurs : nulle quand les deux voient l\'égalité, défaite pour celui qui juge sa position perdue.';

  @override
  String get termCp =>
      'Centipion, un centième de pion : une évaluation de 150 est un avantage d\'un pion et demi.';

  @override
  String get termNnue =>
      'Petit réseau de neurones avec lequel un moteur évalue les positions, sur le processeur. Sans lui, le moteur utilise son évaluation écrite à la main, s\'il en a une.';

  @override
  String get termDepthName => 'Profondeur';

  @override
  String get termDepth =>
      'Combien de demi-coups le moteur a calculés à l\'avance. Un demi-coup est le coup d\'un seul camp.';

  @override
  String get termFen =>
      'Une position en une ligne de texte : les pièces, le trait, les droits de roque. EPD est la même chose avec des annotations, pour les listes d\'ouvertures.';

  @override
  String get termPgn =>
      'Format texte des parties : joueurs, résultat et coups. Tous les programmes d\'échecs le lisent.';

  @override
  String get termsChessTitle => 'Règles des échecs';

  @override
  String get termStalemateName => 'Pat';

  @override
  String get termStalemate =>
      'Le camp au trait n\'a aucun coup légal et n\'est pas en échec : nulle.';

  @override
  String get termRepetitionName => 'Triple répétition';

  @override
  String get termRepetition =>
      'La même position se présente pour la troisième fois : nulle.';

  @override
  String get termFiftyName => 'Règle des cinquante coups';

  @override
  String get termFifty =>
      'Cinquante coups de chaque camp sans prise ni coup de pion : nulle.';

  @override
  String get termMaterialName => 'Matériel insuffisant';

  @override
  String get termMaterial =>
      'Aucun camp n\'a plus de quoi mater, par exemple roi contre roi : nulle.';

  @override
  String get termPromotionName => 'Promotion';

  @override
  String get termPromotion =>
      'Un pion qui atteint la dernière rangée devient une autre pièce.';

  @override
  String get termCastlingName => 'Roque';

  @override
  String get termCastling =>
      'Le roi et une tour se déplacent ensemble, si aucun des deux n\'a bougé, que rien ne les sépare et que le roi ne passe pas par un échec.';

  @override
  String get termEnPassantName => 'Prise en passant';

  @override
  String get termEnPassant =>
      'Un pion qui vient d\'avancer de deux cases peut être pris comme s\'il n\'avait avancé que d\'une, au coup suivant seulement.';

  @override
  String get protoUciToEngine => 'UCI : vers le moteur';

  @override
  String get protoUciFromEngine => 'UCI : du moteur';

  @override
  String get protoXboardToEngine => 'xboard : vers le moteur';

  @override
  String get protoXboardFromEngine => 'xboard : du moteur';

  @override
  String get protoXboardFeatures => 'xboard : features (capacités)';

  @override
  String get protoUci1 =>
      'passer en UCI ; le moteur répond id, option et uciok';

  @override
  String get protoUci2 => 'informations supplémentaires du moteur';

  @override
  String get protoUci3 => 'attendre que le moteur soit prêt (readyok)';

  @override
  String get protoUci4 =>
      'régler une option ; Akhara envoie celles que vous avez modifiées';

  @override
  String get protoUci5 => 'enregistrer un moteur protégé';

  @override
  String get protoUci6 => 'la position suivante vient d\'une nouvelle partie';

  @override
  String get protoUci7 =>
      'la position ; Akhara envoie fen et tous les coups depuis le début';

  @override
  String get protoUci8 =>
      'chercher avec les deux pendules et incréments en millisecondes';

  @override
  String get protoUci9 => 'coups jusqu\'au prochain contrôle';

  @override
  String get protoUci10 =>
      'chercher jusqu\'à une profondeur, un nombre de nœuds ou un mat';

  @override
  String get protoUci11 => 'chercher exactement ce temps';

  @override
  String get protoUci12 => 'chercher jusqu\'à stop';

  @override
  String get protoUci13 => 'ne chercher que ces coups';

  @override
  String get protoUci14 => 'réfléchir sur le temps adverse';

  @override
  String get protoUci15 => 'arrêter la recherche maintenant';

  @override
  String get protoUci16 => 'l\'adversaire a joué le coup attendu';

  @override
  String get protoUci17 =>
      'quitter ; Akhara arrête le processus une demi-seconde plus tard';

  @override
  String get protoUci18 => 'nom et auteur du moteur';

  @override
  String get protoUci19 => 'fin de la poignée de main';

  @override
  String get protoUci20 => 'réponse à isready';

  @override
  String get protoUci21 => 'une option : check, spin, combo, string ou button';

  @override
  String get protoUci22 => 'le coup ; l\'arbitre le vérifie';

  @override
  String get protoUci23 => 'la réponse attendue ; ignorée';

  @override
  String get protoUci24 =>
      'l\'évaluation ; la dernière avant le coup compte pour l\'arbitrage';

  @override
  String get protoUci25 => 'marque l\'évaluation comme borne ; marque ignorée';

  @override
  String get protoUci26 => 'profondeur de recherche';

  @override
  String get protoUci27 => 'temps, nœuds et vitesse';

  @override
  String get protoUci28 => 'la ou les variantes principales';

  @override
  String get protoUci29 => 'le coup cherché en ce moment';

  @override
  String get protoUci30 => 'remplissage du hash, accès aux tables, charge CPU';

  @override
  String get protoUci31 => 'texte libre';

  @override
  String get protoUci32 => 'réfutations et lignes en cours';

  @override
  String get protoUci33 => 'état de la protection et de l\'enregistrement';

  @override
  String get protoXb1 => 'passer en mode xboard';

  @override
  String get protoXb2 =>
      'version du protocole ; Akhara envoie 2 et attend les features 2 s ; aucune : version 1';

  @override
  String get protoXb3 => 'réponse à une feature ; Akhara les accepte toutes';

  @override
  String get protoXb4 => 'nouvelle partie depuis la position initiale';

  @override
  String get protoXb5 => 'jouer cette variante';

  @override
  String get protoXb6 =>
      'jouer les coups reçus sans réfléchir ; Akhara garde ici un moteur de version 2';

  @override
  String get protoXb7 => 'réfléchir et jouer pour le camp au trait';

  @override
  String get protoXb8 => 'jouer l\'autre camp et attendre';

  @override
  String get protoXb9 =>
      'protocole 1 : fixer le camp au trait et celui du moteur';

  @override
  String get protoXb10 => 'cadence ; Akhara envoie level 0 MIN:SS INC';

  @override
  String get protoXb11 => 'secondes fixes par coup / profondeur fixe';

  @override
  String get protoXb12 => 'compter le temps en nœuds';

  @override
  String get protoXb13 => 'sa pendule et celle de l\'adversaire en centièmes';

  @override
  String get protoXb14 => 'le coup adverse ; en SAN après san=1';

  @override
  String get protoXb15 => 'jouer maintenant';

  @override
  String get protoXb16 => 'attendre pong N';

  @override
  String get protoXb17 => 'l\'adversaire propose la nulle';

  @override
  String get protoXb18 => 'la partie est finie';

  @override
  String get protoXb19 =>
      'poser la position ; Akhara l\'envoie si le départ n\'est pas orthodoxe';

  @override
  String get protoXb20 => 'protocole 1 : poser une position pièce par pièce';

  @override
  String get protoXb21 => 'un conseil / les coups du livre';

  @override
  String get protoXb22 => 'reprendre un / deux coups';

  @override
  String get protoXb23 =>
      'réflexion sur le temps adverse oui / non ; Akhara envoie easy';

  @override
  String get protoXb24 => 'sortie de réflexion oui / non ; Akhara envoie post';

  @override
  String get protoXb25 => 'mode analyse et sa sortie';

  @override
  String get protoXb26 => 'sur l\'adversaire et le serveur d\'échecs';

  @override
  String get protoXb27 => 'suspendre et reprendre';

  @override
  String get protoXb28 => 'mémoire, threads, tables de finales';

  @override
  String get protoXb29 =>
      'régler une option ; Akhara envoie celles modifiées, une case en 1 ou 0';

  @override
  String get protoXb30 => 'extras d\'analyse et de surlignage';

  @override
  String get protoXb31 => 'quitter';

  @override
  String get protoXb32 => 'les capacités du moteur ; voir plus bas';

  @override
  String get protoXb33 =>
      'le coup : coordonnées, O-O ou SAN ; Akhara le traduit';

  @override
  String get protoXb34 =>
      'sortie de réflexion : évaluation en centipions, 100000+N est mat en N';

  @override
  String get protoXb35 => 'réponse à ping';

  @override
  String get protoXb36 => 'le moteur abandonne et perd';

  @override
  String get protoXb37 =>
      'une réclamation de résultat ; au lieu d\'un coup, elle perd comme fausse';

  @override
  String get protoXb38 => 'propose la nulle ; ignoré';

  @override
  String get protoXb39 =>
      'le moteur refuse un coup accepté par l\'arbitre ; il perd';

  @override
  String get protoXb40 => 'une commande inconnue du moteur ; ignorée';

  @override
  String get protoXb41 => 'réponse à hint';

  @override
  String get protoXb42 => 'messages et questions à l\'utilisateur';

  @override
  String get protoXb43 => 'messages sur un serveur d\'échecs';

  @override
  String get protoXb44 =>
      'surlignages et mise en place de variante pour la GUI';

  @override
  String get protoXb45 => '1 : le moteur répond à ping';

  @override
  String get protoXb46 => '1 : setboard au lieu de edit';

  @override
  String get protoXb47 => '1 : les coups arrivent en usermove MOVE';

  @override
  String get protoXb48 => '1 : coups en SAN dans les deux sens';

  @override
  String get protoXb49 => 'nom du moteur';

  @override
  String get protoXb50 => 'une option, p. ex. Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0 : un nouveau processus par partie';

  @override
  String get protoXb52 => '0 : attendre plus, 1 : features complètes';

  @override
  String get protoXb53 =>
      '0 : pas de time ni otim ; Akhara les envoie quand même';

  @override
  String get protoXb54 => 'lesquelles de ces commandes le moteur connaît';

  @override
  String get protoXb55 => 's\'il veut white/black, ics et name';

  @override
  String get protoXb56 => 'signaux attendus par le moteur';

  @override
  String get protoXb57 => 'les variantes que joue le moteur';

  @override
  String get protoXb58 => 'lesquels de ces réglages le moteur accepte';

  @override
  String get protoXb59 => 'si le moteur connaît ces extras';

  @override
  String get evalWhiteBetter => 'Les Blancs sont mieux';

  @override
  String get evalBlackBetter => 'Les Noirs sont mieux';

  @override
  String get evalLevel => 'Égalité';

  @override
  String evalDepth(int depth) {
    return 'profondeur $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get about => 'À propos';

  @override
  String get aboutLicenseTitle => 'Licence';

  @override
  String get aboutLicenseBody =>
      'Akhara est un logiciel libre sous la GNU General Public License, version 3. Vous pouvez l\'utiliser, l\'étudier, le partager et le modifier ; les copies et les versions modifiées restent sous la même licence. Il est fourni sans aucune garantie.';

  @override
  String get thirdPartyLicenses => 'Licences tierces';

  @override
  String get contributors => 'Contributeurs';

  @override
  String get contributorAuthor => 'auteur';

  @override
  String get contributorNotation =>
      'la notation FEN des pions non joués et des promotions';

  @override
  String get contributorFairyStockfish =>
      'Fairy-Stockfish, intégré à l\'arbitre';

  @override
  String get contributorConsultant => 'consultant';

  @override
  String get reportProblem => 'Signaler un problème';

  @override
  String reportProblemBody(String address) {
    return 'Écrivez à $address : ce que vous avez fait, ce qui s’est passé et ce que vous attendiez. Si c’est arrivé pendant une partie, envoyez aussi son PGN : « Écrire avec le PGN » met les parties du dernier tournoi dans le message, ou joignez le fichier enregistré avec « Enregistrer le PGN ».';
  }

  @override
  String get writeLetter => 'Écrire un message';

  @override
  String get writeLetterWithPgn => 'Écrire avec le PGN';

  @override
  String get mailBodyTemplate =>
      'Ce que j’ai fait :\n\nCe qui s’est passé :\n\nCe que j’attendais :\n';

  @override
  String get mailPgnInClipboard =>
      'Le PGN est trop long pour le message : il est dans le presse-papiers, collez-le sous « PGN: ».';

  @override
  String mailNoClient(String address) {
    return 'Aucune application de messagerie ne s’est ouverte : l’adresse $address est dans le presse-papiers.';
  }

  @override
  String get endCheckmate => 'Échec et mat';

  @override
  String endResignAdjudicated(String engine) {
    return 'Arbitrage : $engine a signalé une position perdue';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine a joué un coup illégal : $move';
  }

  @override
  String endTime(String engine) {
    return '$engine a dépassé son temps';
  }

  @override
  String endFailure(String engine) {
    return '$engine a cessé de fonctionner';
  }

  @override
  String endResigned(String engine) {
    return '$engine a abandonné';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine a réclamé un résultat que les règles ne donnent pas : $claim';
  }

  @override
  String get endVariantRule => 'Règle propre au jeu';

  @override
  String get causeFirstMove =>
      'Échec dès son premier coup : il ne connaît sans doute pas ce jeu ou cette position de départ.';

  @override
  String get causeIllegal =>
      'C\'est en général un réglage qui ne convient pas à ce jeu, ou un bogue du moteur.';

  @override
  String get causeTime =>
      'S\'il n\'a que quelques millisecondes de retard, augmentez la marge de temps.';

  @override
  String get causeFailure => 'Vérifiez la commande du moteur et ses fichiers.';

  @override
  String get causeFalseClaim =>
      'Le moteur applique les règles de ce jeu autrement qu\'Akhara.';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine ne cite pas $game parmi les jeux qu\'il joue.';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine est réglé sur $value, pas sur $game : vérifiez la variante dans ses réglages.';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine ne connaît pas le roque de Chess960 (pas d\'option UCI_Chess960).';
  }

  @override
  String warnFailures(String ending) {
    return 'Deuxième défaillance de suite : $ending.';
  }

  @override
  String get warnHeld => 'Reprendre le tournoi ou l\'arrêter ?';

  @override
  String get tryIt => 'Essayer';

  @override
  String get mode => 'Mode';

  @override
  String get modeQuick => 'Match rapide';

  @override
  String get modeExact => 'Comparaison précise';

  @override
  String get modeNewVersion => 'Nouvelle version';

  @override
  String get modeQuickHint =>
      'Quatre parties par paire de moteurs, l\'une après l\'autre : voir qui joue le mieux.';

  @override
  String get modeExactHint =>
      '200 parties par paire : l\'écart de force à environ ±40 Elo près.';

  @override
  String get modeNewVersionHint =>
      'Deux moteurs, la nouvelle version en premier : le match s\'arrête de lui-même dès que la réponse est claire.';

  @override
  String get modeOwnHint =>
      'Vos propres réglages. Un mode remplace les rondes, l\'arbitrage et le SPRT.';

  @override
  String get advanced => 'Avancé';

  @override
  String get advancedHint => 'Arbitrage, SPRT, marge de temps, fichier PGN';

  @override
  String get openingsBuiltIn => 'Ouvertures intégrées';

  @override
  String get openingsPieces17 => 'Armées des 17 pièces';

  @override
  String get openingsHint =>
      'Chaque ouverture est jouée deux fois, couleurs inversées. Sans ouvertures, les moteurs répètent souvent la même partie.';

  @override
  String get openingsNone =>
      'Ce jeu n\'a pas d\'ouvertures intégrées. Sans fichier, les moteurs répètent souvent la même partie.';

  @override
  String get problemEngineTimeControl =>
      'La cadence propre d’un moteur est incorrecte : écrivez secondes + incrément, avec un point, ex. 10+0.1.';

  @override
  String get problemTimeControl =>
      'Cadence : écrivez secondes + incrément, avec un point, ex. 10+0.1.';

  @override
  String get problemSeed =>
      'Graine : un nombre entier de 19 chiffres au plus, ou vide.';

  @override
  String get problemOpeningsFile =>
      'Ouvertures : choisissez un fichier existant ou d’autres ouvertures.';

  @override
  String get problemSprtBounds =>
      'SPRT : elo0 doit être inférieur à elo1, alpha et beta entre 0 et 0.5.';

  @override
  String estimate(String games, String time) {
    return 'Parties : $games · environ $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return 'Parties : jusqu’à $games · au plus environ $time';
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
    return '$n j';
  }

  @override
  String get history => 'Historique';

  @override
  String get historyEmpty =>
      'Pas encore de tournoi. Chaque tournoi est gardé ici dès sa première partie terminée.';

  @override
  String get historyError => 'Le tournoi n’a pas pu être enregistré';

  @override
  String get removeTournamentTitle => 'Supprimer le tournoi ?';

  @override
  String removeTournamentMessage(String date) {
    return 'Le tournoi du $date et ses parties seront supprimés.';
  }

  @override
  String get statusInterrupted => 'Interrompu';

  @override
  String get guideLiveResultsFour =>
      'L’Historique du menu principal garde chaque tournoi avec son classement, ses réglages et ses parties, même une fois l’application fermée.';

  @override
  String get limitClock => 'Pendule';

  @override
  String get limitNodes => 'Nœuds par coup';

  @override
  String get limitNodesHint =>
      'Sans pendule : chaque moteur examine ce nombre de positions par coup, les résultats ne dépendent donc pas de la charge de l’ordinateur. Moteurs UCI uniquement.';

  @override
  String nodesValue(String nodes) {
    return '$nodes nœuds par coup';
  }

  @override
  String estimateGames(String games) {
    return 'Parties : $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return 'Parties : jusqu’à $games';
  }

  @override
  String get problemNodesNeedUci =>
      'Les nœuds par coup demandent des moteurs UCI : xboard n’a pas cette limite. Choisissez une pendule.';

  @override
  String warnPgnUnwritten(String file) {
    return 'Impossible d’écrire $file : le disque est-il plein ? Les parties sont conservées et seront écrites dès que possible.';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file est incomplet : les dernières parties n’ont pas pu être écrites. Enregistrez le PGN avec le bouton ci-dessous ou depuis l’Historique.';
  }
}
