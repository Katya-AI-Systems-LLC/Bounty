/// Пример использования мульти-агентной системы
import 'package:bugbounty/core/services/multi_agent_service.dart';
import 'package:bugbounty/core/di/quantum_ai_di.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Пример мульти-агентной системы
Future<void> multiAgentExample(WidgetRef ref) async {
  // Получение Multi-Agent Service
  final multiAgentService = ref.watch(multiAgentServiceProvider);

  // Инициализация
  await multiAgentService.initialize();

  // Добавление агентов
  await multiAgentService.addAgent(AgentConfig(
    id: 'analyzer',
    type: 'specialist',
    parameters: {
      'capabilities': ['analysis', 'detection'],
    },
  ));

  await multiAgentService.addAgent(AgentConfig(
    id: 'generator',
    type: 'generalist',
    parameters: {
      'capabilities': ['generation', 'optimization'],
    },
  ));

  // Создание задачи
  final task = Task(
    id: 'analyze_target',
    type: 'analysis',
    parameters: {
      'target': 'example.com',
      'depth': 5,
    },
  );

  // Выполнение задачи
  final result = await multiAgentService.executeTask(task);

  if (result.success) {
    print('Task completed successfully');
    print('Result: ${result.result}');
  } else {
    print('Task failed: ${result.error}');
  }
}

