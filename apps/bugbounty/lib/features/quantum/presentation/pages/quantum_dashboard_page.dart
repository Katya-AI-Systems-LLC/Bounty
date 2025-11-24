/// Страница квантового дашборда
library quantum_dashboard_page;

import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/quantum_service.dart';

part 'quantum_dashboard_page.g.dart';

/// Страница квантового дашборда
class QuantumDashboardPage extends StatelessWidget {
  const QuantumDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quantum Dashboard'),
      ),
      body: const _QuantumDashboardContent(),
    );
  }
}

class _QuantumDashboardContent extends ConsumerWidget {
  const _QuantumDashboardContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quantumService = ref.watch(quantumServiceProvider);

    return quantumService.when(
      data: (state) => _buildDashboard(context, state),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Text('Error: $error'),
      ),
    );
  }

  Widget _buildDashboard(BuildContext context, QuantumServiceState state) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildStatusCard(state),
        const SizedBox(height: 16),
        _buildProvidersCard(),
        const SizedBox(height: 16),
        _buildTasksCard(state),
      ],
    );
  }

  Widget _buildStatusCard(QuantumServiceState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Quantum Service Status',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Initialized: ${state.initialized}'),
            if (state.currentProvider != null)
              Text('Provider: ${state.currentProvider!.name}'),
            Text('Pending Tasks: ${state.pendingTasks.length}'),
          ],
        ),
      ),
    );
  }

  Widget _buildProvidersCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Quantum Providers',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _buildProviderTile('IBM Quantum'),
            _buildProviderTile('Google Quantum AI'),
            _buildProviderTile('Amazon Braket'),
            _buildProviderTile('Microsoft Azure Quantum'),
          ],
        ),
      ),
    );
  }

  Widget _buildProviderTile(String name) {
    return ListTile(
      title: Text(name),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () {
        // Подключение к провайдеру
      },
    );
  }

  Widget _buildTasksCard(QuantumServiceState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Quantum Tasks',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (state.pendingTasks.isEmpty)
              const Text('No pending tasks')
            else
              ...state.pendingTasks.map((task) => ListTile(
                    title: Text(task.id),
                    subtitle: Text(task.type.toString()),
                  )),
          ],
        ),
      ),
    );
  }
}

