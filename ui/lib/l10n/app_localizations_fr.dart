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
      'Secondes + incrément ; vide = celle du tournoi';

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
  String get guideFeatureEngines => 'Moteurs UCI';

  @override
  String get guideFeatureLive => 'Classement en direct';

  @override
  String get guideOverviewTitle =>
      'Une arène où les moteurs d\'échecs s\'affrontent.';

  @override
  String get guideOverviewBody =>
      'Akhara organise des matchs et des tournois entre moteurs UCI sur la base de 17 pièces ; il ne joue pas lui-même. L\'arbitre vérifie chaque coup, vous suivez les parties en direct et les gardez en PGN.';

  @override
  String get guideHighlightOne =>
      'Ajoutez un moteur une fois dans Moteurs : Akhara lit ses options UCI et garde vos réglages.';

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
      'Un moteur est un programme qui parle UCI. Akhara le lance dans un processus à part, lit les options qu\'il propose, envoie celles que vous modifiez et le remplace s\'il tombe en panne.';

  @override
  String get guideEnginesStepsTitle => 'Ajouter un moteur';

  @override
  String get guideEnginesStepOne =>
      'Appuyez sur Ajouter un moteur et indiquez le nom et la commande : l\'exécutable et ses arguments, plus un dossier de travail s\'il en faut un.';

  @override
  String get guideEnginesStepTwo =>
      'Appuyez sur Lire les options du moteur : ses options UCI apparaissent en dessous, et celles que vous modifiez sont marquées d’un *.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish apprend les 17 pièces dans un fichier de variante : mettez VariantPath sur akhara17.ini et UCI_Variant sur akhara17, puis relisez les options.';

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
  String get guideTournamentGamesOne =>
      'Les rondes, et combien de parties se jouent en même temps.';

  @override
  String get guideTournamentGamesTwo =>
      'Cadence en secondes + incrément, p. ex. 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Ouvertures depuis un fichier FEN ou EPD, dans l\'ordre ou mélangées selon la graine ; vide = la position orthodoxe.';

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
}
