import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shot_game_app/features/game/game.dart';

import '../../../../config/router/constants/routes_constants.dart';
import '../widgets/widgets.dart';

class EndGameScreen extends ConsumerWidget {
  const EndGameScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Player player1 = ref.watch(gameProvider).player1;
    final Player player2 = ref.watch(gameProvider).player2;

    return Scaffold(
      body: GestureDetector(
        onTap: () {
          ref.invalidate(gameProvider);
          context.go(RoutesConstants.game);
        },
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: EndGameContainer(
                    player: player1,
                  ),
                ),
                Expanded(
                  child: EndGameContainer(
                    player: player2,
                  ),
                ),
              ],
            ),
            Center(child: InfoEndGameBar()),
          ],
        ),
      ),
    );
  }
}
