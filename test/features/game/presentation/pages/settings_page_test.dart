import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';

import 'package:tic_tac_toe/app/localization/locale_controller.dart';
import 'package:tic_tac_toe/core/errors/failures.dart';
import 'package:tic_tac_toe/features/game/data/services/ai_engine.dart';
import 'package:tic_tac_toe/features/game/data/services/game_rules.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_board.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_difficulty.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_outcome.dart';
import 'package:tic_tac_toe/features/game/domain/entities/player_symbol.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_settings.dart';
import 'package:tic_tac_toe/features/game/domain/repositories/game_repository.dart';
import 'package:tic_tac_toe/features/game/domain/usecases/compute_ai_move_usecase.dart';
import 'package:tic_tac_toe/features/game/domain/usecases/evaluate_board_usecase.dart';
import 'package:tic_tac_toe/features/game/domain/usecases/make_move_usecase.dart';
import 'package:tic_tac_toe/features/game/domain/usecases/reset_board_usecase.dart';
import 'package:tic_tac_toe/features/game/presentation/controllers/ai_turn_executor.dart';
import 'package:tic_tac_toe/features/game/presentation/controllers/game_controller.dart';
import 'package:tic_tac_toe/features/game/presentation/controllers/game_state_reducer.dart';
import 'package:tic_tac_toe/features/game/presentation/controllers/game_turn_executor.dart';
import 'package:tic_tac_toe/features/game/presentation/mappers/game_failure_mapper.dart';
import 'package:tic_tac_toe/features/game/presentation/pages/settings_page.dart';
import 'package:tic_tac_toe/features/game/presentation/providers/game_providers.dart';
import 'package:tic_tac_toe/l10n/l10n.dart';

class _FakeGameRepository implements GameRepository {
  _FakeGameRepository()
    : _rules = const GameRules(),
      _ai = AiEngine(const GameRules());

  final GameRules _rules;
  final AiEngine _ai;

  @override
  GameBoard createEmptyBoard() => GameBoard.empty();

  @override
  Future<Either<Failure, GameBoard>> placeSymbol({
    required GameBoard board,
    required int index,
    required PlayerSymbol player,
  }) async {
    return right(board);
  }

  @override
  Future<Either<Failure, GameOutcome>> evaluateBoard(GameBoard board) async {
    return right(_rules.evaluateBoard(board));
  }

  @override
  Future<Either<Failure, int>> computeAiMove({
    required GameBoard board,
    required PlayerSymbol aiPlayer,
    required GameDifficulty difficulty,
  }) async {
    return right(
      _ai.pickMove(board: board, aiPlayer: aiPlayer, difficulty: difficulty),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('SettingsPage affiche les contrôles et réagit aux actions', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(1080, 1920)
      ..devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final repository = _FakeGameRepository();
    final makeMove = MakeMoveUseCase(repository);
    final evaluate = EvaluateBoardUseCase(repository);
    final compute = ComputeAiMoveUseCase(repository);
    final reset = ResetBoardUseCase(repository);
    final turnExecutor = GameTurnExecutor(
      makeMove: makeMove,
      evaluateBoard: evaluate,
    );
    final aiExecutor = AiTurnExecutor(
      computeAiMove: compute,
      turnExecutor: turnExecutor,
    );

    final controller = GameController(
      turnExecutor: turnExecutor,
      aiTurnExecutor: aiExecutor,
      resetBoard: reset,
      reducer: const GameStateReducer(),
      failureMapper: const GameFailureMapper(),
    );

    controller.state = controller.state.copyWith(
      scoreboard: {PlayerSymbol.x: 5, PlayerSymbol.o: 3},
      settings: GameSettings.initial(),
    );

    final localeController = LocaleController();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameControllerProvider.overrideWith((ref) => controller),
          localeControllerProvider.overrideWith((ref) => localeController),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
                  locale: AppLocalizationUtils.defaultLocale,
          home: const SettingsPage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Reset round'), findsOneWidget);

    await tester.tap(find.text('Reset round'));
    await tester.pumpAndSettle();
    expect(controller.state.scoreboard[PlayerSymbol.x], 5);

    await tester.tap(find.byIcon(Icons.language));
    await tester.pumpAndSettle();
    expect(localeController.state.languageCode, 'fr');
  });
}
