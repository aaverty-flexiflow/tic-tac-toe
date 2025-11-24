import 'package:equatable/equatable.dart';

import 'game_status.dart';
import 'player_symbol.dart';

class GameOutcome extends Equatable {
  const GameOutcome({
    required this.status,
    this.winner,
    this.winningPattern,
  });

  final GameStatus status;
  final PlayerSymbol? winner;
  final List<int>? winningPattern;

  GameOutcome copyWith({
    GameStatus? status,
    PlayerSymbol? winner,
    List<int>? winningPattern,
  }) {
    return GameOutcome(
      status: status ?? this.status,
      winner: winner ?? this.winner,
      winningPattern: winningPattern ?? this.winningPattern,
    );
  }

  @override
  List<Object?> get props => [status, winner, winningPattern];
}

