import 'package:equatable/equatable.dart';

import '../../../../l10n/l10n.dart';

enum GameFeedbackType { info, success, warning, error }

enum GameFeedbackMessage {
  invalidIndex,
  cellOccupied,
  boardFull,
  invalidMove,
  unexpected,
  roundReset,
  newMatch,
  starterToggled,
}

class GameFeedback extends Equatable {
  const GameFeedback({
    required this.message,
    required this.type,
    this.arguments = const <Object?>[],
  });

  final GameFeedbackMessage message;
  final GameFeedbackType type;
  final List<Object?> arguments;

  String resolve(AppLocalizations l10n) {
    switch (message) {
      case GameFeedbackMessage.invalidIndex:
        final index = _argumentAsInt();
        return l10n.errorInvalidIndex(index);
      case GameFeedbackMessage.cellOccupied:
        final index = _argumentAsInt();
        return l10n.errorCellOccupied(index);
      case GameFeedbackMessage.boardFull:
        return l10n.errorBoardFull;
      case GameFeedbackMessage.invalidMove:
        return l10n.errorInvalidMove;
      case GameFeedbackMessage.unexpected:
        return l10n.errorUnexpected;
      case GameFeedbackMessage.roundReset:
        return l10n.toastRoundReset;
      case GameFeedbackMessage.newMatch:
        return l10n.toastNewMatch;
      case GameFeedbackMessage.starterToggled:
        return l10n.toastStarterToggled;
    }
  }

  int _argumentAsInt([int index = 0]) {
    final value = arguments.isNotEmpty ? arguments[index] : null;
    return value is int ? value : 0;
  }

  @override
  List<Object?> get props => [message, type, arguments];
}

