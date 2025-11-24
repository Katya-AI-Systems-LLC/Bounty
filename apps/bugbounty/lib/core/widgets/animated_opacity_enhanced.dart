import 'package:flutter/material.dart';

/// Улучшенный AnimatedOpacity
class AnimatedOpacityEnhanced extends StatelessWidget {
  final Widget child;
  final double opacity;
  final Duration duration;
  final Curve curve;
  final Curve? reverseCurve;
  final bool alwaysIncludeSemantics;

  const AnimatedOpacityEnhanced({
    super.key,
    required this.child,
    required this.opacity,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.linear,
    this.reverseCurve,
    this.alwaysIncludeSemantics = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: opacity,
      duration: duration,
      curve: curve,
      reverseCurve: reverseCurve,
      alwaysIncludeSemantics: alwaysIncludeSemantics,
      child: child,
    );
  }
}

