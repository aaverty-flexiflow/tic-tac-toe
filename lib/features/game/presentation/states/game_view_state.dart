import 'package:equatable/equatable.dart';

import '../../domain/entities/game_board.dart';
import '../../domain/entities/game_settings.dart';
import '../../domain/entities/game_status.dart';
import '../../domain/entities/player_symbol.dart';
import '../models/game_feedback.dart';

class GameViewState extends Equatable {
  const GameViewState({
    required this.board,
    required this.settings,
    required this.currentTurn,
    required this.status,
    required this.scoreboard,
    this.winner,
    this.isAiThinking = false,
    this.feedback,
    this.winningPattern,
  });

  factory GameViewState.initial() => GameViewState(
        board: GameBoard.empty(),
        settings: GameSettings.initial(),
        currentTurn: GameSettings.initial().startingSymbol,
        status: GameStatus.inProgress,
        scoreboard: {
          PlayerSymbol.x: 0,
          PlayerSymbol.o: 0,
        },
      );

  final GameBoard board;
  final GameSettings settings;
  final PlayerSymbol currentTurn;
  final GameStatus status;
  final PlayerSymbol? winner;
  final Map<PlayerSymbol, int> scoreboard;
  final bool isAiThinking;
  final GameFeedback? feedback;
  final List<int>? winningPattern;

  bool get isBoardLocked => status.isTerminal || isAiThinking;

  GameViewState copyWith({
    GameBoard? board,
    GameSettings? settings,
    PlayerSymbol? currentTurn,
    GameStatus? status,
    PlayerSymbol? winner,
    Map<PlayerSymbol, int>? scoreboard,
    bool? isAiThinking,
    GameFeedback? feedback,
    bool clearFeedback = false,
    List<int>? winningPattern,
    bool clearWinningPattern = false,
  }) {
    return GameViewState(
      board: board ?? this.board,
      settings: settings ?? this.settings,
      currentTurn: currentTurn ?? this.currentTurn,
      status: status ?? this.status,
      winner: winner ?? (clearFeedback ? null : this.winner),
      scoreboard: scoreboard ?? this.scoreboard,
      isAiThinking: isAiThinking ?? this.isAiThinking,
      feedback: clearFeedback ? null : feedback ?? this.feedback,
      winningPattern:
          clearWinningPattern ? null : winningPattern ?? this.winningPattern,
    );
  }

  GameViewState updateScore(
    PlayerSymbol symbol, {
    List<int>? pattern,
  }) {
    final updatedScore = Map<PlayerSymbol, int>.from(scoreboard);
    updatedScore[symbol] = (updatedScore[symbol] ?? 0) + 1;
    return copyWith(
      scoreboard: updatedScore,
      winner: symbol,
      winningPattern: pattern ?? winningPattern,
    );
  }

  @override
  List<Object?> get props => [
        board,
        settings,
        currentTurn,
        status,
        winner,
        scoreboard,
        isAiThinking,
        feedback,
        winningPattern,
      ];
}

