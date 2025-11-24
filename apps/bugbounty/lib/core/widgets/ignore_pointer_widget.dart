import 'package:flutter/material.dart';

/// Виджет, игнорирующий указатели
class IgnorePointerWidget extends StatelessWidget {
  final Widget child;
  final bool ignoring;

  const IgnorePointerWidget({
    super.key,
    required this.child,
    this.ignoring = true,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: ignoring,
      child: child,
    );
  }
}

