import 'package:flutter/material.dart';

/// Виджет с прозрачностью
class OpacityWidget extends StatelessWidget {
  final Widget child;
  final double opacity;
  final bool alwaysIncludeSemantics;

  const OpacityWidget({
    super.key,
    required this.child,
    required this.opacity,
    this.alwaysIncludeSemantics = false,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      alwaysIncludeSemantics: alwaysIncludeSemantics,
      child: child,
    );
  }
}

