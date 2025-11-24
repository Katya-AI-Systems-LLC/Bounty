/// Пример использования квантового ML
import 'package:bugbounty/core/services/quantum_ml_service.dart';
import 'package:bugbounty/core/di/quantum_ai_di.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Пример квантового ML
Future<void> quantumMLExample(WidgetRef ref) async {
  // Получение Quantum ML Service
  final quantumMLService = ref.watch(quantumMLServiceProvider);

  // Инициализация
  await quantumMLService.initialize();

  // Подготовка данных для обучения
  final trainingData = QuantumMLTrainingData(
    features: [
      [1.0, 2.0, 3.0],
      [4.0, 5.0, 6.0],
      [7.0, 8.0, 9.0],
    ],
    labels: [
      [0.0],
      [1.0],
      [0.0],
    ],
  );

  // Обучение модели
  await quantumMLService.trainModel(trainingData);

  print('Model trained successfully');

  // Предсказание
  final prediction = await quantumMLService.predict([1.0, 2.0, 3.0]);

  print('Predicted class: ${prediction.predictedClass}');
  print('Confidence: ${prediction.confidence}');
  print('Probabilities: ${prediction.probabilities}');
}

