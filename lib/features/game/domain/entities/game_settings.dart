import 'package:equatable/equatable.dart';

import 'game_difficulty.dart';
import 'game_mode.dart';
import 'player_symbol.dart';

class GameSettings extends Equatable {
  const GameSettings({
    required this.mode,
    required this.difficulty,
    required this.humanSymbol,
    required this.aiSymbol,
    required this.startingSymbol,
  });

  factory GameSettings.initial() => const GameSettings(
        mode: GameMode.versusAi,
        difficulty: GameDifficulty.easy,
        humanSymbol: PlayerSymbol.x,
        aiSymbol: PlayerSymbol.o,
        startingSymbol: PlayerSymbol.x,
      );

  GameSettings swapStartingPlayer() => copyWith(
        startingSymbol: startingSymbol.opposite,
        humanSymbol: mode.isVersusAi ? startingSymbol : humanSymbol.opposite,
        aiSymbol: mode.isVersusAi ? startingSymbol.opposite : aiSymbol,
      );

  final GameMode mode;
  final GameDifficulty difficulty;
  final PlayerSymbol humanSymbol;
  final PlayerSymbol aiSymbol;
  final PlayerSymbol startingSymbol;

  GameSettings copyWith({
    GameMode? mode,
    GameDifficulty? difficulty,
    PlayerSymbol? humanSymbol,
    PlayerSymbol? aiSymbol,
    PlayerSymbol? startingSymbol,
  }) {
    return GameSettings(
      mode: mode ?? this.mode,
      difficulty: difficulty ?? this.difficulty,
      humanSymbol: humanSymbol ?? this.humanSymbol,
      aiSymbol: aiSymbol ?? this.aiSymbol,
      startingSymbol: startingSymbol ?? this.startingSymbol,
    );
  }

  @override
  List<Object?> get props => [
        mode,
        difficulty,
        humanSymbol,
        aiSymbol,
        startingSymbol,
      ];
}

