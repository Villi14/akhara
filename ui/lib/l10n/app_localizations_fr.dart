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
}
