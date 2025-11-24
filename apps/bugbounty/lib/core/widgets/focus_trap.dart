import 'package:flutter/material.dart';

/// Ловушка фокуса для модальных окон
class FocusTrap extends StatelessWidget {
  final Widget child;
  final FocusNode? focusNode;

  const FocusTrap({
    super.key,
    required this.child,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return FocusScope(
      node: focusNode ?? FocusNode(),
      child: child,
    );
  }
}

