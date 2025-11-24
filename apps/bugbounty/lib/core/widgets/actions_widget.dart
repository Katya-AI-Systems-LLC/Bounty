import 'package:flutter/material.dart';

/// Виджет для действий
class ActionsWidget extends StatelessWidget {
  final Widget child;
  final Map<Type, Action<Intent>> actions;

  const ActionsWidget({
    super.key,
    required this.child,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Actions(
      actions: actions,
      child: child,
    );
  }
}

