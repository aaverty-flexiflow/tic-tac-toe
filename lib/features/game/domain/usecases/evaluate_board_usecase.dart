import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/game_board.dart';
import '../entities/game_outcome.dart';
import '../repositories/game_repository.dart';

class EvaluateBoardUseCase
    extends UseCase<GameOutcome, EvaluateBoardParams> {
  EvaluateBoardUseCase(this._repository);

  final GameRepository _repository;

  @override
  Future<Either<Failure, GameOutcome>> call(
    EvaluateBoardParams params,
  ) {
    return _repository.evaluateBoard(params.board);
  }
}

class EvaluateBoardParams {
  const EvaluateBoardParams(this.board);

  final GameBoard board;
}

