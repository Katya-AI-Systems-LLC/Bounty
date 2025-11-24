import 'package:flutter/material.dart';

/// Кастомный переключатель
class CustomSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;
  final Color? inactiveColor;
  final String? label;
  final String? activeLabel;
  final String? inactiveLabel;

  const CustomSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.activeColor,
    this.inactiveColor,
    this.label,
    this.activeLabel,
    this.inactiveLabel,
  });

  @override
  Widget build(BuildContext context) {
    final switchWidget = Switch(
      value: value,
      onChanged: onChanged,
      activeColor: activeColor,
    );

    if (label != null || activeLabel != null || inactiveLabel != null) {
      return Row(
        children: [
          if (label != null) ...[
            Expanded(child: Text(label!)),
            const SizedBox(width: 8),
          ],
          switchWidget,
          if (activeLabel != null || inactiveLabel != null) ...[
            const SizedBox(width: 8),
            Text(
              value ? (activeLabel ?? 'On') : (inactiveLabel ?? 'Off'),
              style: TextStyle(
                color: value
                    ? (activeColor ?? Theme.of(context).colorScheme.primary)
                    : Colors.grey,
              ),
            ),
          ],
        ],
      );
    }

    return switchWidget;
  }
}

