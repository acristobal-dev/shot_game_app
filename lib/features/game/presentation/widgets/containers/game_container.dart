import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../game.dart';
import '../widgets.dart';

class GameContainer extends ConsumerWidget {
  const GameContainer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Player player1 = ref.watch(gameProvider).player1;
    final Player player2 = ref.watch(gameProvider).player2;
    final bool isLoadingNewRound = ref.watch(gameProvider).isLoadingNewRound;
    final bool isShooting = ref.watch(gameProvider).isShooting;
    final bool isBotTurn = ref.watch(gameProvider).currentPlayer is PlayerBot;

    final bool showButton = !isLoadingNewRound && !isShooting && !isBotTurn;

    return Column(
      children: [
        Expanded(
          child: PlayerContainer(
            player: player1,
            showButton: showButton,
            configAnimation: GameUtils.player1AnimationConfig,
            onPressed: () {
              ref.read(gameProvider.notifier).shoot(shootedPlayer: player1);
            },
          ),
        ),
        InfoGameBar(),
        Expanded(
          child: PlayerContainer(
            player: player2,
            showButton: showButton,
            configAnimation: GameUtils.player2AnimationConfig,
            onPressed: () {
              ref.read(gameProvider.notifier).shoot(shootedPlayer: player2);
            },
          ),
        ),
      ],
    );
  }
}
