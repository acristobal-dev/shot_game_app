import 'package:shot_game_app/services/animation/models/config_animation.dart';

class GameUtils {
  static const ConfigAnimation player1AnimationConfig = ConfigAnimation(
    assetPath: 'assets/animations/cat_animation.riv',
    artboardName: 'Front_cat',
    instanceId: 'player1',
    stateMachine: 'State Machine Front',
  );
  static const ConfigAnimation player2AnimationConfig = ConfigAnimation(
    assetPath: 'assets/animations/cat_animation.riv',
    artboardName: 'Back_cat',
    instanceId: 'player2',
    stateMachine: 'State Machine Back',
  );
}
