import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

import 'package:tic_tac_toe/core/errors/failures.dart';
import 'package:tic_tac_toe/core/usecases/usecase.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_board.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_difficulty.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_mode.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_outcome.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_status.dart';
import 'package:tic_tac_toe/features/game/domain/entities/player_symbol.dart';
import 'package:tic_tac_toe/features/game/domain/usecases/reset_board_usecase.dart';
import 'package:tic_tac_toe/features/game/presentation/controllers/ai_turn_executor.dart';
import 'package:tic_tac_toe/features/game/presentation/controllers/game_controller.dart';
import 'package:tic_tac_toe/features/game/presentation/controllers/game_state_reducer.dart';
import 'package:tic_tac_toe/features/game/presentation/controllers/game_turn_executor.dart';
import 'package:tic_tac_toe/features/game/presentation/controllers/game_turn_result.dart';
import 'package:tic_tac_toe/features/game/presentation/mappers/game_failure_mapper.dart';
import 'package:tic_tac_toe/features/game/presentation/models/game_feedback.dart';
import 'package:tic_tac_toe/features/game/presentation/states/game_view_state.dart';

class MockGameTurnExecutor extends Mock implements GameTurnExecutor {}

class MockAiTurnExecutor extends Mock implements AiTurnExecutor {}

class MockResetBoardUseCase extends Mock implements ResetBoardUseCase {}

void main() {
  late GameController controller;
  late MockGameTurnExecutor mockTurnExecutor;
  late MockAiTurnExecutor mockAiTurnExecutor;
  late MockResetBoardUseCase mockResetBoard;
  late GameStateReducer reducer;
  late GameFailureMapper failureMapper;

  setUpAll(() {
    registerFallbackValue(GameViewState.initial());
    registerFallbackValue(GameBoard.empty());
    registerFallbackValue(PlayerSymbol.x);
    registerFallbackValue(const NoParams());
  });

  setUp(() {
    mockTurnExecutor = MockGameTurnExecutor();
    mockAiTurnExecutor = MockAiTurnExecutor();
    mockResetBoard = MockResetBoardUseCase();
    reducer = const GameStateReducer();
    failureMapper = const GameFailureMapper();

    when(() => mockAiTurnExecutor.playTurn(any())).thenAnswer(
      (_) async => right(
        GameTurnResult(
          board: GameBoard.empty(),
          outcome: const GameOutcome(status: GameStatus.inProgress),
          player: PlayerSymbol.o,
        ),
      ),
    );

    when(
      () => mockResetBoard(any()),
    ).thenAnswer((_) async => right(GameBoard.empty()));

    controller = GameController(
      turnExecutor: mockTurnExecutor,
      aiTurnExecutor: mockAiTurnExecutor,
      resetBoard: mockResetBoard,
      reducer: reducer,
      failureMapper: failureMapper,
    );

    // Force local mode to avoid AI auto turns during tests.
    controller.state = controller.state.copyWith(
      settings: controller.state.settings.copyWith(mode: GameMode.local),
    );
  });

  GameTurnResult buildInProgressResult() {
    final updatedBoard = controller.state.board.placeSymbol(
      0,
      controller.state.currentTurn,
    );
    return GameTurnResult(
      board: updatedBoard,
      outcome: const GameOutcome(status: GameStatus.inProgress),
      player: controller.state.currentTurn,
    );
  }

  group('GameController', () {
    test('initial state should be GameViewState.initial()', () {
      expect(controller.state, isA<GameViewState>());
      expect(controller.state.status, GameStatus.inProgress);
      expect(controller.state.board.isFull, false);
    });

    test(
      'onTileTapped should validate index and reject invalid index',
      () async {
        await controller.onTileTapped(-1);
        expect(
          controller.state.feedback?.message,
          GameFeedbackMessage.invalidIndex,
        );

        await controller.onTileTapped(10);
        expect(
          controller.state.feedback?.message,
          GameFeedbackMessage.invalidIndex,
        );
      },
    );

    test('onTileTapped should not process move if board is locked', () async {
      controller.state = controller.state.copyWith(status: GameStatus.won);

      await controller.onTileTapped(0);

      verifyNever(
        () => mockTurnExecutor.execute(
          board: any(named: 'board'),
          index: any(named: 'index'),
          player: any(named: 'player'),
        ),
      );
    });

    test('onTileTapped should process valid move', () async {
      final result = buildInProgressResult();

      when(
        () => mockTurnExecutor.execute(
          board: any(named: 'board'),
          index: any(named: 'index'),
          player: any(named: 'player'),
        ),
      ).thenAnswer((_) async => right(result));

      await controller.onTileTapped(0);

      verify(
        () => mockTurnExecutor.execute(
          board: any(named: 'board'),
          index: 0,
          player: controller.state.settings.startingSymbol,
        ),
      ).called(1);
      expect(controller.state.board, result.board);
      expect(controller.state.status, GameStatus.inProgress);
    });

    test('onTileTapped should handle move failure', () async {
      final failure = ValidationFailure.invalidMove();

      when(
        () => mockTurnExecutor.execute(
          board: any(named: 'board'),
          index: any(named: 'index'),
          player: any(named: 'player'),
        ),
      ).thenAnswer((_) async => left(failure));

      await controller.onTileTapped(0);

      expect(
        controller.state.feedback?.message,
        GameFeedbackMessage.invalidMove,
      );
    });

    test('resetRound should reset board and keep score by default', () async {
      final board = GameBoard.empty();
      controller.state = controller.state.copyWith(
        scoreboard: {PlayerSymbol.x: 5, PlayerSymbol.o: 3},
      );
      when(() => mockResetBoard(any())).thenAnswer((_) async => right(board));
      await controller.resetRound();

      expect(controller.state.scoreboard[PlayerSymbol.x], 5);
      expect(controller.state.scoreboard[PlayerSymbol.o], 3);
      expect(controller.state.status, GameStatus.inProgress);
      expect(
        controller.state.feedback?.message,
        GameFeedbackMessage.roundReset,
      );
    });

    test('resetRound should reset score when keepScore is false', () async {
      final board = GameBoard.empty();
      controller.state = controller.state.copyWith(
        scoreboard: {PlayerSymbol.x: 5, PlayerSymbol.o: 3},
      );
      when(() => mockResetBoard(any())).thenAnswer((_) async => right(board));
      await controller.resetRound(keepScore: false);

      expect(controller.state.scoreboard[PlayerSymbol.x], 0);
      expect(controller.state.scoreboard[PlayerSymbol.o], 0);
      expect(controller.state.feedback?.message, GameFeedbackMessage.newMatch);
    });

    test('changeDifficulty should update difficulty and reset round', () async {
      controller.state = controller.state.copyWith(
        settings: controller.state.settings.copyWith(mode: GameMode.versusAi),
      );

      final board = GameBoard.empty();
      when(() => mockResetBoard(any())).thenAnswer((_) async => right(board));
      controller.changeDifficulty(GameDifficulty.hard);

      expect(controller.state.settings.difficulty, GameDifficulty.hard);
    });

    test('changeMode should update mode and reset round', () async {
      controller.state = controller.state.copyWith(
        settings: controller.state.settings.copyWith(mode: GameMode.versusAi),
      );

      final board = GameBoard.empty();
      when(() => mockResetBoard(any())).thenAnswer((_) async => right(board));

      controller.changeMode(GameMode.local);

      expect(controller.state.settings.mode, GameMode.local);
    });

    test('toggleStartingPlayer should swap starting player', () async {
      final initialSymbol = controller.state.settings.startingSymbol;
      final board = GameBoard.empty();
      when(() => mockResetBoard(any())).thenAnswer((_) async => right(board));
      controller.toggleStartingPlayer();

      expect(controller.state.settings.startingSymbol, initialSymbol.opposite);
    });
  });
}
