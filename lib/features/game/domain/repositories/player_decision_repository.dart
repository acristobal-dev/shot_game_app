import 'package:shot_game_app/features/game/domain/domain.dart';
import 'package:shot_game_app/features/game/domain/entities/game_log.dart';

abstract interface class PlayerDecisionRepository {
  Future<bool> getShootDecision(List<Bullet> bullets, List<GameLog> logs);
  Future<String> loadNewGame();
}
