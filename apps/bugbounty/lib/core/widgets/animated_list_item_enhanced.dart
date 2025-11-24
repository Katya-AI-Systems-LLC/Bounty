import 'package:flutter/material.dart';

/// Улучшенный элемент AnimatedList
class AnimatedListItemEnhanced extends StatelessWidget {
  final Widget child;
  final Animation<double> animation;

  const AnimatedListItemEnhanced({
    super.key,
    required this.child,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return SizeTransition(
      sizeFactor: animation,
      child: FadeTransition(
        opacity: animation,
        child: child,
      ),
    );
  }
}
