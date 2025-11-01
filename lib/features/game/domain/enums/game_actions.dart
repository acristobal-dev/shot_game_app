enum GameActions {
  shoot('Disparo'),
  newRound('Nueva Ronda');

  const GameActions(this.description);
  final String description;
}
