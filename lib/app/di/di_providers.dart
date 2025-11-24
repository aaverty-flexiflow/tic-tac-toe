import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/game/domain/usecases/compute_ai_move_usecase.dart';
import '../../features/game/domain/usecases/evaluate_board_usecase.dart';
import '../../features/game/domain/usecases/make_move_usecase.dart';
import '../../features/game/domain/usecases/reset_board_usecase.dart';
import 'locator.dart';

final makeMoveUseCaseProvider = Provider<MakeMoveUseCase>(
  (ref) => getIt<MakeMoveUseCase>(),
);

final evaluateBoardUseCaseProvider = Provider<EvaluateBoardUseCase>(
  (ref) => getIt<EvaluateBoardUseCase>(),
);

final computeAiMoveUseCaseProvider = Provider<ComputeAiMoveUseCase>(
  (ref) => getIt<ComputeAiMoveUseCase>(),
);

final resetBoardUseCaseProvider = Provider<ResetBoardUseCase>(
  (ref) => getIt<ResetBoardUseCase>(),
);

