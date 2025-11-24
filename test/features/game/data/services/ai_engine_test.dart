import 'package:flutter_test/flutter_test.dart';

import 'package:tic_tac_toe/features/game/data/services/ai_engine.dart';
import 'package:tic_tac_toe/features/game/data/services/game_rules.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_board.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_difficulty.dart';
import 'package:tic_tac_toe/features/game/domain/entities/player_symbol.dart';

void main() {
  group('AiEngine', () {
    late AiEngine engine;
    late GameRules rules;

    setUp(() {
      rules = const GameRules();
      engine = AiEngine(rules);
    });

    test('choisit un coup gagnant lorsque disponible (difficile)', () {
      var board = GameBoard.empty()
          .placeSymbol(0, PlayerSymbol.x)
          .placeSymbol(1, PlayerSymbol.x);
      board = board.placeSymbol(4, PlayerSymbol.o);

      final move = engine.pickMove(
        board: board,
        difficulty: GameDifficulty.hard,
        aiPlayer: PlayerSymbol.x,
      );

      expect(move, 2);
    });

    test('bloque l’adversaire au niveau facile', () {
      var board = GameBoard.empty()
          .placeSymbol(3, PlayerSymbol.o)
          .placeSymbol(4, PlayerSymbol.o);

      final move = engine.pickMove(
        board: board,
        difficulty: GameDifficulty.easy,
        aiPlayer: PlayerSymbol.x,
      );

      expect(move, anyOf(2, 5)); // bloque ligne horizontale
    });
  });
}

