import 'package:flutter/material.dart';

/// Виджет для множественного выбора с чипами
class MultiSelectChip<T> extends StatefulWidget {
  final List<T> items;
  final List<T> selectedItems;
  final ValueChanged<List<T>> onSelectionChanged;
  final String Function(T) displayText;
  final Color? selectedColor;
  final Color? unselectedColor;

  const MultiSelectChip({
    super.key,
    required this.items,
    required this.selectedItems,
    required this.onSelectionChanged,
    required this.displayText,
    this.selectedColor,
    this.unselectedColor,
  });

  @override
  State<MultiSelectChip<T>> createState() => _MultiSelectChipState<T>();
}

class _MultiSelectChipState<T> extends State<MultiSelectChip<T>> {
  late List<T> _selectedItems;

  @override
  void initState() {
    super.initState();
    _selectedItems = List.from(widget.selectedItems);
  }

  void _toggleSelection(T item) {
    setState(() {
      if (_selectedItems.contains(item)) {
        _selectedItems.remove(item);
      } else {
        _selectedItems.add(item);
      }
      widget.onSelectionChanged(_selectedItems);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: widget.items.map((item) {
        final isSelected = _selectedItems.contains(item);
        return FilterChip(
          label: Text(widget.displayText(item)),
          selected: isSelected,
          onSelected: (_) => _toggleSelection(item),
          selectedColor: widget.selectedColor,
          checkmarkColor: Colors.white,
        );
      }).toList(),
    );
  }
}

