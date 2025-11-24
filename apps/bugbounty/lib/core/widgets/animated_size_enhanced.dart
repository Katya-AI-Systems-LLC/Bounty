import 'package:flutter/material.dart';

/// Улучшенный AnimatedSize
class AnimatedSizeEnhanced extends StatelessWidget {
  final Widget child;
  final Duration duration;
  final Duration reverseDuration;
  final Curve curve;
  final Clip clipBehavior;
  final AlignmentGeometry alignment;

  const AnimatedSizeEnhanced({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 300),
    this.reverseDuration = const Duration(milliseconds: 300),
    this.curve = Curves.linear,
    this.clipBehavior = Clip.hardEdge,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: duration,
      reverseDuration: reverseDuration,
      curve: curve,
      clipBehavior: clipBehavior,
      alignment: alignment,
      child: child,
    );
  }
}

