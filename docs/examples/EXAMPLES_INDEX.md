# 📚 Examples Index

## Все примеры использования

### Quantum Engineering
- `examples/quantum_optimization_example.dart` - Квантовая оптимизация
- `examples/quantum_ml_example.dart` - Квантовое ML

### AI-Driven Architecture
- `examples/multi_agent_example.dart` - Мульти-агентная система

### Web 3-6
- `examples/blockchain_example.dart` - Блокчейн операции
- `examples/ipfs_example.dart` - IPFS операции

### Gen AI Engine
- `examples/gen_ai_multimodal_example.dart` - Мультимодальная генерация

## Как использовать

1. Импортируйте необходимые сервисы
2. Получите провайдер через `ref.watch()`
3. Инициализируйте сервис
4. Используйте методы сервиса

## Пример базового использования

```dart
import 'package:bugbounty/core/services/quantum_service.dart';
import 'package:bugbounty/core/di/quantum_ai_di.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> example(WidgetRef ref) async {
  final service = ref.watch(quantumServiceProvider);
  await service.initialize();
  // Используйте сервис
}
```

