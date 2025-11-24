import 'package:flutter/material.dart';

/// Виджет для блокировки семантики
class BlockSemanticsWidget extends StatelessWidget {
  final Widget child;
  final bool blocking;

  const BlockSemanticsWidget({
    super.key,
    required this.child,
    this.blocking = true,
  });

  @override
  Widget build(BuildContext context) {
    return BlockSemantics(
      blocking: blocking,
      child: child,
    );
  }
}

