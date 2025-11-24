import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/logging/app_logger.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/game_difficulty.dart';
import '../../domain/entities/game_mode.dart';
import '../../domain/usecases/reset_board_usecase.dart';
import '../mappers/game_failure_mapper.dart';
import '../models/game_feedback.dart';
import '../states/game_view_state.dart';
import 'ai_turn_executor.dart';
import 'game_state_reducer.dart';
import 'game_turn_executor.dart';
import 'game_turn_result.dart';

class GameController extends StateNotifier<GameViewState> {
  GameController({
    required GameTurnExecutor turnExecutor,
    required AiTurnExecutor aiTurnExecutor,
    required ResetBoardUseCase resetBoard,
    required GameStateReducer reducer,
    required GameFailureMapper failureMapper,
  })  : _turnExecutor = turnExecutor,
        _aiTurnExecutor = aiTurnExecutor,
        _resetBoard = resetBoard,
        _reducer = reducer,
        _failureMapper = failureMapper,
        super(GameViewState.initial()) {
    AppLogger.info('GameController initialized');
    if (_shouldPlayAiTurn()) {
      _triggerAiTurn();
    }
  }

  final GameTurnExecutor _turnExecutor;
  final AiTurnExecutor _aiTurnExecutor;
  final ResetBoardUseCase _resetBoard;
  final GameStateReducer _reducer;
  final GameFailureMapper _failureMapper;

  Future<void> onTileTapped(int index) async {
    if (!_isValidIndex(index)) {
      AppLogger.warning('Invalid tile index tapped: $index');
      _handleFailure(ValidationFailure.invalidIndex(index));
      return;
    }

    if (state.isBoardLocked) {
      return;
    }

    if (!state.board.isCellEmpty(index)) {
      _handleFailure(ValidationFailure.cellOccupied(index));
      return;
    }

    final turnResult = await _turnExecutor.execute(
      board: state.board,
      index: index,
      player: state.currentTurn,
    );

    await _handleTurnResult(turnResult);
  }

  Future<void> resetRound({
    bool keepScore = true,
    GameFeedbackMessage? successMessage,
  }) async {
    final response = await _resetBoard(const NoParams());
    await response.match(
      (failure) async => _handleFailure(failure),
      (board) async {
        var nextState = _reducer.resetRound(
          state: state,
          board: board,
          keepScore: keepScore,
        );

        final feedbackMessage =
            successMessage ??
            (keepScore
                ? GameFeedbackMessage.roundReset
                : GameFeedbackMessage.newMatch);

        nextState = _reducer.applyFeedback(
          nextState,
          feedback: GameFeedback(
            message: feedbackMessage,
            type: GameFeedbackType.success,
          ),
        );

        state = nextState;

        if (_shouldPlayAiTurn()) {
          _triggerAiTurn();
        }
      },
    );
  }

  void changeDifficulty(GameDifficulty difficulty) {
    if (!state.settings.mode.isVersusAi ||
        state.settings.difficulty == difficulty) {
      return;
    }
    state = state.copyWith(
      settings: state.settings.copyWith(difficulty: difficulty),
    );
    resetRound().catchError((error, stackTrace) {
      AppLogger.error('Failed to reset round', error, stackTrace);
      _handleFailure(UnexpectedFailure('Failed to reset round: $error'));
    });
  }

  void changeMode(GameMode mode) {
    if (state.settings.mode == mode) {
      return;
    }

    state = _reducer.changeMode(state, mode);
    resetRound().catchError((error, stackTrace) {
      AppLogger.error('Failed to reset round', error, stackTrace);
      _handleFailure(UnexpectedFailure('Failed to reset round: $error'));
    });
  }

  void toggleStartingPlayer() {
    final updatedSettings = state.settings.copyWith(
      startingSymbol: state.settings.startingSymbol.opposite,
      humanSymbol: state.settings.humanSymbol.opposite,
      aiSymbol: state.settings.aiSymbol.opposite,
    );
    state = state.copyWith(settings: updatedSettings);
    resetRound(successMessage: GameFeedbackMessage.starterToggled).catchError((
      error,
      stackTrace,
    ) {
      AppLogger.error('Failed to reset round', error, stackTrace);
      _handleFailure(UnexpectedFailure('Failed to reset round: $error'));
    });
  }

  Future<void> _handleTurnResult(
    Either<Failure, GameTurnResult> result,
  ) async {
    await result.match(
      (failure) async {
        AppLogger.warning('Turn failed: ${failure.message}');
        _handleFailure(failure);
      },
      (turnResult) async {
        state = _reducer.applyTurn(
          state: state,
          result: turnResult,
        );
        if (_shouldPlayAiTurn()) {
          _triggerAiTurn();
        }
      },
    );
  }

  Future<void> _playAiTurn() async {
    AppLogger.debug(
      'AI turn started (difficulty: ${state.settings.difficulty})',
    );
    state = _reducer.markAiThinking(state, value: true);
    final aiResult = await _aiTurnExecutor.playTurn(state);
    state = _reducer.markAiThinking(state, value: false);
    await _handleTurnResult(aiResult);
  }

  void _triggerAiTurn() {
    _playAiTurn().catchError((error, stackTrace) {
      AppLogger.error('AI turn failed', error, stackTrace);
      _handleFailure(UnexpectedFailure('AI turn failed: $error'));
    });
  }

  bool _isValidIndex(int index) {
    return index >= 0 && index < state.board.cells.length;
  }

  bool _shouldPlayAiTurn() {
    return state.settings.mode.isVersusAi &&
        state.currentTurn == state.settings.aiSymbol &&
        !state.status.isTerminal;
  }

  void _handleFailure(Failure failure) {
    AppLogger.warning('Game error: ${failure.message}');
    state = _reducer.applyFeedback(
      state,
      feedback: _failureMapper.fromFailure(failure),
    );
  }
}
