/// Страница для работы с блокчейнами
library blockchain_page;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bugbounty_hunter/core/services/blockchain_service.dart';

/// Страница блокчейна
class BlockchainPage extends ConsumerWidget {
  const BlockchainPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final blockchainService = ref.watch(blockchainServiceProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Blockchain'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            context,
            'Ethereum',
            () => _showBlockchainDetails(context, BlockchainType.ethereum),
          ),
          _buildSection(
            context,
            'Polkadot',
            () => _showBlockchainDetails(context, BlockchainType.polkadot),
          ),
          _buildSection(
            context,
            'Cosmos',
            () => _showBlockchainDetails(context, BlockchainType.cosmos),
          ),
          _buildSection(
            context,
            'Solana',
            () => _showBlockchainDetails(context, BlockchainType.solana),
          ),
          _buildSection(
            context,
            'Avalanche',
            () => _showBlockchainDetails(context, BlockchainType.avalanche),
          ),
          _buildSection(
            context,
            'Cardano',
            () => _showBlockchainDetails(context, BlockchainType.cardano),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    String title,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }

  void _showBlockchainDetails(
    BuildContext context,
    BlockchainType type,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(type.name),
        content: Text('Blockchain details for ${type.name}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

