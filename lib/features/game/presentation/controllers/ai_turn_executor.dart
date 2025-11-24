import 'dart:async';

import 'package:fpdart/fpdart.dart';

import '../../../../core/constants/ui_constants.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/game_difficulty.dart';
import '../../domain/usecases/compute_ai_move_usecase.dart';
import '../states/game_view_state.dart';
import 'game_turn_executor.dart';
import 'game_turn_result.dart';

class AiTurnExecutor {
  AiTurnExecutor({
    required ComputeAiMoveUseCase computeAiMove,
    required GameTurnExecutor turnExecutor,
    Duration? easyDelay,
    Duration? mediumDelay,
    Duration? hardDelay,
  })  : _computeAiMove = computeAiMove,
        _turnExecutor = turnExecutor,
        _delays = {
          GameDifficulty.easy:
              easyDelay ?? const Duration(milliseconds: UIConstants.animationDurationMedium),
          GameDifficulty.medium:
              mediumDelay ?? const Duration(milliseconds: UIConstants.animationDurationSlow),
          GameDifficulty.hard:
              hardDelay ?? const Duration(milliseconds: UIConstants.animationDurationVerySlow),
        };

  final ComputeAiMoveUseCase _computeAiMove;
  final GameTurnExecutor _turnExecutor;
  final Map<GameDifficulty, Duration> _delays;

  Future<Either<Failure, GameTurnResult>> playTurn(GameViewState state) async {
    await Future<void>.delayed(_delays[state.settings.difficulty]!);

    final position = await _computeAiMove(
      ComputeAiMoveParams(
        board: state.board,
        aiPlayer: state.settings.aiSymbol,
        difficulty: state.settings.difficulty,
      ),
    );

    return position.match(
      (failure) async => left(failure),
      (index) async => _turnExecutor.execute(
        board: state.board,
        index: index,
        player: state.settings.aiSymbol,
      ),
    );
  }
}

