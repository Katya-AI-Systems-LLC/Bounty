import 'package:flutter/material.dart';

/// Виджет с границей перерисовки
class RepaintBoundaryWidget extends StatelessWidget {
  final Widget child;
  final bool isRepaintBoundary;

  const RepaintBoundaryWidget({
    super.key,
    required this.child,
    this.isRepaintBoundary = true,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: child,
    );
  }
}

