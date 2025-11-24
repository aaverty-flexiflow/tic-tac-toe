import '../../domain/entities/game_board.dart';
import '../../domain/entities/game_mode.dart';
import '../../domain/entities/game_status.dart';
import '../../domain/entities/player_symbol.dart';
import '../models/game_feedback.dart';
import '../states/game_view_state.dart';
import 'game_turn_result.dart';

class GameStateReducer {
  const GameStateReducer();

  GameViewState applyTurn({
    required GameViewState state,
    required GameTurnResult result,
  }) {
    final outcome = result.outcome;
    switch (outcome.status) {
      case GameStatus.won:
        final winner = outcome.winner ?? result.player;
        return state
            .copyWith(
              board: result.board,
              status: GameStatus.won,
              winner: winner,
              isAiThinking: false,
              winningPattern: outcome.winningPattern,
              feedback: null,
            )
            .updateScore(
              winner,
              pattern: outcome.winningPattern,
            );
      case GameStatus.draw:
        return state.copyWith(
          board: result.board,
          status: GameStatus.draw,
          winner: null,
          isAiThinking: false,
          winningPattern: null,
          feedback: null,
        );
      case GameStatus.inProgress:
        final nextPlayer = result.player.opposite;
        return state.copyWith(
          board: result.board,
          currentTurn: nextPlayer,
          status: GameStatus.inProgress,
          isAiThinking: false,
          winningPattern: null,
          feedback: null,
        );
    }
  }

  GameViewState markAiThinking(GameViewState state, {required bool value}) {
    return state.copyWith(isAiThinking: value);
  }

  GameViewState applyFeedback(
    GameViewState state, {
    required GameFeedback feedback,
  }) {
    return state.copyWith(
      feedback: feedback,
      winner: null,
    );
  }

  GameViewState clearFeedback(GameViewState state) {
    return state.copyWith(clearFeedback: true);
  }

  GameViewState resetRound({
    required GameViewState state,
    required GameBoard board,
    required bool keepScore,
  }) {
    return GameViewState(
      board: board,
      settings: state.settings,
      currentTurn: state.settings.startingSymbol,
      status: GameStatus.inProgress,
      scoreboard: Map<PlayerSymbol, int>.from(
        keepScore ? state.scoreboard : _zeroScore(),
      ),
      feedback: null,
      winningPattern: null,
    );
  }

  GameViewState changeMode(GameViewState state, GameMode mode) {
    final updatedSettings = state.settings.copyWith(
      mode: mode,
      humanSymbol:
          mode.isVersusAi ? state.settings.startingSymbol : PlayerSymbol.x,
      aiSymbol:
          mode.isVersusAi ? state.settings.startingSymbol.opposite : PlayerSymbol.o,
    );
    return state.copyWith(settings: updatedSettings);
  }

  Map<PlayerSymbol, int> _zeroScore() =>
      {PlayerSymbol.x: 0, PlayerSymbol.o: 0};
}

