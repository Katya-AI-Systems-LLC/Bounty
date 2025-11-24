import 'package:flutter/material.dart';

/// Виджет для Hero анимации
class HeroWidget extends StatelessWidget {
  final String tag;
  final Widget child;
  final bool enabled;

  const HeroWidget({
    super.key,
    required this.tag,
    required this.child,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;
    return Hero(
      tag: tag,
      child: child,
    );
  }
}

