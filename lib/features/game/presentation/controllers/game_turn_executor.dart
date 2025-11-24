import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/game_board.dart';
import '../../domain/entities/player_symbol.dart';
import '../../domain/usecases/evaluate_board_usecase.dart';
import '../../domain/usecases/make_move_usecase.dart';
import 'game_turn_result.dart';

class GameTurnExecutor {
  GameTurnExecutor({
    required MakeMoveUseCase makeMove,
    required EvaluateBoardUseCase evaluateBoard,
  })  : _makeMove = makeMove,
        _evaluateBoard = evaluateBoard;

  final MakeMoveUseCase _makeMove;
  final EvaluateBoardUseCase _evaluateBoard;

  Future<Either<Failure, GameTurnResult>> execute({
    required GameBoard board,
    required int index,
    required PlayerSymbol player,
  }) async {
    final moveResult = await _makeMove(
      MakeMoveParams(
        board: board,
        index: index,
        player: player,
      ),
    );

    return _flatMap(moveResult, player);
  }

  Future<Either<Failure, GameTurnResult>> _flatMap(
    Either<Failure, GameBoard> moveResult,
    PlayerSymbol player,
  ) async {
    return moveResult.match(
      (failure) async => left(failure),
      (updatedBoard) async {
        final evaluation =
            await _evaluateBoard(EvaluateBoardParams(updatedBoard));
        return evaluation.match(
          (failure) async => left(failure),
          (outcome) async => right(
            GameTurnResult(
              board: updatedBoard,
              outcome: outcome,
              player: player,
            ),
          ),
        );
      },
    );
  }
}

