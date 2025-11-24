/// GPT Streaming для Bug Bounty Hunter
library gpt_streaming;

import 'dart:async';

/// GPT Streaming клиент
class GPTStreamingClient {
  final String apiKey;
  final String baseURL;
  final StreamController<String> streamController;

  GPTStreamingClient({
    required this.apiKey,
    this.baseURL = 'https://api.openai.com/v1',
  }) : streamController = StreamController<String>.broadcast();

  /// Потоковое общение
  Stream<String> streamChat(List<GPTMessage> messages) async* {
    // Потоковая отправка сообщений
    yield* _streamMessages(messages);
  }

  Stream<String> _streamMessages(List<GPTMessage> messages) async* {
    // Реализация потоковой передачи
    yield '';
  }

  /// Закрыть поток
  void close() {
    streamController.close();
  }
}

/// GPT сообщение
class GPTMessage {
  final String role;
  final String content;

  GPTMessage({
    required this.role,
    required this.content,
  });
}

