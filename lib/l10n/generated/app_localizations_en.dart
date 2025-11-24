// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Tic Tac Toe';

  @override
  String get language => 'Language';

  @override
  String get modeLabel => 'Mode';

  @override
  String get vsAi => 'Play vs AI';

  @override
  String get localDuel => 'Local duel';

  @override
  String get difficultyLabel => 'Difficulty';

  @override
  String get easyLabel => 'Easy';

  @override
  String get mediumLabel => 'Medium';

  @override
  String get hardLabel => 'Hard';

  @override
  String get gameModeDescription =>
      'Play solo against our adaptive AI or challenge a friend on the same device.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsDescription =>
      'Customize how you play, track scores, and manage rounds.';

  @override
  String get quickActionsLabel => 'Round management';

  @override
  String get preferencesLabel => 'Preferences';

  @override
  String get startingPlayerLabel => 'Starting player';

  @override
  String get resetRound => 'Reset round';

  @override
  String get newMatch => 'New match';

  @override
  String get scoreboardTitle => 'Scoreboard';

  @override
  String get currentTurn => 'Turn';

  @override
  String get playerOne => 'Player X';

  @override
  String get playerTwo => 'Player O';

  @override
  String get humanLabel => 'You';

  @override
  String get aiLabel => 'AI';

  @override
  String get aiThinking => 'AI is thinking...';

  @override
  String get tapToPlay => 'Tap a tile to play';

  @override
  String get draw => 'Draw';

  @override
  String victoryMessage(String playerName) {
    return '$playerName wins!';
  }

  @override
  String emptyTile(int position) {
    return 'Empty tile $position';
  }

  @override
  String tileWithSymbol(int position, String symbol) {
    return 'Tile $position with $symbol';
  }

  @override
  String errorInvalidIndex(int index) {
    return 'Invalid tile ($index).';
  }

  @override
  String errorCellOccupied(int index) {
    return 'Tile $index is already taken.';
  }

  @override
  String get errorBoardFull => 'The board is full.';

  @override
  String get errorInvalidMove => 'Invalid move. Try again.';

  @override
  String get errorUnexpected => 'Something went wrong. Please try again.';

  @override
  String get toastRoundReset => 'Round reset.';

  @override
  String get toastNewMatch => 'New match started.';

  @override
  String get toastStarterToggled => 'Starting player changed.';

  @override
  String toastVictory(String playerName) {
    return '$playerName wins!';
  }

  @override
  String get toastDraw => 'It\'s a draw.';

  @override
  String get toastError => 'Unable to complete the action.';
}
