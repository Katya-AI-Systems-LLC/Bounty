import 'package:flutter/material.dart';

/// Улучшенный AnimatedAlign
class AnimatedAlignEnhanced extends StatelessWidget {
  final Widget child;
  final AlignmentGeometry alignment;
  final double? widthFactor;
  final double? heightFactor;
  final Duration duration;
  final Curve curve;
  final Curve? reverseCurve;

  const AnimatedAlignEnhanced({
    super.key,
    required this.child,
    required this.alignment,
    this.widthFactor,
    this.heightFactor,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.linear,
    this.reverseCurve,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedAlign(
      alignment: alignment,
      widthFactor: widthFactor,
      heightFactor: heightFactor,
      duration: duration,
      curve: curve,
      reverseCurve: reverseCurve,
      child: child,
    );
  }
}

