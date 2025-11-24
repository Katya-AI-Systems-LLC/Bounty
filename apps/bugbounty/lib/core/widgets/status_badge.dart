import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  final bool showIcon;

  const StatusBadge({
    super.key,
    required this.status,
    this.showIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getStatusColor(status);
    final icon = _getIcon(status);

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
            status,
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

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'new':
        return Colors.blue;
      case 'triaged':
        return Colors.orange;
      case 'resolved':
        return Colors.green;
      case 'duplicate':
        return Colors.grey;
      case 'informative':
        return Colors.purple;
      case 'not applicable':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData? _getIcon(String status) {
    switch (status.toLowerCase()) {
      case 'new':
        return Icons.new_releases;
      case 'triaged':
        return Icons.assignment;
      case 'resolved':
        return Icons.check_circle;
      case 'duplicate':
        return Icons.copy;
      case 'informative':
        return Icons.info;
      case 'not applicable':
        return Icons.cancel;
      default:
        return null;
    }
  }
}

