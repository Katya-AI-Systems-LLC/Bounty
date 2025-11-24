# 🚀 Руководство по мультимодальной генерации

## Генерация различных типов контента

```dart
import 'package:bugbounty_hunter/gen_ai_engine/multimodal_generator.dart';

final generator = MultimodalGenerator();

// Генерация текста
final text = await generator.generateText('Write a report');

// Генерация изображения
final imageUrl = await generator.generateImage('A bug bounty hunter');

// Генерация аудио
final audioUrl = await generator.generateAudio('Read this report');

// Генерация видео
final videoUrl = await generator.generateVideo('Create a tutorial');

// Генерация кода
final code = await generator.generateCode('Create a function');
```

## Мультимодальная генерация

```dart
final prompt = MultimodalPrompt(
  text: 'Create a bug bounty report',
  image: 'screenshot.png',
);

final result = await generator.generateMultimodal(prompt);
```

