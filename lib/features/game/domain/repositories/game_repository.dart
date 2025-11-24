import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/game_board.dart';
import '../entities/game_difficulty.dart';
import '../entities/game_outcome.dart';
import '../entities/player_symbol.dart';

abstract class GameRepository {
  GameBoard createEmptyBoard();

  Future<Either<Failure, GameBoard>> placeSymbol({
    required GameBoard board,
    required int index,
    required PlayerSymbol player,
  });

  Future<Either<Failure, GameOutcome>> evaluateBoard(GameBoard board);

  Future<Either<Failure, int>> computeAiMove({
    required GameBoard board,
    required PlayerSymbol aiPlayer,
    required GameDifficulty difficulty,
  });
}

