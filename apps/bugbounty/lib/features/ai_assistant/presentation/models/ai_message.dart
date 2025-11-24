import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_message.freezed.dart';
part 'ai_message.g.dart';

enum AiMessageRole {
  user,
  assistant,
  system,
}

@freezed
class AiMessage with _$AiMessage {
  const factory AiMessage({
    required String id,
    required String content,
    required AiMessageRole role,
    required DateTime timestamp,
    @Default(false) bool isError,
    Map<String, dynamic>? metadata,
  }) = _AiMessage;

  factory AiMessage.fromJson(Map<String, dynamic> json) =>
      _$AiMessageFromJson(json);
}

extension AiMessageExtension on AiMessage {
  bool get isUser => role == AiMessageRole.user;
  bool get isAssistant => role == AiMessageRole.assistant;
}

