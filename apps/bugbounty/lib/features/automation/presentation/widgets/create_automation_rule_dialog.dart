import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/automation_rule.dart';
import '../providers/automation_provider.dart';

class CreateAutomationRuleDialog extends ConsumerStatefulWidget {
  const CreateAutomationRuleDialog({super.key});

  @override
  ConsumerState<CreateAutomationRuleDialog> createState() =>
      _CreateAutomationRuleDialogState();
}

class _CreateAutomationRuleDialogState
    extends ConsumerState<CreateAutomationRuleDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  AutomationTriggerType _selectedTriggerType = AutomationTriggerType.newReport;
  AutomationActionType _selectedActionType =
      AutomationActionType.sendNotification;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 500),
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Create Automation Rule',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Rule Name',
                    hintText: 'e.g., Notify on High Severity',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a rule name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    hintText: 'Describe what this rule does',
                  ),
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a description';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  'Trigger',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<AutomationTriggerType>(
                  value: _selectedTriggerType,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  items: AutomationTriggerType.values
                      .map(
                        (type) => DropdownMenuItem(
                          value: type,
                          child: Text(_getTriggerLabel(type)),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedTriggerType = value;
                      });
                    }
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  'Action',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<AutomationActionType>(
                  value: _selectedActionType,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  items: AutomationActionType.values
                      .map(
                        (type) => DropdownMenuItem(
                          value: type,
                          child: Text(_getActionLabel(type)),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedActionType = value;
                      });
                    }
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _createRule,
                      child: const Text('Create'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getTriggerLabel(AutomationTriggerType type) {
    switch (type) {
      case AutomationTriggerType.newReport:
        return 'New Report Submitted';
      case AutomationTriggerType.reportStatusChange:
        return 'Report Status Changed';
      case AutomationTriggerType.bountyAwarded:
        return 'Bounty Awarded';
      case AutomationTriggerType.scheduled:
        return 'Scheduled (Cron)';
    }
  }

  String _getActionLabel(AutomationActionType type) {
    switch (type) {
      case AutomationActionType.sendNotification:
        return 'Send Notification';
      case AutomationActionType.createTask:
        return 'Create Task';
      case AutomationActionType.updateReport:
        return 'Update Report';
      case AutomationActionType.sendEmail:
        return 'Send Email';
      case AutomationActionType.runScript:
        return 'Run Script';
      case AutomationActionType.webhook:
        return 'Call Webhook';
    }
  }

  void _createRule() {
    if (_formKey.currentState!.validate()) {
      final rule = AutomationRule(
        id: '', // Will be generated by service
        name: _nameController.text,
        description: _descriptionController.text,
        trigger: AutomationTrigger(
          type: _selectedTriggerType,
        ),
        action: AutomationAction(
          type: _selectedActionType,
          parameters: {},
        ),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      ref.read(automationProvider.notifier).createRule(rule);
      Navigator.pop(context);
    }
  }
}

