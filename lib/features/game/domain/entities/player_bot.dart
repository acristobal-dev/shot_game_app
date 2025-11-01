import 'player.dart';

class PlayerBot extends Player {
  const PlayerBot({
    required super.name,
    super.remainingHearts,
  });

  @override
  bool isPlayerTurn(Player? currentPlayer) {
    return currentPlayer is PlayerBot;
  }

  @override
  Player copyWith({int? remainingHearts}) {
    return PlayerBot(
      name: name,
      remainingHearts: remainingHearts ?? this.remainingHearts,
    );
  }
}
