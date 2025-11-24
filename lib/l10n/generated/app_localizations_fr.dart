// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Morpion';

  @override
  String get language => 'Langue';

  @override
  String get modeLabel => 'Mode';

  @override
  String get vsAi => 'Contre l’IA';

  @override
  String get localDuel => 'Duel local';

  @override
  String get difficultyLabel => 'Difficulté';

  @override
  String get easyLabel => 'Facile';

  @override
  String get mediumLabel => 'Intermédiaire';

  @override
  String get hardLabel => 'Difficile';

  @override
  String get gameModeDescription =>
      'Jouez en solo contre une IA adaptative ou défiez un ami sur le même appareil.';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsDescription =>
      'Personnalisez votre expérience, suivez les scores et gérez les manches.';

  @override
  String get quickActionsLabel => 'Gestion des manches';

  @override
  String get preferencesLabel => 'Préférences';

  @override
  String get startingPlayerLabel => 'Joueur qui commence';

  @override
  String get resetRound => 'Rejouer la manche';

  @override
  String get newMatch => 'Nouvelle partie';

  @override
  String get scoreboardTitle => 'Score';

  @override
  String get currentTurn => 'Tour';

  @override
  String get playerOne => 'Joueur X';

  @override
  String get playerTwo => 'Joueur O';

  @override
  String get humanLabel => 'Vous';

  @override
  String get aiLabel => 'IA';

  @override
  String get aiThinking => 'IA en réflexion…';

  @override
  String get tapToPlay => 'Touchez une case pour jouer';

  @override
  String get draw => 'Égalité';

  @override
  String victoryMessage(String playerName) {
    return '$playerName gagne !';
  }

  @override
  String emptyTile(int position) {
    return 'Case vide $position';
  }

  @override
  String tileWithSymbol(int position, String symbol) {
    return 'Case $position avec $symbol';
  }

  @override
  String errorInvalidIndex(int index) {
    return 'Case invalide ($index).';
  }

  @override
  String errorCellOccupied(int index) {
    return 'La case $index est déjà occupée.';
  }

  @override
  String get errorBoardFull => 'Le plateau est plein.';

  @override
  String get errorInvalidMove => 'Coup invalide. Réessayez.';

  @override
  String get errorUnexpected => 'Une erreur est survenue. Réessayez.';

  @override
  String get toastRoundReset => 'Manche réinitialisée.';

  @override
  String get toastNewMatch => 'Nouvelle partie lancée.';

  @override
  String get toastStarterToggled => 'Joueur de départ modifié.';

  @override
  String toastVictory(String playerName) {
    return '$playerName remporte la manche !';
  }

  @override
  String get toastDraw => 'La manche est nulle.';

  @override
  String get toastError => 'Action impossible.';
}
