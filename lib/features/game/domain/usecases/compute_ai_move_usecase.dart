import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/game_board.dart';
import '../entities/game_difficulty.dart';
import '../entities/player_symbol.dart';
import '../repositories/game_repository.dart';

class ComputeAiMoveUseCase
    extends UseCase<int, ComputeAiMoveParams> {
  ComputeAiMoveUseCase(this._repository);

  final GameRepository _repository;

  @override
  Future<Either<Failure, int>> call(ComputeAiMoveParams params) {
    return _repository.computeAiMove(
      board: params.board,
      aiPlayer: params.aiPlayer,
      difficulty: params.difficulty,
    );
  }
}

class ComputeAiMoveParams {
  const ComputeAiMoveParams({
    required this.board,
    required this.aiPlayer,
    required this.difficulty,
  });

  final GameBoard board;
  final PlayerSymbol aiPlayer;
  final GameDifficulty difficulty;
}

