import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../providers/integrations_provider.dart';
import '../widgets/integration_card.dart';
import '../widgets/add_integration_dialog.dart';

class IntegrationsPage extends ConsumerStatefulWidget {
  const IntegrationsPage({super.key});

  @override
  ConsumerState<IntegrationsPage> createState() => _IntegrationsPageState();
}

class _IntegrationsPageState extends ConsumerState<IntegrationsPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(integrationsProvider.notifier).loadIntegrations();
    });
  }

  @override
  Widget build(BuildContext context) {
    final integrationsState = ref.watch(integrationsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Integrations'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => const AddIntegrationDialog(),
              );
            },
            tooltip: 'Add Integration',
          ),
        ],
      ),
      body: integrationsState.isLoading
          ? const LoadingWidget()
          : integrationsState.hasError
              ? ErrorWidget(message: integrationsState.errorMessage ?? 'Unknown error')
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(integrationsProvider.notifier).loadIntegrations();
                  },
                  child: integrationsState.integrations.isEmpty
                      ? _buildEmptyState(context, theme)
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: integrationsState.integrations.length,
                          itemBuilder: (context, index) {
                            final integration = integrationsState.integrations[index];
                            return IntegrationCard(integration: integration)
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
            Icons.link_off,
            size: 80,
            color: theme.primaryColor.withOpacity(0.5),
          ),
          const SizedBox(height: 24),
          Text(
            'No Integrations',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48.0),
            child: Text(
              'Connect your bug bounty platforms to sync data and manage reports',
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
                builder: (context) => const AddIntegrationDialog(),
              );
            },
            icon: const Icon(Icons.add),
            label: const Text('Add Integration'),
          ),
        ],
      ),
    );
  }
}

