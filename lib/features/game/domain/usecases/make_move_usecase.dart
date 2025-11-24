import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/game_board.dart';
import '../entities/player_symbol.dart';
import '../repositories/game_repository.dart';

class MakeMoveUseCase extends UseCase<GameBoard, MakeMoveParams> {
  MakeMoveUseCase(this._repository);

  final GameRepository _repository;

  @override
  Future<Either<Failure, GameBoard>> call(MakeMoveParams params) {
    return _repository.placeSymbol(
      board: params.board,
      index: params.index,
      player: params.player,
    );
  }
}

class MakeMoveParams {
  const MakeMoveParams({
    required this.board,
    required this.index,
    required this.player,
  });

  final GameBoard board;
  final int index;
  final PlayerSymbol player;
}

