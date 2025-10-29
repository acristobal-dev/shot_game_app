import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shot_game_app/config/router/constants/routes_constants.dart';
import 'package:shot_game_app/features/game/presentation/presentation.dart';

import '../widgets/widgets.dart';

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(gameProvider.notifier).loadNewRound();
      ref.listenManual(
        gameProvider.select((GameState state) => state.isEndGame),
        (bool? previous, bool next) {
          if (next) {
            context.go(RoutesConstants.endGame);
          }
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BackgroundGame(),
          GameContainer(),
        ],
      ),
    );
  }
}
