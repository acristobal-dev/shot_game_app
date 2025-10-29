import 'entities.dart';

class Player2 extends Player {
  const Player2({
    required super.name,
    super.remainingHearts,
  });

  @override
  bool isPlayerTurn(Player? currentPlayer) {
    return currentPlayer is Player2;
  }

  @override
  Player copyWith({int? remainingHearts}) {
    return Player2(
      name: name,
      remainingHearts: remainingHearts ?? this.remainingHearts,
    );
  }
}
