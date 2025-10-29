import 'package:flutter/material.dart';

class StatusHeartWidget extends StatelessWidget {
  const StatusHeartWidget({super.key, required this.currentHearts});

  final int currentHearts;

  @override
  Widget build(BuildContext context) {
    final int maxHearts = 5;

    return Row(
      children: List.generate(
        maxHearts,
        (int index) {
          final bool isFilled = index < currentHearts;

          return Image.asset(
            isFilled
                ? 'assets/images/heart_2.png'
                : 'assets/images/heart_1.png',
            width: 32,
            height: 32,
          );
        },
      ),
    );
  }
}
