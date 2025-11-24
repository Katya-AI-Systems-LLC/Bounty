import 'package:flutter/material.dart';

/// Кастомный чекбокс
class CustomCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?>? onChanged;
  final Color? activeColor;
  final Color? checkColor;
  final String? label;
  final bool tristate;

  const CustomCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.activeColor,
    this.checkColor,
    this.label,
    this.tristate = false,
  });

  @override
  Widget build(BuildContext context) {
    final checkbox = Checkbox(
      value: value,
      onChanged: onChanged,
      activeColor: activeColor,
      checkColor: checkColor,
      tristate: tristate,
    );

    if (label != null) {
      return InkWell(
        onTap: () => onChanged?.call(!value),
        child: Row(
          children: [
            checkbox,
            const SizedBox(width: 8),
            Expanded(child: Text(label!)),
          ],
        ),
      );
    }

    return checkbox;
  }
}

