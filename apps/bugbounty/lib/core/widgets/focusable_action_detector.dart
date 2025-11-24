import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Детектор действий с фокусом
class FocusableActionDetector extends StatelessWidget {
  final Widget child;
  final Map<LogicalKeySet, Intent>? shortcuts;
  final Map<Type, Action<Intent>>? actions;
  final FocusNode? focusNode;
  final bool autofocus;

  const FocusableActionDetector({
    super.key,
    required this.child,
    this.shortcuts,
    this.actions,
    this.focusNode,
    this.autofocus = false,
  });

  @override
  Widget build(BuildContext context) {
    return FocusableActionDetector(
      shortcuts: shortcuts,
      actions: actions,
      focusNode: focusNode,
      autofocus: autofocus,
      child: child,
    );
  }
}

