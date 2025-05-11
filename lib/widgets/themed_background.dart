import 'package:flutter/material.dart';

class ThemedBackground extends StatelessWidget {
  final Widget child;
  final String imageAsset;
  final double dimmed;
  final double darkened;

  const ThemedBackground({
    super.key,
    required this.child,
    this.imageAsset = 'assets/lausanne_bw.png',
    this.dimmed = 0.0,
    this.darkened = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(imageAsset),
              fit: BoxFit.cover,
            ),
          ),
        ),
        if (dimmed != 0.0) Container(color: Colors.white.withOpacity(dimmed))
        else if (darkened != 0.0) Container(color: Colors.black.withOpacity(darkened)),
        child,
      ],
    );
  }
}