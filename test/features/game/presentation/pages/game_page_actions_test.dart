import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

import 'package:tic_tac_toe/core/ui/app_toast.dart';
import 'package:tic_tac_toe/core/usecases/usecase.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_board.dart';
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
import 'package:tic_tac_toe/features/game/presentation/pages/game_page.dart';
import 'package:tic_tac_toe/features/game/presentation/pages/settings_page.dart';
import 'package:tic_tac_toe/features/game/presentation/providers/game_providers.dart';
import 'package:tic_tac_toe/features/game/presentation/states/game_view_state.dart';
import 'package:tic_tac_toe/l10n/l10n.dart';

class MockGameTurnExecutor extends Mock implements GameTurnExecutor {}

class MockAiTurnExecutor extends Mock implements AiTurnExecutor {}

class MockResetBoardUseCase extends Mock implements ResetBoardUseCase {}

void main() {
  late MockGameTurnExecutor mockTurnExecutor;
  late MockAiTurnExecutor mockAiTurnExecutor;
  late MockResetBoardUseCase mockResetBoard;
  late GameController controller;

  setUpAll(() {
    registerFallbackValue(GameViewState.initial());
    registerFallbackValue(const NoParams());
  });

  setUp(() {
    AppToast.setEnabled(false);
    addTearDown(() => AppToast.setEnabled(true));

    mockTurnExecutor = MockGameTurnExecutor();
    mockAiTurnExecutor = MockAiTurnExecutor();
    mockResetBoard = MockResetBoardUseCase();

    final reducer = const GameStateReducer();
    final failureMapper = const GameFailureMapper();

    when(() => mockAiTurnExecutor.playTurn(any())).thenAnswer(
      (_) async => right(
        GameTurnResult(
          board: GameBoard.empty(),
          outcome: const GameOutcome(status: GameStatus.inProgress),
          player: PlayerSymbol.o,
        ),
      ),
    );

    controller = GameController(
      turnExecutor: mockTurnExecutor,
      aiTurnExecutor: mockAiTurnExecutor,
      resetBoard: mockResetBoard,
      reducer: reducer,
      failureMapper: failureMapper,
    );

    controller.state = controller.state.copyWith(
      settings: controller.state.settings.copyWith(mode: GameMode.local),
    );

    when(
      () => mockResetBoard(any()),
    ).thenAnswer((_) async => right(GameBoard.empty()));
  });

  Widget buildApp(Widget child) {
    return ProviderScope(
      overrides: [gameControllerProvider.overrideWith((ref) => controller)],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      ),
    );
  }

  testWidgets('quick actions déclenchent les handlers attendus', (
    tester,
  ) async {
    await tester.pumpWidget(buildApp(const GamePage()));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Reset round'));
    await tester.pumpAndSettle();
    verify(() => mockResetBoard(any())).called(1);
    reset(mockResetBoard);
    when(
      () => mockResetBoard(any()),
    ).thenAnswer((_) async => right(GameBoard.empty()));

    await tester.tap(find.byTooltip('New match'));
    await tester.pumpAndSettle();
    verify(() => mockResetBoard(any())).called(1);
    reset(mockResetBoard);
    when(
      () => mockResetBoard(any()),
    ).thenAnswer((_) async => right(GameBoard.empty()));

    await tester.tap(find.byTooltip('Starting player'));
    await tester.pumpAndSettle();
    verify(() => mockResetBoard(any())).called(1);
  });

  testWidgets('tapping settings navigates to SettingsPage', (tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: GamePage.routePath,
          name: GamePage.routeName,
          builder: (context, state) => const GamePage(),
        ),
        GoRoute(
          path: SettingsPage.routePath,
          name: SettingsPage.routeName,
          builder: (context, state) => const SettingsPage(),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [gameControllerProvider.overrideWith((ref) => controller)],
        child: MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();

    expect(find.byType(SettingsPage), findsOneWidget);
  });
}
