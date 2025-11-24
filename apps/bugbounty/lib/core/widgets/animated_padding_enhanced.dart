import 'package:flutter/material.dart';

/// Улучшенный AnimatedPadding
class AnimatedPaddingEnhanced extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Duration duration;
  final Curve curve;
  final Curve? reverseCurve;

  const AnimatedPaddingEnhanced({
    super.key,
    required this.child,
    required this.padding,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.linear,
    this.reverseCurve,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedPadding(
      padding: padding,
      duration: duration,
      curve: curve,
      reverseCurve: reverseCurve,
      child: child,
    );
  }
}

