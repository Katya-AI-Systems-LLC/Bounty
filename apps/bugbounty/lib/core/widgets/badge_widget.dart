import 'package:flutter/material.dart';

/// Виджет бейджа с текстом или числом
class BadgeWidget extends StatelessWidget {
  final String? text;
  final int? count;
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;
  final EdgeInsets? padding;
  final bool showZero;

  const BadgeWidget({
    super.key,
    this.text,
    this.count,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
    this.padding,
    this.showZero = false,
  }) : assert(text != null || count != null, 'Either text or count must be provided');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final displayText = text ?? (count != null && (count! > 0 || showZero) ? count.toString() : '');

    if (displayText.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor ?? theme.primaryColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        displayText,
        style: TextStyle(
          color: textColor ?? Colors.white,
          fontSize: fontSize ?? 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

/// Виджет бейджа с иконкой
class BadgeIconWidget extends StatelessWidget {
  final Widget icon;
  final String? text;
  final int? count;
  final Color? backgroundColor;
  final Color? textColor;
  final bool showZero;

  const BadgeIconWidget({
    super.key,
    required this.icon,
    this.text,
    this.count,
    this.backgroundColor,
    this.textColor,
    this.showZero = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final displayText = text ?? (count != null && (count! > 0 || showZero) ? count.toString() : '');

    return Stack(
      clipBehavior: Clip.none,
      children: [
        icon,
        if (displayText.isNotEmpty)
          Positioned(
            right: -8,
            top: -8,
            child: BadgeWidget(
              text: displayText,
              backgroundColor: backgroundColor ?? Colors.red,
              textColor: textColor ?? Colors.white,
            ),
          ),
      ],
    );
  }
}
