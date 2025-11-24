/// Пример использования квантовой оптимизации
import 'package:bugbounty/core/services/quantum_service.dart';
import 'package:bugbounty/core/di/quantum_ai_di.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Пример квантовой оптимизации
Future<void> quantumOptimizationExample(WidgetRef ref) async {
  // Получение Quantum Service
  final quantumService = ref.watch(quantumServiceProvider);

  // Инициализация
  await quantumService.initialize();

  // Создание целевой функции
  final objective = ObjectiveFunction(
    function: (x) => x * x, // Минимизировать x^2
    type: ObjectiveType.minimize,
  );

  // Создание ограничений
  final constraints = [
    Constraint(
      type: ConstraintType.bound,
      function: (x) => x,
      bound: [-10.0, 10.0],
    ),
  ];

  // Оптимизация
  final result = await quantumService.optimize(objective, constraints);

  print('Solution: ${result.solution}');
  print('Value: ${result.value}');
  print('Iterations: ${result.iterations}');
  print('Execution time: ${result.executionTime}');
}

