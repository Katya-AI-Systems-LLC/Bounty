/// Пример использования блокчейн сервиса
import 'package:bugbounty/core/services/blockchain_service.dart';
import 'package:bugbounty/core/di/quantum_ai_di.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Пример блокчейн операций
Future<void> blockchainExample(WidgetRef ref) async {
  // Получение Blockchain Service
  final blockchainService = ref.watch(blockchainServiceProvider);

  // Инициализация
  await blockchainService.initialize();

  // Подключение к блокчейнам
  await blockchainService.connectChain(BlockchainType.ethereum);
  await blockchainService.connectChain(BlockchainType.solana);

  // Отправка транзакции в Ethereum
  final ethTxHash = await blockchainService.sendTransaction(
    BlockchainType.ethereum,
    '0x742d35Cc6634C0532925a3b844Bc9e7595f0bEb',
    '0.1',
  );

  print('Ethereum transaction: $ethTxHash');

  // Отправка транзакции в Solana
  final solTxHash = await blockchainService.sendTransaction(
    BlockchainType.solana,
    '9WzDXwBbmkg8ZTbNMqUxvQRAyrZzDsGYdLVL9zYtAWWM',
    '1.0',
  );

  print('Solana transaction: $solTxHash');
}

