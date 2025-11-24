import 'package:flutter/material.dart';

/// Виджет с tooltip
class TooltipWidget extends StatelessWidget {
  final Widget child;
  final String message;
  final Duration waitDuration;
  final Duration showDuration;
  final TooltipTriggerMode triggerMode;
  final bool preferBelow;

  const TooltipWidget({
    super.key,
    required this.child,
    required this.message,
    this.waitDuration = const Duration(milliseconds: 500),
    this.showDuration = const Duration(seconds: 2),
    this.triggerMode = TooltipTriggerMode.tap,
    this.preferBelow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: message,
      waitDuration: waitDuration,
      showDuration: showDuration,
      triggerMode: triggerMode,
      preferBelow: preferBelow,
      child: child,
    );
  }
}

