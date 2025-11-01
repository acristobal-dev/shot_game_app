import 'package:shot_game_app/features/game/domain/domain.dart';

import '../entities/game_log.dart';

abstract interface class PlayerDecisionDatasource {
  Future<bool> getShootDecision(List<Bullet> bullets, List<GameLog> logs);
  Future<String> loadNewGame();
}
