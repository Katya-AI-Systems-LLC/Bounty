import 'package:flutter/material.dart';

/// Улучшенный AnimatedScale
class AnimatedScaleEnhanced extends StatelessWidget {
  final Widget child;
  final double scale;
  final Duration duration;
  final Curve curve;
  final Curve? reverseCurve;
  final Alignment alignment;
  final FilterQuality? filterQuality;

  const AnimatedScaleEnhanced({
    super.key,
    required this.child,
    required this.scale,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.linear,
    this.reverseCurve,
    this.alignment = Alignment.center,
    this.filterQuality,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: scale,
      duration: duration,
      curve: curve,
      reverseCurve: reverseCurve,
      alignment: alignment,
      filterQuality: filterQuality,
      child: child,
    );
  }
}

