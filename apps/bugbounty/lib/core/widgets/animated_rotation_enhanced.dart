import 'package:flutter/material.dart';

/// Улучшенный AnimatedRotation
class AnimatedRotationEnhanced extends StatelessWidget {
  final Widget child;
  final double turns;
  final Duration duration;
  final Curve curve;
  final Curve? reverseCurve;
  final Alignment alignment;

  const AnimatedRotationEnhanced({
    super.key,
    required this.child,
    required this.turns,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.linear,
    this.reverseCurve,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedRotation(
      turns: turns,
      duration: duration,
      curve: curve,
      reverseCurve: reverseCurve,
      alignment: alignment,
      child: child,
    );
  }
}

