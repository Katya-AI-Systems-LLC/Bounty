import 'package:flutter/material.dart';

/// Виджет для drag and drop
class DragAndDropWidget extends StatelessWidget {
  final Widget child;
  final Widget Function(BuildContext context, bool isDragging)? dragChildBuilder;
  final VoidCallback? onDragStart;
  final VoidCallback? onDragEnd;
  final VoidCallback? onDrop;

  const DragAndDropWidget({
    super.key,
    required this.child,
    this.dragChildBuilder,
    this.onDragStart,
    this.onDragEnd,
    this.onDrop,
  });

  @override
  Widget build(BuildContext context) {
    return Draggable(
      onDragStarted: onDragStart,
      onDragEnd: (_) => onDragEnd?.call(),
      feedback: dragChildBuilder?.call(context, true) ?? child,
      childWhenDragging: dragChildBuilder?.call(context, false) ??
          Opacity(
            opacity: 0.5,
            child: child,
          ),
      child: DragTarget(
        onAccept: (_) => onDrop?.call(),
        builder: (context, candidateData, rejectedData) {
          return child;
        },
      ),
    );
  }
}

