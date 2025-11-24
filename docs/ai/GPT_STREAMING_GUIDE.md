# 🤖 Руководство по GPT Streaming

## Потоковое общение

```dart
import 'package:bugbounty_hunter/ai/gpt/gpt_streaming.dart';

final client = GPTStreamingClient(apiKey: 'YOUR_API_KEY');

final messages = [
  GPTMessage(role: 'user', content: 'Hello'),
];

await for (final chunk in client.streamChat(messages)) {
  print(chunk);
}
```

## Использование в UI

```dart
StreamBuilder<String>(
  stream: client.streamChat(messages),
  builder: (context, snapshot) {
    if (snapshot.hasData) {
      return Text(snapshot.data!);
    }
    return CircularProgressIndicator();
  },
)
```

