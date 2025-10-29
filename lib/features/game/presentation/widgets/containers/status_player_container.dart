import 'package:flutter/material.dart';

import '../../../domain/domain.dart';
import '../widgets.dart';

class StatusPlayerContainer extends StatelessWidget {
  const StatusPlayerContainer({
    super.key,
    required this.player,
  });

  final Player player;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            player.name,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          StatusHeartWidget(
            currentHearts: player.remainingHearts,
          ),
        ],
      ),
    );
  }
}
