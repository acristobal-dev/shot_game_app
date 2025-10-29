import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game.dart';
import 'containers/containers.dart';

class InfoGameBar extends ConsumerWidget {
  const InfoGameBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final List<Bullet> bullets = ref.watch(gameProvider).bullets;
    final bool isLoadingNewRound = ref.watch(gameProvider).isLoadingNewRound;
    final Player? currentPlayer = ref.watch(gameProvider).currentPlayer;

    return Stack(
      alignment: Alignment.center,
      children: [
        Divider(
          color: Colors.black,
          thickness: 5,
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.black, width: 3),
            borderRadius: BorderRadius.circular(10),
          ),
          width: screenWidth * 0.8,
          height: 80,
          child: isLoadingNewRound
              ? BulletsContainer(
                  bullets: bullets,
                )
              : Center(
                  child: Text(
                    'TURNO: ${currentPlayer?.name}',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}
