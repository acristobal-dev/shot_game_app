import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rive/rive.dart';
import 'package:shot_game_app/services/animation/models/config_animation.dart';
import 'package:shot_game_app/services/animation/providers/animation_provider.dart';

class PlayerAnimationWidget extends ConsumerWidget {
  const PlayerAnimationWidget({
    super.key,
    required this.config,
  });

  final ConfigAnimation config;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AnimationState animationState = ref.watch(animationProvider(config));

    if (animationState.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (animationState.error != null) {
      return Center(child: Text('Error: ${animationState.error}'));
    }

    final Artboard? artboard = animationState.artboard;

    return artboard != null
        ? Rive(
            artboard: artboard,
            speedMultiplier: 0.5,
          )
        : const Center(
            child: Text('Artboard not available'),
          );
  }
}
