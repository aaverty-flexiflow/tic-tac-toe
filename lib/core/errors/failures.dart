import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

enum ValidationFailureCode {
  invalidIndex,
  cellOccupied,
  boardFull,
  invalidMove,
}

class ValidationFailure extends Failure {
  const ValidationFailure._({
    required this.code,
    required String message,
    this.details,
  }) : super(message);

  final ValidationFailureCode code;
  final Object? details;

  factory ValidationFailure.invalidIndex(int index) =>
      ValidationFailure._(
        code: ValidationFailureCode.invalidIndex,
        message: 'Invalid index: $index. Must be between 0 and 8.',
        details: index,
      );

  factory ValidationFailure.cellOccupied(int index) =>
      ValidationFailure._(
        code: ValidationFailureCode.cellOccupied,
        message: 'Cell at position $index is already occupied.',
        details: index,
      );

  factory ValidationFailure.boardFull() =>
      const ValidationFailure._(
        code: ValidationFailureCode.boardFull,
        message: 'Board is already full. No moves available.',
      );

  factory ValidationFailure.invalidMove() =>
      const ValidationFailure._(
        code: ValidationFailureCode.invalidMove,
        message: 'Invalid move. Please try again.',
      );

  @override
  List<Object?> get props => [message, code, details];
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'An unexpected error occurred']);
}

