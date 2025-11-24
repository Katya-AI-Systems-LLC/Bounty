import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Виджет для горячих клавиш
class ShortcutsWidget extends StatelessWidget {
  final Widget child;
  final Map<LogicalKeySet, Intent> shortcuts;

  const ShortcutsWidget({
    super.key,
    required this.child,
    required this.shortcuts,
  });

  @override
  Widget build(BuildContext context) {
    return Shortcuts(
      shortcuts: shortcuts,
      child: child,
    );
  }
}

