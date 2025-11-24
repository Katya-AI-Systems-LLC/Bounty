import 'package:flutter/material.dart';

/// Виджет, поглощающий указатели
class AbsorbPointerWidget extends StatelessWidget {
  final Widget child;
  final bool absorbing;

  const AbsorbPointerWidget({
    super.key,
    required this.child,
    this.absorbing = true,
  });

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      absorbing: absorbing,
      child: child,
    );
  }
}

