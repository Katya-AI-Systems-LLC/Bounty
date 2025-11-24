import 'package:flutter/material.dart';

/// Виджет переключателя в виде ListTile
class SwitchTileWidget extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Widget? leading;
  final Widget? trailing;
  final bool enabled;
  final Color? activeColor;
  final Color? inactiveColor;

  const SwitchTileWidget({
    super.key,
    required this.title,
    this.subtitle,
    required this.value,
    this.onChanged,
    this.leading,
    this.trailing,
    this.enabled = true,
    this.activeColor,
    this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      leading: leading,
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle!) : null,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing != null) trailing!,
          Switch(
            value: value,
            onChanged: enabled ? onChanged : null,
            activeColor: activeColor ?? theme.primaryColor,
            inactiveThumbColor: inactiveColor,
          ),
        ],
      ),
      onTap: enabled && onChanged != null
          ? () => onChanged!(!value)
          : null,
    );
  }
}

