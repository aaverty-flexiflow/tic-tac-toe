import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:integration_test/integration_test.dart';

import 'package:tic_tac_toe/app/di/locator.dart';
import 'package:tic_tac_toe/app/flavors/flavor_config.dart';
import 'package:tic_tac_toe/bootstrap.dart';
import 'package:tic_tac_toe/core/errors/failures.dart';
import 'package:tic_tac_toe/features/game/data/services/game_rules.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_board.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_difficulty.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_outcome.dart';
import 'package:tic_tac_toe/features/game/domain/entities/player_symbol.dart';
import 'package:tic_tac_toe/features/game/domain/repositories/game_repository.dart';
import 'package:tic_tac_toe/features/game/presentation/widgets/game_board.dart';

class StubGameRepository implements GameRepository {
  StubGameRepository() : _rules = const GameRules();

  final GameRules _rules;

  @override
  GameBoard createEmptyBoard() => GameBoard.empty();

  @override
  Future<Either<Failure, GameBoard>> placeSymbol({
    required GameBoard board,
    required int index,
    required PlayerSymbol player,
  }) async {
    try {
      return right(board.placeSymbol(index, player));
    } on RangeError {
      return left(ValidationFailure.invalidIndex(index));
    } on StateError {
      return left(ValidationFailure.cellOccupied(index));
    }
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
    final moves = board.availableMoves;
    if (board.isFull || moves.isEmpty) {
      return left(ValidationFailure.boardFull());
    }
    return right(moves.first);
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('jouer une partie locale et détecter une victoire', (
    tester,
  ) async {
    FlavorConfig.initialize(AppFlavor.dev);
    await bootstrap(
      configure: () async {
        await configureDependencies(gameRepository: StubGameRepository());
      },
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    final localModeButton = find.text('Local duel');
    expect(localModeButton, findsOneWidget);
    await tester.tap(localModeButton);
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
    await tester.pumpAndSettle();

    final board = find.byType(GameBoardView);
    final tiles = find.descendant(of: board, matching: find.byType(InkWell));

    Future<void> playMove(int index) async {
      await tester.tap(tiles.at(index));
      await tester.pumpAndSettle();
    }

    await playMove(0);
    await playMove(3);
    await playMove(1);
    await playMove(4);
    await playMove(2);

    expect(find.byIcon(Icons.emoji_events_outlined), findsOneWidget);
  });
}
