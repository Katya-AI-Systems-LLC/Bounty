import 'package:flutter/material.dart';

/// Виджет карточки результата OSINT
class OSINTResultCard extends StatelessWidget {
  final String title;
  final String type;
  final Map<String, dynamic>? data;
  final VoidCallback? onTap;
  final Widget? trailing;

  const OSINTResultCard({
    super.key,
    required this.title,
    required this.type,
    this.data,
    this.onTap,
    this.trailing,
  });

  IconData _getTypeIcon() {
    switch (type.toLowerCase()) {
      case 'subdomain':
        return Icons.domain;
      case 'dns':
        return Icons.dns;
      case 'port':
        return Icons.network_check;
      case 'breach':
        return Icons.security;
      case 'ssl':
        return Icons.lock;
      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
          child: Icon(
            _getTypeIcon(),
            color: Theme.of(context).primaryColor,
          ),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        subtitle: Text(
          type.toUpperCase(),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).primaryColor,
              ),
        ),
        trailing: trailing ?? const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

