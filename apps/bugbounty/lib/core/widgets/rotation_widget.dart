import 'package:flutter/material.dart';

/// Виджет с вращением
class RotationWidget extends StatelessWidget {
  final Widget child;
  final double angle;
  final Alignment alignment;

  const RotationWidget({
    super.key,
    required this.child,
    required this.angle,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angle,
      alignment: alignment,
      child: child,
    );
  }
}

