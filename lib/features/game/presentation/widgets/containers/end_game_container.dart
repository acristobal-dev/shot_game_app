import 'package:flutter/material.dart';

import '../../../game.dart';

class EndGameContainer extends StatelessWidget {
  const EndGameContainer({super.key, required this.player});

  final Player player;

  @override
  Widget build(BuildContext context) {
    final bool isWinner = player.remainingHearts > 0;

    return Stack(
      children: [
        Image.asset(
          width: double.infinity,
          height: double.infinity,
          isWinner ? 'assets/gifs/smile_cat.gif' : 'assets/gifs/wet_cat.gif',
          repeat: ImageRepeat.repeat,
          fit: BoxFit.cover,
        ),
        Center(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              isWinner ? '${player.name} GANÓ!' : '${player.name} PERDIÓ!',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: isWinner ? Colors.greenAccent : Colors.redAccent,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
