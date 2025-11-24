/// Страница AI-driven дашборда
library ai_dashboard_page;

import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/ai_driven_service.dart';

part 'ai_dashboard_page.g.dart';

/// Страница AI-driven дашборда
class AIDashboardPage extends StatelessWidget {
  const AIDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI-Driven Dashboard'),
      ),
      body: const _AIDashboardContent(),
    );
  }
}

class _AIDashboardContent extends ConsumerWidget {
  const _AIDashboardContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final aiService = ref.watch(aiDrivenServiceProvider);

    return aiService.when(
      data: (state) => _buildDashboard(context, state),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Text('Error: $error'),
      ),
    );
  }

  Widget _buildDashboard(BuildContext context, AIDrivenServiceState state) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildStatusCard(state),
        const SizedBox(height: 16),
        _buildAgentsCard(state),
        const SizedBox(height: 16),
        _buildDecisionsCard(),
      ],
    );
  }

  Widget _buildStatusCard(AIDrivenServiceState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AI-Driven Service Status',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Initialized: ${state.initialized}'),
            Text('Active Agents: ${state.activeAgents.length}'),
          ],
        ),
      ),
    );
  }

  Widget _buildAgentsCard(AIDrivenServiceState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AI Agents',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (state.activeAgents.isEmpty)
              const Text('No active agents')
            else
              ...state.activeAgents.map((agent) => ListTile(
                    title: Text(agent.id),
                    subtitle: Text('${agent.type} - ${agent.state}'),
                    trailing: _buildAgentStatusIcon(agent.state),
                  )),
          ],
        ),
      ),
    );
  }

  Widget _buildAgentStatusIcon(AgentState state) {
    switch (state) {
      case AgentState.idle:
        return const Icon(Icons.pause, color: Colors.grey);
      case AgentState.working:
        return const Icon(Icons.play_arrow, color: Colors.green);
      case AgentState.learning:
        return const Icon(Icons.school, color: Colors.blue);
      case AgentState.error:
        return const Icon(Icons.error, color: Colors.red);
    }
  }

  Widget _buildDecisionsCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Recent Decisions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('No recent decisions'),
          ],
        ),
      ),
    );
  }
}

