import 'entities.dart';

class Player1 extends Player {
  const Player1({
    required super.name,
    super.remainingHearts,
  });

  @override
  bool isPlayerTurn(Player? currentPlayer) {
    return currentPlayer is Player1;
  }

  @override
  Player copyWith({int? remainingHearts}) {
    return Player1(
      name: name,
      remainingHearts: remainingHearts ?? this.remainingHearts,
    );
  }
}
