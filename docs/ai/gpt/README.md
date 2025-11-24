# 🤖 GPT Integration

## Описание

Интеграция с GPT моделями (OpenAI, Anthropic и др.).

## Структура

```
ai/gpt/
├── clients/
│   ├── openai_client.dart
│   ├── anthropic_client.dart
│   └── local_client.dart
├── models/
│   └── gpt_models.dart
└── README.md
```

## Возможности

- GPT-4, GPT-3.5 поддержка
- Claude поддержка
- Local models
- Fine-tuning
- Custom prompts

## Использование

```dart
import 'package:bugbounty_hunter/ai/gpt/gpt_client.dart';

final client = GPTClient();
final response = await client.chat('Analyze vulnerability...');
```

