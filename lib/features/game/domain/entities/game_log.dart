import 'package:shot_game_app/features/game/domain/enums/game_actions.dart';

import 'entities.dart';

class GameLog {
  const GameLog({
    required this.action,
    this.actorName,
    this.player1,
    this.player2,
    this.bulletFired,
    this.bullets,
    this.shootHimself,
  });

  final GameActions action;
  final String? actorName;
  final Player? player1;
  final Player? player2;
  final Bullet? bulletFired;
  final List<Bullet>? bullets;
  final bool? shootHimself;

  @override
  String toString() {
    final String actionDescription = 'Acción: ${action.description}';

    final String logString = switch (action) {
      GameActions.shoot =>
        '''
    Actor: $actorName
    Disparo a si mismo: $shootHimself
    Bala disparada: ${bulletFired?.isEmpty == true ? 'Vacía' : 'Llena'}
    Player 1 - Hearts: ${player1?.remainingHearts},
    Player 2 - Hearts: ${player2?.remainingHearts}
''',
      GameActions.newRound =>
        '''
  Balas: ${bullets?.length},
  Balas llenas: ${bullets?.where((b) => !b.isEmpty).length ?? 0}
''',
    };

    return '$actionDescription\n$logString';
  }
}
