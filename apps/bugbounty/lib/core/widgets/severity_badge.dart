import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SeverityBadge extends StatelessWidget {
  final String severity;
  final bool showIcon;

  const SeverityBadge({
    super.key,
    required this.severity,
    this.showIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.getSeverityColor(severity);
    final icon = _getIcon(severity);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showIcon && icon != null) ...[
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            severity,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  IconData? _getIcon(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
        return Icons.warning;
      case 'high':
        return Icons.error;
      case 'medium':
        return Icons.info;
      case 'low':
        return Icons.check_circle;
      default:
        return null;
    }
  }
}

