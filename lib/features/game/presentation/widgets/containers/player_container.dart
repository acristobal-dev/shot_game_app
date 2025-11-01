import 'package:flutter/material.dart';
import 'package:shot_game_app/features/game/presentation/widgets/player_animation_widget.dart';
import 'package:shot_game_app/services/animation/models/config_animation.dart';

import '../../../domain/domain.dart';
import '../widgets.dart';

class PlayerContainer extends StatelessWidget {
  const PlayerContainer({
    super.key,
    required this.player,
    required this.showButton,
    required this.configAnimation,
    required this.onPressed,
  });

  final Player player;
  final bool showButton;
  final ConfigAnimation configAnimation;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: PlayerAnimationWidget(
            config: configAnimation,
          ),
        ),
        Visibility(
          visible: showButton,
          child: Center(
            child: ShotButton(
              onPressed: onPressed,
            ),
          ),
        ),
        Positioned(
          top: 50,
          left: 20,
          child: StatusPlayerContainer(
            player: player,
          ),
        ),
      ],
    );
  }
}
