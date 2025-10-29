import 'package:flutter/material.dart';

import '../../../domain/domain.dart';
import '../widgets.dart';

class PlayerContainer extends StatelessWidget {
  const PlayerContainer({
    super.key,
    required this.player,
    required this.isLoadingNewRound,
    required this.onPressed,
  });

  final Player player;
  final bool isLoadingNewRound;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Stack(
      children: [
        Center(
          child: Icon(
            Icons.person,
            size: screenWidth * 0.8,
          ),
        ),
        Visibility(
          visible: !isLoadingNewRound,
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
