import 'package:flutter/material.dart';

/// Виджет для объединения семантики
class MergeSemanticsWidget extends StatelessWidget {
  final Widget child;

  const MergeSemanticsWidget({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: child,
    );
  }
}

