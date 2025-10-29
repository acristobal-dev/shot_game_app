import 'package:shot_game_app/features/game/domain/datasources/game_datasource.dart';
import 'package:shot_game_app/features/game/domain/entities/bullet.dart';
import 'package:shot_game_app/features/game/domain/repositories/game_repository.dart';

class GameRepositoryImpl implements GameRepository {
  GameRepositoryImpl({required this.dataSource});

  final GameDatasource dataSource;

  @override
  List<Bullet> getBullets() {
    return dataSource.getBullets();
  }
}
