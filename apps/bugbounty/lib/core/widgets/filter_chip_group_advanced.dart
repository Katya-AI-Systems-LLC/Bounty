import 'package:flutter/material.dart';

class FilterChipGroupAdvanced<T> extends StatelessWidget {
  final List<FilterChipOption<T>> options;
  final List<T> selectedValues;
  final Function(List<T>) onSelectionChanged;
  final bool multiSelect;
  final bool showClearButton;
  final String? label;

  const FilterChipGroupAdvanced({
    super.key,
    required this.options,
    required this.selectedValues,
    required this.onSelectionChanged,
    this.multiSelect = true,
    this.showClearButton = true,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label!,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (showClearButton && selectedValues.isNotEmpty)
                TextButton(
                  onPressed: () => onSelectionChanged([]),
                  child: const Text('Clear'),
                ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((option) {
            final isSelected = selectedValues.contains(option.value);
            return FilterChip(
              label: Text(option.label),
              selected: isSelected,
              onSelected: (selected) {
                if (multiSelect) {
                  final newSelection = List<T>.from(selectedValues);
                  if (selected) {
                    newSelection.add(option.value);
                  } else {
                    newSelection.remove(option.value);
                  }
                  onSelectionChanged(newSelection);
                } else {
                  onSelectionChanged(selected ? [option.value] : []);
                }
              },
              avatar: option.icon != null
                  ? Icon(
                      option.icon,
                      size: 18,
                      color: isSelected ? Colors.white : null,
                    )
                  : null,
            );
          }).toList(),
        ),
      ],
    );
  }
}

class FilterChipOption<T> {
  final T value;
  final String label;
  final IconData? icon;
  final Color? color;

  FilterChipOption({
    required this.value,
    required this.label,
    this.icon,
    this.color,
  });
}

