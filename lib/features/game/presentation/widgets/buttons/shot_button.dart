import 'package:flutter/material.dart';

class ShotButton extends StatelessWidget {
  const ShotButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      color: Colors.redAccent.withValues(alpha: 0.8),
      height: 200,
      shape: CircleBorder(),
      onPressed: onPressed,
      child: Text(
        'DISPARAR',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
