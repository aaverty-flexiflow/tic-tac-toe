import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/game_board.dart';
import '../../domain/entities/game_difficulty.dart';
import '../../domain/entities/game_outcome.dart';
import '../../domain/entities/player_symbol.dart';
import '../../domain/repositories/game_repository.dart';
import '../services/ai_engine.dart';
import '../services/game_rules.dart';

class GameRepositoryImpl implements GameRepository {
  GameRepositoryImpl({
    required GameRules rules,
    required AiEngine aiEngine,
  })  : _rules = rules,
        _aiEngine = aiEngine;

  final GameRules _rules;
  final AiEngine _aiEngine;

  @override
  GameBoard createEmptyBoard() => GameBoard.empty();

  @override
  Future<Either<Failure, GameBoard>> placeSymbol({
    required GameBoard board,
    required int index,
    required PlayerSymbol player,
  }) async {
    if (!_rules.isMoveValid(board, index)) {
      if (index < 0 || index >= board.cells.length) {
        return left(ValidationFailure.invalidIndex(index));
      }
      if (!board.isCellEmpty(index)) {
        return left(ValidationFailure.cellOccupied(index));
      }
      return left(ValidationFailure.invalidMove());
    }
    try {
      return right(board.placeSymbol(index, player));
    } on RangeError {
      return left(ValidationFailure.invalidIndex(index));
    } on StateError {
      return left(ValidationFailure.cellOccupied(index));
    } catch (e) {
      return left(UnexpectedFailure('Failed to place symbol: $e'));
    }
  }

  @override
  Future<Either<Failure, GameOutcome>> evaluateBoard(
    GameBoard board,
  ) async {
    return right(_rules.evaluateBoard(board));
  }

  @override
  Future<Either<Failure, int>> computeAiMove({
    required GameBoard board,
    required PlayerSymbol aiPlayer,
    required GameDifficulty difficulty,
  }) async {
    if (board.isFull) {
      return left(ValidationFailure.boardFull());
    }

    final availableMoves = board.availableMoves;
    if (availableMoves.isEmpty) {
      return left(ValidationFailure.boardFull());
    }

    try {
      return right(
        _aiEngine.pickMove(
          board: board,
          aiPlayer: aiPlayer,
          difficulty: difficulty,
        ),
      );
    } catch (e) {
      return left(UnexpectedFailure('Failed to compute AI move: $e'));
    }
  }
}

