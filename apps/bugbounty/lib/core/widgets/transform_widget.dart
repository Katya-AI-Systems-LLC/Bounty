import 'package:flutter/material.dart';

/// Виджет с трансформациями
class TransformWidget extends StatelessWidget {
  final Widget child;
  final Matrix4? transform;
  final AlignmentGeometry? alignment;
  final bool transformHitTests;

  const TransformWidget({
    super.key,
    required this.child,
    this.transform,
    this.alignment,
    this.transformHitTests = true,
  });

  @override
  Widget build(BuildContext context) {
    return Transform(
      transform: transform ?? Matrix4.identity(),
      alignment: alignment,
      transformHitTests: transformHitTests,
      child: child,
    );
  }
}

