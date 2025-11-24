import 'dart:developer' as developer;

/// Simple logger for the application.
/// In production, this could be replaced with a more sophisticated logging solution.
class AppLogger {
  const AppLogger._();

  static void debug(String message, [Object? error, StackTrace? stackTrace]) {
    developer.log(
      message,
      name: 'TicTacToe',
      level: 800, // Debug level
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void info(String message, [Object? error, StackTrace? stackTrace]) {
    developer.log(
      message,
      name: 'TicTacToe',
      level: 900, // Info level
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void warning(String message, [Object? error, StackTrace? stackTrace]) {
    developer.log(
      message,
      name: 'TicTacToe',
      level: 1000, // Warning level
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void error(
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    developer.log(
      message,
      name: 'TicTacToe',
      level: 1200, // Error level
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void critical(
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    developer.log(
      message,
      name: 'TicTacToe',
      level: 2000, // Critical level
      error: error,
      stackTrace: stackTrace,
    );
  }
}

