import 'package:flutter/material.dart';

import '../../../domain/domain.dart';
import '../widgets.dart';

class BulletsContainer extends StatelessWidget {
  const BulletsContainer({
    super.key,
    required this.bullets,
  });

  final List<Bullet> bullets;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        spacing: 4,
        children: bullets.map(
          (bullet) {
            return BulletWidget(bullet: bullet);
          },
        ).toList(),
      ),
    );
  }
}
