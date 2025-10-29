import 'dart:math';

import 'package:shot_game_app/features/game/domain/datasources/game_datasource.dart';
import 'package:shot_game_app/features/game/domain/entities/bullet.dart';

class GameDatasourceImpl implements GameDatasource {
  @override
  List<Bullet> getBullets() {
    final Random random = Random();

    final int bulletCount =
        random.nextInt(5 - 1) + 2; // +2 para asegurar que al menos haya 2 balas

    final List<Bullet> bullets = List<Bullet>.generate(bulletCount, (index) {
      return Bullet(isEmpty: false);
    });

    bullets[1] = Bullet(isEmpty: true);

    if (bulletCount > 2) {
      for (int i = 2; i < bulletCount; i++) {
        if (random.nextBool()) {
          bullets[i] = Bullet(isEmpty: true);
        }
      }
    }

    bullets.sort((a, b) {
      if (a.isEmpty == b.isEmpty) {
        return 0;
      }

      return a.isEmpty ? 1 : -1;
    });

    return bullets;
  }
}
