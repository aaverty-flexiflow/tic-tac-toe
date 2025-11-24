import 'package:flutter_test/flutter_test.dart';

import 'package:tic_tac_toe/core/errors/failures.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_board.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_difficulty.dart';
import 'package:tic_tac_toe/features/game/domain/entities/player_symbol.dart';
import 'package:tic_tac_toe/features/game/data/repositories/game_repository_impl.dart';
import 'package:tic_tac_toe/features/game/data/services/ai_engine.dart';
import 'package:tic_tac_toe/features/game/data/services/game_rules.dart';

void main() {
  late GameRepositoryImpl repository;
  late GameRules rules;
  late AiEngine aiEngine;

  setUp(() {
    rules = GameRules();
    aiEngine = AiEngine(rules);
    repository = GameRepositoryImpl(rules: rules, aiEngine: aiEngine);
  });

  group('GameRepositoryImpl', () {
    test('createEmptyBoard should return empty board', () {
      final board = repository.createEmptyBoard();

      expect(board.isFull, false);
      for (var i = 0; i < 9; i++) {
        expect(board[i], null);
      }
    });

    test('placeSymbol should return updated board for valid move', () async {
      final board = GameBoard.empty();
      final result = await repository.placeSymbol(
        board: board,
        index: 0,
        player: PlayerSymbol.x,
      );

      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('Should not fail'),
        (updatedBoard) {
          expect(updatedBoard[0], PlayerSymbol.x);
        },
      );
    });

    test('placeSymbol should return ValidationFailure for invalid index', () async {
      final board = GameBoard.empty();
      final result = await repository.placeSymbol(
        board: board,
        index: -1,
        player: PlayerSymbol.x,
      );

      expect(result.isLeft(), true);
      result.fold(
        (failure) {
          expect(failure, isA<ValidationFailure>());
        },
        (_) => fail('Should fail'),
      );
    });

    test('placeSymbol should return ValidationFailure for occupied cell', () async {
      final board = GameBoard.empty().placeSymbol(0, PlayerSymbol.x);
      final result = await repository.placeSymbol(
        board: board,
        index: 0,
        player: PlayerSymbol.o,
      );

      expect(result.isLeft(), true);
      result.fold(
        (failure) {
          expect(failure, isA<ValidationFailure>());
          expect(failure.message, contains('occupied'));
        },
        (_) => fail('Should fail'),
      );
    });

    test('evaluateBoard should return GameOutcome', () async {
      final board = GameBoard.empty();
      final result = await repository.evaluateBoard(board);

      expect(result.isRight(), true);
      result.fold(
        (_) => fail('Should not fail'),
        (outcome) {
          expect(outcome.status.isTerminal, false);
        },
      );
    });

    test('computeAiMove should return valid move index', () async {
      final board = GameBoard.empty();
      final result = await repository.computeAiMove(
        board: board,
        aiPlayer: PlayerSymbol.o,
        difficulty: GameDifficulty.easy,
      );

      expect(result.isRight(), true);
      result.fold(
        (_) => fail('Should not fail'),
        (index) {
          expect(index, greaterThanOrEqualTo(0));
          expect(index, lessThan(9));
        },
      );
    });

    test('computeAiMove should return ValidationFailure for full board', () async {
      var board = GameBoard.empty();
      for (var i = 0; i < 9; i++) {
        final symbol = i % 2 == 0 ? PlayerSymbol.x : PlayerSymbol.o;
        board = board.placeSymbol(i, symbol);
      }

      final result = await repository.computeAiMove(
        board: board,
        aiPlayer: PlayerSymbol.o,
        difficulty: GameDifficulty.easy,
      );

      expect(result.isLeft(), true);
      result.fold(
        (failure) {
          expect(failure, isA<ValidationFailure>());
          expect(failure.message, contains('full'));
        },
        (_) => fail('Should fail'),
      );
    });
  });
}

