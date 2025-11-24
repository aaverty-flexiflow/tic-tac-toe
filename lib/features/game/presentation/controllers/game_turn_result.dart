import '../../domain/entities/game_board.dart';
import '../../domain/entities/game_outcome.dart';
import '../../domain/entities/player_symbol.dart';

class GameTurnResult {
  const GameTurnResult({
    required this.board,
    required this.outcome,
    required this.player,
  });

  final GameBoard board;
  final GameOutcome outcome;
  final PlayerSymbol player;
}

