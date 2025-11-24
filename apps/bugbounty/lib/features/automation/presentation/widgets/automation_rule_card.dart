import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../models/automation_rule.dart';
import '../providers/automation_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AutomationRuleCard extends ConsumerWidget {
  final AutomationRule rule;

  const AutomationRuleCard({
    super.key,
    required this.rule,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            rule.name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: rule.enabled
                                  ? Colors.green.withOpacity(0.1)
                                  : Colors.grey.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              rule.enabled ? 'Active' : 'Inactive',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: rule.enabled ? Colors.green : Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        rule.description,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: rule.enabled,
                  onChanged: (value) {
                    ref
                        .read(automationProvider.notifier)
                        .toggleRule(rule.id, value);
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildInfoChip(
                  context,
                  Icons.bolt,
                  _getTriggerLabel(rule.trigger.type),
                  Colors.blue,
                ),
                const SizedBox(width: 8),
                _buildInfoChip(
                  context,
                  Icons.play_arrow,
                  _getActionLabel(rule.action.type),
                  Colors.purple,
                ),
                if (rule.executionCount > 0) ...[
                  const SizedBox(width: 8),
                  _buildInfoChip(
                    context,
                    Icons.check_circle,
                    '${rule.executionCount}x',
                    Colors.green,
                  ),
                ],
              ],
            ),
            if (rule.lastExecuted != null) ...[
              const SizedBox(height: 8),
              Text(
                'Last executed: ${timeago.format(rule.lastExecuted!)}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.grey[500],
                  fontSize: 11,
                ),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  icon: const Icon(Icons.edit, size: 16),
                  label: const Text('Edit'),
                  onPressed: () {
                    // TODO: Open edit dialog
                  },
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  icon: const Icon(Icons.delete, size: 16),
                  label: const Text('Delete'),
                  onPressed: () {
                    _showDeleteDialog(context, ref);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  String _getTriggerLabel(AutomationTriggerType type) {
    switch (type) {
      case AutomationTriggerType.newReport:
        return 'New Report';
      case AutomationTriggerType.reportStatusChange:
        return 'Status Change';
      case AutomationTriggerType.bountyAwarded:
        return 'Bounty';
      case AutomationTriggerType.scheduled:
        return 'Scheduled';
    }
  }

  String _getActionLabel(AutomationActionType type) {
    switch (type) {
      case AutomationActionType.sendNotification:
        return 'Notify';
      case AutomationActionType.createTask:
        return 'Task';
      case AutomationActionType.updateReport:
        return 'Update';
      case AutomationActionType.sendEmail:
        return 'Email';
      case AutomationActionType.runScript:
        return 'Script';
      case AutomationActionType.webhook:
        return 'Webhook';
    }
  }

  void _showDeleteDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Rule'),
        content: Text('Are you sure you want to delete "${rule.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              ref.read(automationProvider.notifier).deleteRule(rule.id);
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

