import 'package:flutter/material.dart';

/// Виджет фокуса
class FocusWidget extends StatelessWidget {
  final Widget child;
  final FocusNode? focusNode;
  final bool autofocus;
  final bool canRequestFocus;
  final bool skipTraversal;
  final VoidCallback? onFocusChange;

  const FocusWidget({
    super.key,
    required this.child,
    this.focusNode,
    this.autofocus = false,
    this.canRequestFocus = true,
    this.skipTraversal = false,
    this.onFocusChange,
  });

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: focusNode,
      autofocus: autofocus,
      canRequestFocus: canRequestFocus,
      skipTraversal: skipTraversal,
      onFocusChange: (hasFocus) {
        if (hasFocus) {
          onFocusChange?.call();
        }
      },
      child: child,
    );
  }
}

