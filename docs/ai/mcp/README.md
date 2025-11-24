# 🤖 MCP (Model Context Protocol)

## Описание

Интеграция с Model Context Protocol для AI моделей.

## Структура

```
ai/mcp/
├── protocol/
│   ├── mcp_client.dart
│   └── mcp_server.dart
├── bridges/
│   ├── openai/
│   ├── anthropic/
│   └── local/
└── README.md
```

## Возможности

- Контекстное общение с AI
- Мультимодальные запросы
- Streaming responses
- Context management
- Model switching

## Использование

```dart
import 'package:bugbounty_hunter/ai/mcp/mcp_client.dart';

final client = MCPClient();
await client.connect();
final response = await client.sendMessage('Analyze this report...');
```

