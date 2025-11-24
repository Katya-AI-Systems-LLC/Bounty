import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../models/backup_file.dart';

class BackupFileCard extends StatelessWidget {
  final BackupFile backup;
  final VoidCallback onRestore;
  final VoidCallback? onShare;
  final VoidCallback? onDelete;

  const BackupFileCard({
    super.key,
    required this.backup,
    required this.onRestore,
    this.onShare,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: theme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.backup,
            color: Colors.blue,
            size: 24,
          ),
        ),
        title: Text(
          backup.name,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              backup.formattedSize,
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 12,
                  color: Colors.grey[500],
                ),
                const SizedBox(width: 4),
                Text(
                  timeago.format(backup.modified),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.grey[500],
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'restore',
              child: Row(
                children: [
                  Icon(Icons.restore, size: 18),
                  SizedBox(width: 8),
                  Text('Restore'),
                ],
              ),
            ),
            if (onShare != null)
              const PopupMenuItem(
                value: 'share',
                child: Row(
                  children: [
                    Icon(Icons.share, size: 18),
                    SizedBox(width: 8),
                    Text('Share'),
                  ],
                ),
              ),
            if (onDelete != null)
              const PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete, size: 18, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Delete', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
          ],
          onSelected: (value) {
            switch (value) {
              case 'restore':
                onRestore();
                break;
              case 'share':
                onShare?.call();
                break;
              case 'delete':
                onDelete?.call();
                break;
            }
          },
        ),
      ),
    );
  }
}

