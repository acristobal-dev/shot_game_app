import 'package:flutter/material.dart';

import '../../domain/entities/bullet.dart';

class BulletWidget extends StatelessWidget {
  const BulletWidget({
    super.key,
    required this.bullet,
  });

  final Bullet bullet;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      bullet.isEmpty
          ? 'assets/images/bullet_2.png'
          : 'assets/images/bullet_1.png',
    );
  }
}
