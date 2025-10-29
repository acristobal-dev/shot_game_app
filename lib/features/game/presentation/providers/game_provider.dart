import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shot_game_app/features/game/insfrastructure/datasources/game_datasource_impl.dart';
import 'package:shot_game_app/features/game/insfrastructure/repositories/game_repository_impl.dart';

import '../../domain/domain.dart';

final gameProvider = StateNotifierProvider(
  (Ref ref) {
    final GameUseCase gameUseCase = GameUseCase(
      repository: GameRepositoryImpl(dataSource: GameDatasourceImpl()),
    );

    return GameStateNofier(gameUseCase: gameUseCase);
  },
);

class GameStateNofier extends StateNotifier<GameState> {
  GameStateNofier({required this.gameUseCase})
    : super(
        GameState(
          player1: Player1(name: 'Juanito'),
          player2: Player2(name: 'Pepito'),
        ),
      );

  final GameUseCase gameUseCase;

  void loadNewRound() async {
    _loadNewBullets();
    final Player currentPlayer = state.player1;
    state = state.copyWith(currentPlayer: currentPlayer);
  }

  void _loadBullet() {
    final int randomIndex = Random().nextInt(state.bullets.length);
    final Bullet currentBullet = state.bullets[randomIndex];
    final List<Bullet> updatedBullets = state.bullets..removeAt(randomIndex);

    state = state.copyWith(
      currentBullet: currentBullet,
      bullets: updatedBullets,
    );
  }

  void _loadNewBullets() async {
    state = state.copyWith(isLoadingNewRound: true);
    final List<Bullet> bullets = gameUseCase.fetchBullets();
    state = state.copyWith(bullets: bullets);
    await Future.delayed(const Duration(seconds: 2));
    _loadBullet();
    state = state.copyWith(isLoadingNewRound: false);
  }

  void shoot({required Player shootedPlayer}) {
    final bool isShootingHimself = state.currentPlayer == shootedPlayer;
    final bool isCurrentBulletEmpty = state.currentBullet?.isEmpty ?? false;
    final bool isPlayer1Turn = state.player1.isPlayerTurn(state.currentPlayer);
    final bool isPlayer1Shooted = shootedPlayer is Player1;

    Player updatedPlayer1 = state.player1;
    Player updatedPlayer2 = state.player2;
    Player? nextPlayer = state.currentPlayer;

    if (isCurrentBulletEmpty) {
      if (!isShootingHimself) {
        nextPlayer = isPlayer1Turn ? state.player2 : state.player1;
      }
    } else {
      if (isPlayer1Shooted) {
        updatedPlayer1 = state.player1.loseHeart();
        nextPlayer = isPlayer1Turn ? state.player2 : updatedPlayer1;
      } else {
        updatedPlayer2 = state.player2.loseHeart();
        nextPlayer = isPlayer1Turn ? updatedPlayer2 : state.player1;
      }
    }

    state = state.copyWith(
      player1: updatedPlayer1,
      player2: updatedPlayer2,
      currentPlayer: nextPlayer,
    );

    if (_validateEndGame()) return;

    if (state.bullets.isNotEmpty) {
      _loadBullet();
    } else {
      _loadNewBullets();
    }
  }

  bool _validateEndGame() {
    if (state.player1.remainingHearts <= 0 ||
        state.player2.remainingHearts <= 0) {
      state = state.copyWith(isEndGame: true);

      return true;
    }

    return false;
  }
}

class GameState {
  GameState({
    this.bullets = const [],
    required this.player1,
    required this.player2,
    this.currentPlayer,
    this.currentBullet,
    this.isLoadingNewRound = false,
    this.isEndGame = false,
  });

  final List<Bullet> bullets;
  final Player player1;
  final Player player2;
  final Player? currentPlayer;
  final Bullet? currentBullet;
  final bool isLoadingNewRound;
  final bool isEndGame;

  GameState copyWith({
    List<Bullet>? bullets,
    Player? player1,
    Player? player2,
    Player? currentPlayer,
    Bullet? currentBullet,
    bool? isLoadingNewRound,
    bool? isEndGame,
  }) {
    return GameState(
      bullets: bullets ?? this.bullets,
      player1: player1 ?? this.player1,
      player2: player2 ?? this.player2,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      currentBullet: currentBullet ?? this.currentBullet,
      isLoadingNewRound: isLoadingNewRound ?? this.isLoadingNewRound,
      isEndGame: isEndGame ?? this.isEndGame,
    );
  }
}
