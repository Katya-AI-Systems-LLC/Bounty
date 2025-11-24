/// Страница Web 3-6 дашборда
library web3_6_dashboard_page;

import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/web3_6_service.dart';

part 'web3_6_dashboard_page.g.dart';

/// Страница Web 3-6 дашборда
class Web36DashboardPage extends StatelessWidget {
  const Web36DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Web 3-6 Dashboard'),
      ),
      body: const _Web36DashboardContent(),
    );
  }
}

class _Web36DashboardContent extends ConsumerWidget {
  const _Web36DashboardContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final web36Service = ref.watch(web36ServiceProvider);

    return web36Service.when(
      data: (state) => _buildDashboard(context, state),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Text('Error: $error'),
      ),
    );
  }

  Widget _buildDashboard(BuildContext context, Web36ServiceState state) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildStatusCard(state),
        const SizedBox(height: 16),
        _buildWeb3Card(state),
        const SizedBox(height: 16),
        _buildWeb4Card(state),
        const SizedBox(height: 16),
        _buildWeb5Card(state),
        const SizedBox(height: 16),
        _buildWeb6Card(state),
      ],
    );
  }

  Widget _buildStatusCard(Web36ServiceState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Web 3-6 Service Status',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _buildStatusRow('Web 3.0', state.web3Initialized),
            _buildStatusRow('Web 4.0', state.web4Initialized),
            _buildStatusRow('Web 5.0', state.web5Initialized),
            _buildStatusRow('Web 6.0', state.web6Initialized),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusRow(String label, bool initialized) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Icon(
          initialized ? Icons.check_circle : Icons.cancel,
          color: initialized ? Colors.green : Colors.red,
        ),
      ],
    );
  }

  Widget _buildWeb3Card(Web36ServiceState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Web 3.0 - Decentralization',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Blockchain Integration'),
            const Text('Smart Contracts'),
            const Text('IPFS'),
            const Text('Wallets'),
          ],
        ),
      ),
    );
  }

  Widget _buildWeb4Card(Web36ServiceState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Web 4.0 - Intelligent Web',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('AI-powered Interactions'),
            const Text('Semantic Web'),
            const Text('Intelligent Agents'),
          ],
        ),
      ),
    );
  }

  Widget _buildWeb5Card(Web36ServiceState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Web 5.0 - Emotional Web',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Emotional AI'),
            const Text('Sentiment Analysis'),
            const Text('Personalization'),
          ],
        ),
      ),
    );
  }

  Widget _buildWeb6Card(Web36ServiceState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Web 6.0 - Quantum Web',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Quantum Computing'),
            const Text('Quantum Cryptography'),
            const Text('Quantum AI'),
            const Text('Quantum Networks'),
          ],
        ),
      ),
    );
  }
}

