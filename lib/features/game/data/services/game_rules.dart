import '../../domain/entities/game_board.dart';
import '../../domain/entities/game_outcome.dart';
import '../../domain/entities/game_status.dart';
import '../../domain/entities/player_symbol.dart';

class GameRules {
  const GameRules();

  static const winningPatterns = <List<int>>[
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6],
  ];

  GameOutcome evaluateBoard(GameBoard board) {
    for (final pattern in winningPatterns) {
      final a = board[pattern[0]];
      final b = board[pattern[1]];
      final c = board[pattern[2]];
          if (a != null && a == b && b == c) {
            return GameOutcome(
              status: GameStatus.won,
              winner: a,
              winningPattern: List<int>.from(pattern),
            );
          }
    }

    if (board.isFull) {
      return const GameOutcome(
        status: GameStatus.draw,
      );
    }

    return const GameOutcome(status: GameStatus.inProgress);
  }

  bool isWinning(GameBoard board, PlayerSymbol player) {
    return winningPatterns.any((pattern) {
      return pattern.every((index) => board[index] == player);
    });
  }

  bool isMoveValid(GameBoard board, int index) {
    return index >= 0 && index < board.cells.length && board.isCellEmpty(index);
  }

}

