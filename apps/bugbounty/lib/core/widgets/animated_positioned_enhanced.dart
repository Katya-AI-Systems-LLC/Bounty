import 'package:flutter/material.dart';

/// Улучшенный AnimatedPositioned
class AnimatedPositionedEnhanced extends StatelessWidget {
  final Widget child;
  final double? left;
  final double? top;
  final double? right;
  final double? bottom;
  final double? width;
  final double? height;
  final Duration duration;
  final Curve curve;
  final Curve? reverseCurve;

  const AnimatedPositionedEnhanced({
    super.key,
    required this.child,
    this.left,
    this.top,
    this.right,
    this.bottom,
    this.width,
    this.height,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.linear,
    this.reverseCurve,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      left: left,
      top: top,
      right: right,
      bottom: bottom,
      width: width,
      height: height,
      duration: duration,
      curve: curve,
      reverseCurve: reverseCurve,
      child: child,
    );
  }
}

