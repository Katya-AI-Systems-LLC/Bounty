import 'package:flutter/material.dart';

/// Разделитель с текстом
class DividerWithText extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;
  final Color? color;
  final double thickness;

  const DividerWithText({
    super.key,
    required this.text,
    this.textStyle,
    this.color,
    this.thickness = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: color ?? Colors.grey[300],
            thickness: thickness,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            text,
            style: textStyle ?? TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: color ?? Colors.grey[300],
            thickness: thickness,
          ),
        ),
      ],
    );
  }
}

