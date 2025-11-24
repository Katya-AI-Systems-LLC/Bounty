/// Страница Gen AI дашборда
library gen_ai_dashboard_page;

import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/gen_ai_service.dart';

part 'gen_ai_dashboard_page.g.dart';

/// Страница Gen AI дашборда
class GenAIDashboardPage extends StatelessWidget {
  const GenAIDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gen AI Dashboard'),
      ),
      body: const _GenAIDashboardContent(),
    );
  }
}

class _GenAIDashboardContent extends ConsumerWidget {
  const _GenAIDashboardContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final genAIService = ref.watch(genAIServiceProvider);

    return genAIService.when(
      data: (state) => _buildDashboard(context, state),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Text('Error: $error'),
      ),
    );
  }

  Widget _buildDashboard(BuildContext context, GenAIServiceState state) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildStatusCard(state),
        const SizedBox(height: 16),
        _buildModelsCard(state),
        const SizedBox(height: 16),
        _buildGenerationCard(),
      ],
    );
  }

  Widget _buildStatusCard(GenAIServiceState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Gen AI Service Status',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Initialized: ${state.initialized}'),
            Text('Available Models: ${state.availableModels.length}'),
          ],
        ),
      ),
    );
  }

  Widget _buildModelsCard(GenAIServiceState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Available Models',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (state.availableModels.isEmpty)
              const Text('No models available')
            else
              ...state.availableModels.map((model) => ListTile(
                    title: Text(model.id),
                    subtitle: Text(model.type.toString()),
                  )),
          ],
        ),
      ),
    );
  }

  Widget _buildGenerationCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Generation',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                // Генерация кода
              },
              child: const Text('Generate Code'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                // Генерация контента
              },
              child: const Text('Generate Content'),
            ),
          ],
        ),
      ),
    );
  }
}

