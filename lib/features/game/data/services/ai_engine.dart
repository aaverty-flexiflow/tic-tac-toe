import 'dart:math';

import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/game_board.dart';
import '../../domain/entities/game_difficulty.dart';
import '../../domain/entities/player_symbol.dart';
import 'game_rules.dart';

class AiEngine {
  AiEngine(this._rules);

  final GameRules _rules;
  final _random = Random();

  int pickMove({
    required GameBoard board,
    required GameDifficulty difficulty,
    required PlayerSymbol aiPlayer,
  }) {
    switch (difficulty) {
      case GameDifficulty.easy:
        return _heuristicMove(board, aiPlayer);
      case GameDifficulty.medium:
        return _minimaxMove(
          board: board,
          aiPlayer: aiPlayer,
          depthLimit: 3,
        );
      case GameDifficulty.hard:
        return _minimaxMove(
          board: board,
          aiPlayer: aiPlayer,
        );
    }
  }

  int _heuristicMove(GameBoard board, PlayerSymbol aiPlayer) {
    final opponent = aiPlayer.opposite;

    final winMove = _findWinningMove(board, aiPlayer);
    if (winMove != null) {
      return winMove;
    }

    final blockMove = _findWinningMove(board, opponent);
    if (blockMove != null) {
      return blockMove;
    }

    if (board.isCellEmpty(4)) {
      return 4;
    }

    final corners = [0, 2, 6, 8].where(board.isCellEmpty).toList();
    if (corners.isNotEmpty) {
      return corners[_random.nextInt(corners.length)];
    }

    final remaining = board.availableMoves;
    return remaining[_random.nextInt(remaining.length)];
  }

  int? _findWinningMove(GameBoard board, PlayerSymbol player) {
    for (final move in board.availableMoves) {
      final simulated = board.placeSymbol(move, player);
      if (_rules.isWinning(simulated, player)) {
        return move;
      }
    }
    return null;
  }

  int _minimaxMove({
    required GameBoard board,
    required PlayerSymbol aiPlayer,
    int? depthLimit,
  }) {
    final availableMoves = board.availableMoves;
    if (availableMoves.isEmpty) {
      throw StateError('No available moves on board');
    }

    var bestScore = AppConstants.minScore;
    var bestMove = availableMoves.first;

    for (final move in availableMoves) {
      final simulated = board.placeSymbol(move, aiPlayer);
      final score = _minimaxWithAlphaBeta(
        board: simulated,
        depth: 0,
        alpha: AppConstants.minScore,
        beta: AppConstants.maxScore,
        maximizing: false,
        currentPlayer: aiPlayer.opposite,
        aiPlayer: aiPlayer,
        depthLimit: depthLimit,
      );
      if (score > bestScore) {
        bestScore = score;
        bestMove = move;
      }
    }
    return bestMove;
  }

  /// Minimax algorithm with alpha-beta pruning for optimization.
  /// Returns the best score for the current player.
  int _minimaxWithAlphaBeta({
    required GameBoard board,
    required int depth,
    required int alpha,
    required int beta,
    required bool maximizing,
    required PlayerSymbol currentPlayer,
    required PlayerSymbol aiPlayer,
    int? depthLimit,
  }) {
    final outcome = _rules.evaluateBoard(board);
    if (outcome.winner == aiPlayer) {
      return AppConstants.winScore - depth;
    } else if (outcome.winner == aiPlayer.opposite) {
      return depth + AppConstants.loseScore;
    } else if (outcome.status.isTerminal) {
      return AppConstants.drawScore;
    }

    if (depthLimit != null && depth >= depthLimit) {
      return AppConstants.drawScore;
    }

    final availableMoves = board.availableMoves;
    if (availableMoves.isEmpty) {
      return AppConstants.drawScore;
    }

    if (maximizing) {
      var currentAlpha = alpha;
      for (final move in availableMoves) {
        final simulated = board.placeSymbol(move, currentPlayer);
        final score = _minimaxWithAlphaBeta(
          board: simulated,
          depth: depth + 1,
          alpha: currentAlpha,
          beta: beta,
          maximizing: false,
          currentPlayer: currentPlayer.opposite,
          aiPlayer: aiPlayer,
          depthLimit: depthLimit,
        );
        currentAlpha = max(currentAlpha, score);
        if (beta <= currentAlpha) {
          break; // Alpha-beta pruning: cut off branch
        }
      }
      return currentAlpha;
    } else {
      var currentBeta = beta;
      for (final move in availableMoves) {
        final simulated = board.placeSymbol(move, currentPlayer);
        final score = _minimaxWithAlphaBeta(
          board: simulated,
          depth: depth + 1,
          alpha: alpha,
          beta: currentBeta,
          maximizing: true,
          currentPlayer: currentPlayer.opposite,
          aiPlayer: aiPlayer,
          depthLimit: depthLimit,
        );
        currentBeta = min(currentBeta, score);
        if (currentBeta <= alpha) {
          break; // Alpha-beta pruning: cut off branch
        }
      }
      return currentBeta;
    }
  }
}

