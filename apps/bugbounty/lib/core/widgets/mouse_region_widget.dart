import 'package:flutter/material.dart';

/// Виджет для отслеживания мыши
class MouseRegionWidget extends StatelessWidget {
  final Widget child;
  final PointerEnterEventListener? onEnter;
  final PointerExitEventListener? onExit;
  final PointerHoverEventListener? onHover;
  final MouseCursor cursor;

  const MouseRegionWidget({
    super.key,
    required this.child,
    this.onEnter,
    this.onExit,
    this.onHover,
    this.cursor = MouseCursor.defer,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: onEnter,
      onExit: onExit,
      onHover: onHover,
      cursor: cursor,
      child: child,
    );
  }
}

