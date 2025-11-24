// coverage:ignore-file

class AppConstants {
  const AppConstants._();

  static const boardSize = 9;
  static const boardDimension = 3;
  static const double boardAspectRatio = 1;

  // AI Engine constants
  static const int minScore = -1000;
  static const int maxScore = 1000;
  static const int winScore = 10;
  static const int loseScore = -10;
  static const int drawScore = 0;

  // Validation
  static const int minIndex = 0;
  static const int maxIndex = boardSize - 1;
}

