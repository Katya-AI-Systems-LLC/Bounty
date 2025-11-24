import 'package:flutter/material.dart';

/// Виджет списка с возможностью перетаскивания элементов
class DraggableListWidget<T> extends StatefulWidget {
  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final ValueChanged<List<T>>? onReorder;
  final EdgeInsets? padding;
  final double? spacing;
  final bool enabled;

  const DraggableListWidget({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.onReorder,
    this.padding,
    this.spacing,
    this.enabled = true,
  });

  @override
  State<DraggableListWidget<T>> createState() => _DraggableListWidgetState<T>();
}

class _DraggableListWidgetState<T> extends State<DraggableListWidget<T>> {
  late List<T> _items;

  @override
  void initState() {
    super.initState();
    _items = List<T>.from(widget.items);
  }

  @override
  void didUpdateWidget(DraggableListWidget<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.items != widget.items) {
      _items = List<T>.from(widget.items);
    }
  }

  void _onReorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }

    setState(() {
      final item = _items.removeAt(oldIndex);
      _items.insert(newIndex, item);
    });

    widget.onReorder?.call(_items);
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) {
      return ListView.builder(
        padding: widget.padding ?? const EdgeInsets.all(16),
        itemCount: _items.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(bottom: widget.spacing ?? 12),
            child: widget.itemBuilder(context, _items[index], index),
          );
        },
      );
    }

    return ReorderableListView.builder(
      padding: widget.padding ?? const EdgeInsets.all(16),
      itemCount: _items.length,
      onReorder: _onReorder,
      itemBuilder: (context, index) {
        return Container(
          key: ValueKey(_items[index]),
          margin: EdgeInsets.only(bottom: widget.spacing ?? 12),
          child: widget.itemBuilder(context, _items[index], index),
        );
      },
    );
  }
}
