import 'package:flutter/material.dart';

/// Виджет индикатора прогресса с текстом
class ProgressIndicatorWidget extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final String? label;
  final Color? backgroundColor;
  final Color? progressColor;
  final double? height;
  final BorderRadius? borderRadius;
  final TextStyle? textStyle;
  final bool showPercentage;

  const ProgressIndicatorWidget({
    super.key,
    required this.progress,
    this.label,
    this.backgroundColor,
    this.progressColor,
    this.height,
    this.borderRadius,
    this.textStyle,
    this.showPercentage = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final safeProgress = progress.clamp(0.0, 1.0);
    final percentage = (safeProgress * 100).toInt();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null || showPercentage) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (label != null)
                Text(
                  label!,
                  style: textStyle ?? theme.textTheme.bodyMedium,
                ),
              if (showPercentage)
                Text(
                  '$percentage%',
                  style: textStyle ?? theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        Container(
          height: height ?? 8,
          decoration: BoxDecoration(
            color: backgroundColor ?? Colors.grey[300],
            borderRadius: borderRadius ?? BorderRadius.circular(4),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: safeProgress,
            child: Container(
              decoration: BoxDecoration(
                color: progressColor ?? theme.primaryColor,
                borderRadius: borderRadius ?? BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
