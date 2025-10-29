import 'package:flutter/material.dart';

class BackgroundGame extends StatelessWidget {
  const BackgroundGame({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Image.asset(
        'assets/images/beach_image.jpg',
        fit: BoxFit.cover,
      ),
    );
  }
}
