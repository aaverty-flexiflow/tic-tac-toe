enum GameStatus {
  inProgress,
  won,
  draw;

  bool get isTerminal => this == GameStatus.won || this == GameStatus.draw;
}

