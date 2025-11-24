import 'package:flutter_test/flutter_test.dart';

import 'package:tic_tac_toe/features/game/domain/entities/game_status.dart';
import 'package:tic_tac_toe/features/game/domain/entities/player_symbol.dart';
import 'package:tic_tac_toe/features/game/presentation/models/game_feedback.dart';
import 'package:tic_tac_toe/features/game/presentation/states/game_view_state.dart';

void main() {
  group('GameViewState', () {
    test('initial state should have empty board and default settings', () {
      final state = GameViewState.initial();

      expect(state.board.isFull, false);
      expect(state.status, GameStatus.inProgress);
      expect(state.scoreboard[PlayerSymbol.x], 0);
      expect(state.scoreboard[PlayerSymbol.o], 0);
      expect(state.isAiThinking, false);
      expect(state.feedback, isNull);
    });

    test('isBoardLocked should return true when status is terminal', () {
      final state = GameViewState.initial().copyWith(
        status: GameStatus.won,
      );

      expect(state.isBoardLocked, true);
    });

    test('isBoardLocked should return true when AI is thinking', () {
      final state = GameViewState.initial().copyWith(
        isAiThinking: true,
      );

      expect(state.isBoardLocked, true);
    });

    test('isBoardLocked should return false when game is in progress', () {
      final state = GameViewState.initial().copyWith(
        status: GameStatus.inProgress,
        isAiThinking: false,
      );

      expect(state.isBoardLocked, false);
    });

    test('copyWith should update specified fields', () {
      final initial = GameViewState.initial();
      final newBoard = initial.board.placeSymbol(0, PlayerSymbol.x);
      final updated = initial.copyWith(
        board: newBoard,
        currentTurn: PlayerSymbol.o,
      );

      expect(updated.board[0], PlayerSymbol.x);
      expect(updated.currentTurn, PlayerSymbol.o);
      expect(updated.status, initial.status);
    });

    test('copyWith should clear feedback when clearFeedback is true', () {
      final state = GameViewState.initial().copyWith(
        feedback: const GameFeedback(
          message: GameFeedbackMessage.roundReset,
          type: GameFeedbackType.success,
        ),
      );

      final cleared = state.copyWith(clearFeedback: true);

      expect(cleared.feedback, isNull);
    });

    test('updateScore should increment score for given symbol', () {
      final state = GameViewState.initial();
      final updated = state.updateScore(PlayerSymbol.x);

      expect(updated.scoreboard[PlayerSymbol.x], 1);
      expect(updated.scoreboard[PlayerSymbol.o], 0);
      expect(updated.winner, PlayerSymbol.x);
    });

    test('updateScore should increment existing score', () {
      final state = GameViewState.initial().copyWith(
        scoreboard: {PlayerSymbol.x: 2, PlayerSymbol.o: 1},
      );
      final updated = state.updateScore(PlayerSymbol.x);

      expect(updated.scoreboard[PlayerSymbol.x], 3);
      expect(updated.scoreboard[PlayerSymbol.o], 1);
    });

    test('updateScore should set winner to the symbol', () {
      final state = GameViewState.initial();
      final updated = state.updateScore(PlayerSymbol.o);

      expect(updated.winner, PlayerSymbol.o);
    });
  });
}

