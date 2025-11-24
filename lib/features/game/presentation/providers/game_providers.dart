import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/di/di_providers.dart';
import '../controllers/ai_turn_executor.dart';
import '../controllers/game_controller.dart';
import '../controllers/game_state_reducer.dart';
import '../controllers/game_turn_executor.dart';
import '../mappers/game_failure_mapper.dart';
import '../states/game_view_state.dart';

final gameFailureMapperProvider = Provider<GameFailureMapper>(
  (ref) => const GameFailureMapper(),
);

final gameStateReducerProvider = Provider<GameStateReducer>(
  (ref) => const GameStateReducer(),
);

final gameTurnExecutorProvider = Provider<GameTurnExecutor>(
  (ref) => GameTurnExecutor(
    makeMove: ref.watch(makeMoveUseCaseProvider),
    evaluateBoard: ref.watch(evaluateBoardUseCaseProvider),
  ),
);

final aiTurnExecutorProvider = Provider<AiTurnExecutor>(
  (ref) => AiTurnExecutor(
    computeAiMove: ref.watch(computeAiMoveUseCaseProvider),
    turnExecutor: ref.watch(gameTurnExecutorProvider),
  ),
);

final gameControllerProvider =
    StateNotifierProvider<GameController, GameViewState>(
  (ref) => GameController(
    turnExecutor: ref.watch(gameTurnExecutorProvider),
    aiTurnExecutor: ref.watch(aiTurnExecutorProvider),
    resetBoard: ref.watch(resetBoardUseCaseProvider),
    reducer: ref.watch(gameStateReducerProvider),
    failureMapper: ref.watch(gameFailureMapperProvider),
  ),
);

