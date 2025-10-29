import 'package:shot_game_app/features/game/domain/entities/bullet.dart';

import '../repositories/game_repository.dart';

class GameUseCase {
  GameUseCase({required this.repository});

  final GameRepository repository;

  List<Bullet> fetchBullets() {
    return repository.getBullets();
  }
}
