import 'package:flutter/material.dart';

/// Виджет группы чипов с выбором
class ChipGroupWidget<T> extends StatefulWidget {
  final List<T> items;
  final String Function(T) labelBuilder;
  final List<T> selectedItems;
  final ValueChanged<List<T>> onSelectionChanged;
  final bool multiSelect;
  final Color? selectedColor;
  final Color? unselectedColor;
  final TextStyle? textStyle;
  final EdgeInsets? padding;

  const ChipGroupWidget({
    super.key,
    required this.items,
    required this.labelBuilder,
    this.selectedItems = const [],
    required this.onSelectionChanged,
    this.multiSelect = true,
    this.selectedColor,
    this.unselectedColor,
    this.textStyle,
    this.padding,
  });

  @override
  State<ChipGroupWidget<T>> createState() => _ChipGroupWidgetState<T>();
}

class _ChipGroupWidgetState<T> extends State<ChipGroupWidget<T>> {
  late List<T> _selectedItems;

  @override
  void initState() {
    super.initState();
    _selectedItems = List<T>.from(widget.selectedItems);
  }

  void _toggleSelection(T item) {
    setState(() {
      if (widget.multiSelect) {
        if (_selectedItems.contains(item)) {
          _selectedItems.remove(item);
        } else {
          _selectedItems.add(item);
        }
      } else {
        _selectedItems = _selectedItems.contains(item) ? [] : [item];
      }
      widget.onSelectionChanged(_selectedItems);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: widget.items.map((item) {
        final isSelected = _selectedItems.contains(item);
        return FilterChip(
          label: Text(
            widget.labelBuilder(item),
            style: widget.textStyle,
          ),
          selected: isSelected,
          onSelected: (_) => _toggleSelection(item),
          selectedColor: widget.selectedColor ?? theme.primaryColor.withOpacity(0.2),
          checkmarkColor: widget.selectedColor ?? theme.primaryColor,
          labelStyle: TextStyle(
            color: isSelected
                ? (widget.selectedColor ?? theme.primaryColor)
                : (widget.unselectedColor ?? theme.textTheme.bodyMedium?.color),
          ),
        );
      }).toList(),
    );
  }
}

