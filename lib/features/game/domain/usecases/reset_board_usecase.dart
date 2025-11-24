import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/game_board.dart';
import '../repositories/game_repository.dart';

class ResetBoardUseCase extends UseCase<GameBoard, NoParams> {
  ResetBoardUseCase(this._repository);

  final GameRepository _repository;

  @override
  Future<Either<Failure, GameBoard>> call(NoParams params) async {
    return right(_repository.createEmptyBoard());
  }
}

