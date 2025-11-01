import 'dart:math';

import 'package:shot_game_app/features/game/domain/entities/game_log.dart';

import '../../domain/domain.dart';

class BotDecisionDatasourceImpl implements PlayerDecisionDatasource {
  @override
  Future<bool> getShootDecision(
    List<Bullet> bullets,
    List<GameLog> logs,
  ) async {
    await Future.delayed(const Duration(seconds: 1));

    final List<Bullet> gameBullets = bullets;

    final int emptyBullets = gameBullets
        .where((bullet) => bullet.isEmpty)
        .length;
    final int fullBulletsCount = gameBullets.length - emptyBullets;

    bool shootHimself = false;

    if (emptyBullets >= fullBulletsCount) {
      shootHimself = _getProbability(0.9);
    } else {
      shootHimself = _getProbability(0.1);
    }

    return shootHimself;
  }

  bool _getProbability(double rate) => Random().nextDouble() < rate;

  @override
  Future<String> loadNewGame() async {
    await Future.delayed(const Duration(seconds: 1));
    return Future.value("Bot Player");
  }
}
