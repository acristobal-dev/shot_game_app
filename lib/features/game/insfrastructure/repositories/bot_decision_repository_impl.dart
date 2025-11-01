import '../../domain/domain.dart';
import '../../domain/entities/game_log.dart';

class BotDecisionRepositoryImpl implements PlayerDecisionRepository {
  BotDecisionRepositoryImpl({required this.datasource});

  final PlayerDecisionDatasource datasource;

  @override
  Future<bool> getShootDecision(List<Bullet> bullets, List<GameLog> logs) {
    return datasource.getShootDecision(bullets, logs);
  }

  @override
  Future<String> loadNewGame() {
    return datasource.loadNewGame();
  }
}
