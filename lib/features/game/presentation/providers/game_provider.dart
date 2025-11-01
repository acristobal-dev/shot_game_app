import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shot_game_app/features/game/domain/entities/game_log.dart';
import 'package:shot_game_app/features/game/domain/enums/game_actions.dart';
import 'package:shot_game_app/features/game/domain/use_cases/player_decision_use_case.dart';
import 'package:shot_game_app/features/game/insfrastructure/datasources/game_datasource_impl.dart';
import 'package:shot_game_app/features/game/insfrastructure/datasources/ia_decision_datasource_impl.dart';
import 'package:shot_game_app/features/game/insfrastructure/repositories/bot_decision_repository_impl.dart';
import 'package:shot_game_app/features/game/insfrastructure/repositories/game_repository_impl.dart';
import 'package:shot_game_app/features/game/presentation/utils/utils.dart';
import 'package:shot_game_app/services/animation/providers/animation_provider.dart';

import '../../domain/domain.dart';

final gameProvider = StateNotifierProvider(
  (Ref ref) {
    final GameUseCase gameUseCase = GameUseCase(
      repository: GameRepositoryImpl(dataSource: GameDatasourceImpl()),
    );

    final PlayerDecisionUseCase playerDecisionUseCase = PlayerDecisionUseCase(
      repository: BotDecisionRepositoryImpl(
        datasource:
            IaDecisionDatasourceImpl(), // BotDecisionDatasourceImpl vs PC
      ),
    );

    final Future<void> Function() startShootAnimationPlayer1 = ref
        .read(animationProvider(GameUtils.player1AnimationConfig).notifier)
        .startShootAnimation;

    final Future<void> Function() startShootAnimationPlayer2 = ref
        .read(animationProvider(GameUtils.player2AnimationConfig).notifier)
        .startShootAnimation;

    return GameStateNofier(
      gameUseCase: gameUseCase,
      playerDecisionUseCase: playerDecisionUseCase,
      startShootAnimationPlayer1: startShootAnimationPlayer1,
      startShootAnimationPlayer2: startShootAnimationPlayer2,
    );
  },
);

class GameStateNofier extends StateNotifier<GameState> {
  GameStateNofier({
    required this.gameUseCase,
    required this.playerDecisionUseCase,
    required this.startShootAnimationPlayer1,
    required this.startShootAnimationPlayer2,
  }) : super(
         GameState(
           player1: Player1(name: 'Juanito'),
           player2: Player2(name: 'Pepito'),
         ),
       );

  final GameUseCase gameUseCase;
  final PlayerDecisionUseCase playerDecisionUseCase;
  final Future<void> Function() startShootAnimationPlayer1;
  final Future<void> Function() startShootAnimationPlayer2;

  void loadNewRound() async {
    _loadNewBullets();
    final Player currentPlayer = state.player1;
    final String botName = await playerDecisionUseCase.loadNewGame();
    final Player player2 = PlayerBot(name: botName);
    state = state.copyWith(currentPlayer: currentPlayer, player2: player2);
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

  Future<void> _loadNewBullets() async {
    state = state.copyWith(isLoadingNewRound: true);
    final List<Bullet> bullets = gameUseCase.fetchBullets();
    _reportLog(
      GameLog(
        action: GameActions.newRound,
        bullets: List<Bullet>.from(bullets),
      ),
    );
    state = state.copyWith(bullets: bullets);
    await Future.delayed(const Duration(seconds: 2));
    _loadBullet();
    state = state.copyWith(isLoadingNewRound: false);
  }

  void shoot({required Player shootedPlayer}) async {
    state = state.copyWith(isShooting: true);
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
        startShootAnimationPlayer1();
        updatedPlayer1 = state.player1.loseHeart();
        nextPlayer = isPlayer1Turn ? state.player2 : updatedPlayer1;
      } else {
        startShootAnimationPlayer2();
        updatedPlayer2 = state.player2.loseHeart();
        nextPlayer = isPlayer1Turn ? updatedPlayer2 : state.player1;
      }
    }

    _reportLog(
      GameLog(
        action: GameActions.shoot,
        actorName: state.currentPlayer?.name,
        player1: updatedPlayer1,
        player2: updatedPlayer2,
        bulletFired: state.currentBullet,
        shootHimself: isShootingHimself,
      ),
    );

    await Future.delayed(const Duration(seconds: 2));
    state = state.copyWith(
      player1: updatedPlayer1,
      player2: updatedPlayer2,
      currentPlayer: nextPlayer,
      isShooting: false,
    );

    _validateGameStatus();
  }

  void _validateGameStatus() async {
    if (_validateEndGame()) return;

    if (state.bullets.isNotEmpty) {
      _loadBullet();
    } else {
      await _loadNewBullets();
    }

    _validateBotTurn();
  }

  void _validateBotTurn() async {
    final bool isBotTurn = state.currentPlayer is PlayerBot;

    if (isBotTurn) {
      final bool botShootHimself = await playerDecisionUseCase.getShootDecision(
        state.bullets,
        state.logs,
      );

      shoot(shootedPlayer: botShootHimself ? state.player2 : state.player1);
      _resetLogs();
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

  void _reportLog(GameLog log) {
    state = state.copyWith(logs: [...state.logs, log]);
  }

  void _resetLogs() {
    state = state.copyWith(logs: []);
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
    this.isShooting = false,
    this.logs = const [],
  });

  final List<Bullet> bullets;
  final Player player1;
  final Player player2;
  final Player? currentPlayer;
  final Bullet? currentBullet;
  final bool isLoadingNewRound;
  final bool isEndGame;
  final bool isShooting;
  final List<GameLog> logs;

  GameState copyWith({
    List<Bullet>? bullets,
    Player? player1,
    Player? player2,
    Player? currentPlayer,
    Bullet? currentBullet,
    bool? isLoadingNewRound,
    bool? isEndGame,
    bool? isShooting,
    List<GameLog>? logs,
  }) {
    return GameState(
      bullets: bullets ?? this.bullets,
      player1: player1 ?? this.player1,
      player2: player2 ?? this.player2,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      currentBullet: currentBullet ?? this.currentBullet,
      isLoadingNewRound: isLoadingNewRound ?? this.isLoadingNewRound,
      isEndGame: isEndGame ?? this.isEndGame,
      isShooting: isShooting ?? this.isShooting,
      logs: logs ?? this.logs,
    );
  }
}
