import 'package:shot_game_app/features/features.dart';
import 'package:shot_game_app/features/game/domain/entities/game_log.dart';

class PlayerDecisionUseCase {
  PlayerDecisionUseCase({required this.repository});

  final PlayerDecisionRepository repository;

  Future<bool> getShootDecision(List<Bullet> bullets, List<GameLog> logs) {
    return repository.getShootDecision(bullets, logs);
  }

  Future<String> loadNewGame() {
    return repository.loadNewGame();
  }
}
