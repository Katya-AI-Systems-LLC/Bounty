import 'package:flutter/material.dart';

/// Улучшенный AnimatedSwitcher
class AnimatedSwitcherEnhanced extends StatelessWidget {
  final Widget child;
  final Duration duration;
  final Duration reverseDuration;
  final Widget Function(Widget child, Animation<double> animation)? transitionBuilder;
  final AnimatedSwitcherLayoutBuilder? layoutBuilder;
  final Curve switchInCurve;
  final Curve switchOutCurve;

  const AnimatedSwitcherEnhanced({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 300),
    this.reverseDuration = const Duration(milliseconds: 300),
    this.transitionBuilder,
    this.layoutBuilder,
    this.switchInCurve = Curves.linear,
    this.switchOutCurve = Curves.linear,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: duration,
      reverseDuration: reverseDuration,
      transitionBuilder: transitionBuilder ??
          (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
      layoutBuilder: layoutBuilder,
      switchInCurve: switchInCurve,
      switchOutCurve: switchOutCurve,
      child: child,
    );
  }
}

