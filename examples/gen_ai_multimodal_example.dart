/// Пример использования мультимодального Gen AI
import 'package:bugbounty/core/services/gen_ai_service.dart';
import 'package:bugbounty/core/di/quantum_ai_di.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Пример мультимодальной генерации
Future<void> genAIMultimodalExample(WidgetRef ref) async {
  // Получение Gen AI Service
  final genAIService = ref.watch(genAIServiceProvider);

  // Инициализация
  await genAIService.initialize();

  // Генерация мультимодального контента
  final content = await genAIService.generateMultimodal(
    prompt: 'Create a bug bounty report for XSS vulnerability',
    outputTypes: [MediaType.text, MediaType.code],
  );

  print('Generated content:');
  print('Text: ${content.content[MediaType.text]}');
  print('Code: ${content.content[MediaType.code]}');

  // Генерация кода
  final code = await genAIService.generateCode(
    prompt: 'Create a Flutter widget for displaying vulnerability details',
  );

  print('Generated code: $code');

  // Генерация контента
  final text = await genAIService.generateContent(
    prompt: 'Explain XSS vulnerability in detail',
  );

  print('Generated text: $text');
}

