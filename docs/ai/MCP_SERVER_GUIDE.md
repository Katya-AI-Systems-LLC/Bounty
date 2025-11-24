# 🤖 Руководство по MCP Server

## Запуск сервера

```dart
import 'package:bugbounty_hunter/ai/mcp/mcp_server.dart';

final server = MCPServer(
  host: 'localhost',
  port: 8080,
  handlers: [
    MCPHandler(
      name: 'analyze',
      handler: (request) async {
        // Обработка запроса
        return MCPResponse();
      },
    ),
  ],
);

await server.start();
```

## Обработка запросов

```dart
final request = MCPRequest(
  method: 'analyze',
  params: {'text': 'Analyze this report'},
);

final response = await server.handleRequest(request);
```

## Handlers

### Analyze Handler
- Анализ текста
- Анализ отчетов
- Анализ кода

### Generate Handler
- Генерация контента
- Генерация кода
- Генерация решений

