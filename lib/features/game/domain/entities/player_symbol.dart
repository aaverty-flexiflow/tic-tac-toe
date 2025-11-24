enum PlayerSymbol {
  x,
  o;

  PlayerSymbol get opposite => this == PlayerSymbol.x ? PlayerSymbol.o : PlayerSymbol.x;

  String get label => this == PlayerSymbol.x ? 'X' : 'O';
}

