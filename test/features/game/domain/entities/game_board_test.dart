import 'package:flutter_test/flutter_test.dart';

import 'package:tic_tac_toe/core/constants/app_constants.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_board.dart';
import 'package:tic_tac_toe/features/game/domain/entities/player_symbol.dart';

void main() {
  group('GameBoard', () {
    test('empty board should have all cells as null', () {
      final board = GameBoard.empty();

      for (var i = 0; i < AppConstants.boardSize; i++) {
        expect(board[i], null);
        expect(board.isCellEmpty(i), true);
      }
    });

    test('operator [] should return null for invalid index', () {
      final board = GameBoard.empty();

      expect(board[-1], null);
      expect(board[10], null);
      expect(board[AppConstants.boardSize], null);
    });

    test('isCellEmpty should return false for invalid index', () {
      final board = GameBoard.empty();

      expect(board.isCellEmpty(-1), false);
      expect(board.isCellEmpty(10), false);
    });

    test('placeSymbol should create new board with symbol at index', () {
      final board = GameBoard.empty();
      final updated = board.placeSymbol(0, PlayerSymbol.x);

      expect(updated[0], PlayerSymbol.x);
      expect(board[0], null); // Original unchanged
    });

    test('placeSymbol should throw RangeError for invalid index', () {
      final board = GameBoard.empty();

      expect(
        () => board.placeSymbol(-1, PlayerSymbol.x),
        throwsA(isA<RangeError>()),
      );
      expect(
        () => board.placeSymbol(10, PlayerSymbol.x),
        throwsA(isA<RangeError>()),
      );
    });

    test('placeSymbol should throw StateError for occupied cell', () {
      final board = GameBoard.empty().placeSymbol(0, PlayerSymbol.x);

      expect(
        () => board.placeSymbol(0, PlayerSymbol.o),
        throwsA(isA<StateError>()),
      );
    });

    test('isFull should return true when all cells are occupied', () {
      var board = GameBoard.empty();
      for (var i = 0; i < AppConstants.boardSize; i++) {
        final symbol = i % 2 == 0 ? PlayerSymbol.x : PlayerSymbol.o;
        board = board.placeSymbol(i, symbol);
      }

      expect(board.isFull, true);
    });

    test('isFull should return false when cells are empty', () {
      final board = GameBoard.empty();

      expect(board.isFull, false);
    });

    test('availableMoves should return all empty indices', () {
      final board = GameBoard.empty();
      final moves = board.availableMoves;

      expect(moves.length, AppConstants.boardSize);
      expect(moves, containsAll([0, 1, 2, 3, 4, 5, 6, 7, 8]));
    });

    test('availableMoves should return empty list when board is full', () {
      var board = GameBoard.empty();
      for (var i = 0; i < AppConstants.boardSize; i++) {
        final symbol = i % 2 == 0 ? PlayerSymbol.x : PlayerSymbol.o;
        board = board.placeSymbol(i, symbol);
      }

      expect(board.availableMoves, isEmpty);
    });

    test('availableMoves should exclude occupied cells', () {
      final board = GameBoard.empty()
          .placeSymbol(0, PlayerSymbol.x)
          .placeSymbol(4, PlayerSymbol.o);

      final moves = board.availableMoves;

      expect(moves.length, AppConstants.boardSize - 2);
      expect(moves, isNot(contains(0)));
      expect(moves, isNot(contains(4)));
    });

    test('equality should work correctly', () {
      final board1 = GameBoard.empty().placeSymbol(0, PlayerSymbol.x);
      final board2 = GameBoard.empty().placeSymbol(0, PlayerSymbol.x);
      final board3 = GameBoard.empty().placeSymbol(0, PlayerSymbol.o);

      expect(board1, equals(board2));
      expect(board1, isNot(equals(board3)));
    });
  });
}

