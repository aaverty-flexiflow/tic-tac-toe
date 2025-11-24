import 'package:equatable/equatable.dart';

import '../../../../core/constants/app_constants.dart';
import 'player_symbol.dart';

class GameBoard extends Equatable {
  const GameBoard._(this.cells);

  factory GameBoard.empty() =>
      GameBoard._(List<PlayerSymbol?>.filled(AppConstants.boardSize, null));

  final List<PlayerSymbol?> cells;

  /// Returns the symbol at the given index, or null if index is invalid.
  PlayerSymbol? operator [](int index) {
    if (!_isValidIndex(index)) {
      return null;
    }
    return cells[index];
  }

  /// Places a symbol at the given index. Returns a new board instance.
  /// Throws [RangeError] if index is invalid.
  GameBoard placeSymbol(int index, PlayerSymbol symbol) {
    if (!_isValidIndex(index)) {
      throw RangeError.index(
        index,
        cells,
        'Index must be between ${AppConstants.minIndex} and ${AppConstants.maxIndex}',
      );
    }
    if (!isCellEmpty(index)) {
      throw StateError('Cell at index $index is already occupied');
    }
    final nextCells = List<PlayerSymbol?>.from(cells);
    nextCells[index] = symbol;
    return GameBoard._(nextCells);
  }

  /// Checks if a cell is empty. Returns false if index is invalid.
  bool isCellEmpty(int index) {
    if (!_isValidIndex(index)) {
      return false;
    }
    return cells[index] == null;
  }

  bool get isFull => !cells.contains(null);

  /// Returns a list of available move indices.
  /// Returns empty list if board is full.
  List<int> get availableMoves {
    if (isFull) {
      return [];
    }
    final result = <int>[];
    for (var i = 0; i < cells.length; i++) {
      if (cells[i] == null) {
        result.add(i);
      }
    }
    return result;
  }

  bool _isValidIndex(int index) {
    return index >= AppConstants.minIndex && index <= AppConstants.maxIndex;
  }

  @override
  List<Object?> get props => [cells];
}

