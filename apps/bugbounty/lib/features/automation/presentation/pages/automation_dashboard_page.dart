import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/widgets/loading_widget.dart';
import '../providers/automation_provider.dart';
import '../widgets/automation_rule_card.dart';
import '../widgets/create_automation_rule_dialog.dart';

class AutomationDashboardPage extends ConsumerWidget {
  const AutomationDashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final automationState = ref.watch(automationProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Automation'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => const CreateAutomationRuleDialog(),
              );
            },
            tooltip: 'Create automation rule',
          ),
        ],
      ),
      body: automationState.isLoading
          ? const LoadingWidget()
          : automationState.hasError
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Colors.red[300],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        automationState.errorMessage ?? 'Unknown error',
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          ref.read(automationProvider.notifier).loadRules();
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(automationProvider.notifier).loadRules();
                  },
                  child: automationState.rules.isEmpty
                      ? _buildEmptyState(context, theme)
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: automationState.rules.length,
                          itemBuilder: (context, index) {
                            final rule = automationState.rules[index];
                            return AutomationRuleCard(rule: rule)
                                .animate()
                                .fadeIn(duration: 300.ms, delay: (index * 50).ms)
                                .slideX(begin: 0.1);
                          },
                        ),
                ),
    );
  }

  Widget _buildEmptyState(BuildContext context, ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.settings_suggest,
            size: 80,
            color: theme.primaryColor.withOpacity(0.5),
          ),
          const SizedBox(height: 24),
          Text(
            'No Automation Rules',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48.0),
            child: Text(
              'Create automation rules to streamline your bug bounty workflow',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => const CreateAutomationRuleDialog(),
              );
            },
            icon: const Icon(Icons.add),
            label: const Text('Create Rule'),
          ),
        ],
      ),
    );
  }
}

