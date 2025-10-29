abstract class Player {
  const Player({
    required this.name,
    this.remainingHearts = 4,
  });

  final String name;
  final int remainingHearts;

  bool isPlayerTurn(Player? currentPlayer);

  Player loseHeart({int heartsToLose = 1}) {
    final int remainingHearts = this.remainingHearts - heartsToLose;

    return copyWith(remainingHearts: remainingHearts);
  }

  Player copyWith({int? remainingHearts});
}
