import 'package:flutter/material.dart';

/// Обертка для RefreshIndicator с улучшенной функциональностью
class RefreshIndicatorWrapper extends StatelessWidget {
  final Widget child;
  final Future<void> Function() onRefresh;
  final Color? color;
  final Color? backgroundColor;
  final double displacement;
  final EdgeInsets edgeOffset;

  const RefreshIndicatorWrapper({
    super.key,
    required this.child,
    required this.onRefresh,
    this.color,
    this.backgroundColor,
    this.displacement = 40.0,
    this.edgeOffset = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: color ?? Theme.of(context).colorScheme.primary,
      backgroundColor: backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      displacement: displacement,
      edgeOffset: edgeOffset.top,
      child: child,
    );
  }
}

