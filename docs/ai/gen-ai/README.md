# 🤖 Generative AI

## Описание

Интеграция с генеративными AI моделями.

## Структура

```
ai/gen-ai/
├── generators/
│   ├── code_generator.dart
│   ├── text_generator.dart
│   └── image_generator.dart
├── bridges/
│   └── code_vibe_bridge.dart
└── README.md
```

## Возможности

- Code generation
- Text generation
- Image generation
- CODE + VIBE transmission
- Multi-modal generation

## Использование

```dart
import 'package:bugbounty_hunter/ai/gen_ai/gen_ai_client.dart';

final client = GenAIClient();
final code = await client.generateCode('Create a function to...');
```

