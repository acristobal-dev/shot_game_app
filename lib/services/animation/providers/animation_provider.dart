import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rive/rive.dart';
import 'package:shot_game_app/services/animation/models/config_animation.dart';
import 'package:shot_game_app/services/animation/providers/rive_file_provider.dart';

final animationProvider =
    StateNotifierProvider.family<
      AnimationStateNotifier,
      AnimationState,
      ConfigAnimation
    >(
      (Ref ref, ConfigAnimation config) {
        return AnimationStateNotifier(ref: ref, config: config);
      },
    );

class AnimationStateNotifier extends StateNotifier<AnimationState> {
  AnimationStateNotifier({
    required this.ref,
    required this.config,
  }) : super(AnimationState()) {
    _initializeAnimation();
  }

  final Ref ref;
  final ConfigAnimation config;
  StateMachineController? _controller;
  SMIBool? _shootInput;

  Future<void> _initializeAnimation() async {
    state = state.copyWith(isLoading: true);

    try {
      final RiveFile riveFile = await ref.read(
        riveFileProvider(config.assetPath).future,
      );

      final Artboard? artboard = riveFile.artboardByName(config.artboardName);
      if (artboard != null) {
        state = state.copyWith(artboard: artboard.instance(), isLoading: false);
        _controller = StateMachineController.fromArtboard(
          state.artboard!,
          config.stateMachine,
        );
        if (_controller != null) {
          state.artboard!.addController(_controller!);
          _shootInput = _controller!.findInput<bool>('Shoot') as SMIBool?;
          _shootInput?.value = false;
        }
      } else {
        throw Exception('Artboard not found: ${config.artboardName}');
      }
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> startShootAnimation() async {
    _shootInput?.value = true;
    await Future.delayed(const Duration(seconds: 2));
    _shootInput?.value = false;
  }
}

class AnimationState {
  AnimationState({
    this.isLoading = false,
    this.error,
    this.artboard,
  });

  final bool isLoading;
  final String? error;
  final Artboard? artboard;

  AnimationState copyWith({
    bool? isLoading,
    String? error,
    Artboard? artboard,
  }) {
    return AnimationState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      artboard: artboard ?? this.artboard,
    );
  }
}
