import 'package:go_router/go_router.dart';
import 'package:shot_game_app/config/router/constants/routes_constants.dart';

import '../../features/features.dart';

class AppRouter {
  GoRouter get getRouter {
    return GoRouter(
      initialLocation: RoutesConstants.game,
      routes: [
        GoRoute(
          path: RoutesConstants.game,
          builder: (context, state) {
            return const GameScreen();
          },
        ),
        GoRoute(
          path: RoutesConstants.endGame,
          builder: (context, state) {
            return const EndGameScreen();
          },
        ),
      ],
    );
  }
}
