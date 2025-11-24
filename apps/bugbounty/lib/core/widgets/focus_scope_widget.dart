import 'package:flutter/material.dart';

/// Виджет области фокуса
class FocusScopeWidget extends StatelessWidget {
  final Widget child;
  final FocusNode? node;
  final bool autofocus;
  final bool canRequestFocus;
  final bool skipTraversal;

  const FocusScopeWidget({
    super.key,
    required this.child,
    this.node,
    this.autofocus = false,
    this.canRequestFocus = true,
    this.skipTraversal = false,
  });

  @override
  Widget build(BuildContext context) {
    return FocusScope(
      node: node,
      autofocus: autofocus,
      canRequestFocus: canRequestFocus,
      skipTraversal: skipTraversal,
      child: child,
    );
  }
}

