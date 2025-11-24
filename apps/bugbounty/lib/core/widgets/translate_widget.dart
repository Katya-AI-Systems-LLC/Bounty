import 'package:flutter/material.dart';

/// Виджет с перемещением
class TranslateWidget extends StatelessWidget {
  final Widget child;
  final Offset offset;
  final bool transformHitTests;

  const TranslateWidget({
    super.key,
    required this.child,
    required this.offset,
    this.transformHitTests = true,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: offset,
      transformHitTests: transformHitTests,
      child: child,
    );
  }
}

