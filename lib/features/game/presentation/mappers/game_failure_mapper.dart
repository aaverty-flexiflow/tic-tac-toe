import '../../../../core/errors/failures.dart';
import '../models/game_feedback.dart';

class GameFailureMapper {
  const GameFailureMapper();

  GameFeedback fromFailure(Failure failure) {
    if (failure is ValidationFailure) {
      return _mapValidationFailure(failure);
    }

    return const GameFeedback(
      message: GameFeedbackMessage.unexpected,
      type: GameFeedbackType.error,
    );
  }

  GameFeedback _mapValidationFailure(ValidationFailure failure) {
    switch (failure.code) {
      case ValidationFailureCode.invalidIndex:
        return GameFeedback(
          message: GameFeedbackMessage.invalidIndex,
          type: GameFeedbackType.error,
          arguments: [_displayIndex(failure.details)],
        );
      case ValidationFailureCode.cellOccupied:
        return GameFeedback(
          message: GameFeedbackMessage.cellOccupied,
          type: GameFeedbackType.error,
          arguments: [_displayIndex(failure.details)],
        );
      case ValidationFailureCode.boardFull:
        return const GameFeedback(
          message: GameFeedbackMessage.boardFull,
          type: GameFeedbackType.error,
        );
      case ValidationFailureCode.invalidMove:
        return const GameFeedback(
          message: GameFeedbackMessage.invalidMove,
          type: GameFeedbackType.error,
        );
    }
  }

  int _displayIndex(Object? raw) {
    if (raw is int) {
      return raw + 1;
    }
    return 0;
  }
}

