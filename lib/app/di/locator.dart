import 'package:get_it/get_it.dart';

import '../../features/game/data/repositories/game_repository_impl.dart';
import '../../features/game/data/services/ai_engine.dart';
import '../../features/game/data/services/game_rules.dart';
import '../../features/game/domain/repositories/game_repository.dart';
import '../../features/game/domain/usecases/compute_ai_move_usecase.dart';
import '../../features/game/domain/usecases/evaluate_board_usecase.dart';
import '../../features/game/domain/usecases/make_move_usecase.dart';
import '../../features/game/domain/usecases/reset_board_usecase.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies({
  GameRules? rules,
  AiEngine? aiEngine,
  GameRepository? gameRepository,
}) async {
  await getIt.reset();

  getIt
    ..registerLazySingleton<GameRules>(() => rules ?? const GameRules())
    ..registerLazySingleton<AiEngine>(
      () => aiEngine ?? AiEngine(getIt<GameRules>()),
    )
    ..registerLazySingleton<GameRepository>(
      () =>
          gameRepository ??
          GameRepositoryImpl(
            rules: getIt<GameRules>(),
            aiEngine: getIt<AiEngine>(),
          ),
    )
    ..registerFactory(() => MakeMoveUseCase(getIt<GameRepository>()))
    ..registerFactory(() => EvaluateBoardUseCase(getIt<GameRepository>()))
    ..registerFactory(() => ComputeAiMoveUseCase(getIt<GameRepository>()))
    ..registerFactory(() => ResetBoardUseCase(getIt<GameRepository>()));
}

