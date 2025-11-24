import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../models/integration.dart';
import '../providers/integrations_provider.dart';

class IntegrationCard extends ConsumerWidget {
  final Integration integration;

  const IntegrationCard({
    super.key,
    required this.integration,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: integration.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            integration.icon,
            color: integration.color,
            size: 24,
          ),
        ),
        title: Text(
          integration.name,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _getTypeLabel(integration.type),
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: integration.isConnected
                        ? Colors.green.withOpacity(0.1)
                        : Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    integration.isConnected ? 'Connected' : 'Disconnected',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: integration.isConnected ? Colors.green : Colors.grey,
                    ),
                  ),
                ),
                if (integration.isConnected) ...[
                  const SizedBox(width: 8),
                  Icon(
                    Icons.access_time,
                    size: 12,
                    color: Colors.grey[500],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Connected ${timeago.format(integration.connectedAt)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.grey[500],
                      fontSize: 10,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'test',
              child: const Row(
                children: [
                  Icon(Icons.check_circle, size: 18),
                  SizedBox(width: 8),
                  Text('Test Connection'),
                ],
              ),
            ),
            if (integration.isConnected)
              PopupMenuItem(
                value: 'disconnect',
                child: const Row(
                  children: [
                    Icon(Icons.link_off, size: 18, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Disconnect', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
          ],
          onSelected: (value) {
            if (value == 'disconnect') {
              _showDisconnectDialog(context, ref);
            }
          },
        ),
      ),
    );
  }

  String _getTypeLabel(IntegrationType type) {
    switch (type) {
      case IntegrationType.bugBountyPlatform:
        return 'Bug Bounty Platform';
      case IntegrationType.osintTool:
        return 'OSINT Tool';
      case IntegrationType.other:
        return 'Other';
    }
  }

  void _showDisconnectDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Disconnect ${integration.name}?'),
        content: Text('Are you sure you want to disconnect this integration?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              ref.read(integrationsProvider.notifier).disconnectIntegration(integration.id);
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Disconnect'),
          ),
        ],
      ),
    );
  }
}

