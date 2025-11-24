import 'package:flutter_test/flutter_test.dart';

import 'package:tic_tac_toe/features/game/data/services/game_rules.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_board.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_status.dart';
import 'package:tic_tac_toe/features/game/domain/entities/player_symbol.dart';

void main() {
  group('GameRules', () {
    const rules = GameRules();

    test('détecte une victoire', () {
      var board = GameBoard.empty()
          .placeSymbol(0, PlayerSymbol.x)
          .placeSymbol(1, PlayerSymbol.x)
          .placeSymbol(2, PlayerSymbol.x);

      final outcome = rules.evaluateBoard(board);

      expect(outcome.status, GameStatus.won);
      expect(outcome.winner, PlayerSymbol.x);
    });

    test('détecte une égalité', () {
      final board = GameBoard.empty()
          .placeSymbol(0, PlayerSymbol.x)
          .placeSymbol(1, PlayerSymbol.o)
          .placeSymbol(2, PlayerSymbol.x)
          .placeSymbol(3, PlayerSymbol.x)
          .placeSymbol(4, PlayerSymbol.o)
          .placeSymbol(5, PlayerSymbol.o)
          .placeSymbol(6, PlayerSymbol.o)
          .placeSymbol(7, PlayerSymbol.x)
          .placeSymbol(8, PlayerSymbol.x);

      final outcome = rules.evaluateBoard(board);

      expect(outcome.status, GameStatus.draw);
      expect(outcome.winner, isNull);
    });
  });
}

