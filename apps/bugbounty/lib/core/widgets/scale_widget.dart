import 'package:flutter/material.dart';

/// Виджет с масштабированием
class ScaleWidget extends StatelessWidget {
  final Widget child;
  final double scale;
  final Alignment alignment;

  const ScaleWidget({
    super.key,
    required this.child,
    required this.scale,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      alignment: alignment,
      child: child,
    );
  }
}

