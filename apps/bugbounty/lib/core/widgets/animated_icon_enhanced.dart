import 'package:flutter/material.dart';

/// Улучшенный AnimatedIcon
class AnimatedIconEnhanced extends StatelessWidget {
  final AnimatedIconData icon;
  final double progress;
  final double? size;
  final Color? color;
  final Duration duration;
  final Curve curve;
  final Curve? reverseCurve;

  const AnimatedIconEnhanced({
    super.key,
    required this.icon,
    required this.progress,
    this.size,
    this.color,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.linear,
    this.reverseCurve,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedIcon(
      icon: icon,
      progress: AlwaysStoppedAnimation(progress),
      size: size,
      color: color,
      duration: duration,
      curve: curve,
      reverseCurve: reverseCurve,
    );
  }
}

