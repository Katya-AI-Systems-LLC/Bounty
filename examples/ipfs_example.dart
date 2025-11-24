/// Пример использования IPFS
import 'package:bugbounty/core/services/web3_6_service.dart';
import 'package:bugbounty/core/di/quantum_ai_di.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Пример IPFS операций
Future<void> ipfsExample(WidgetRef ref) async {
  // Получение Web 3-6 Service
  final web36Service = ref.watch(web36ServiceProvider);

  // Инициализация
  await web36Service.initialize();

  // Данные для загрузки
  final data = 'Hello, IPFS!'.codeUnits;

  // Загрузка в IPFS
  final hash = await web36Service.uploadToIPFS(data);

  print('IPFS hash: $hash');

  // Получение из IPFS
  final retrieved = await web36Service.getFromIPFS(hash);

  print('Retrieved data: ${String.fromCharCodes(retrieved)}');

  // Пин контента
  await web36Service.pinIPFS(hash);

  print('Content pinned');
}

