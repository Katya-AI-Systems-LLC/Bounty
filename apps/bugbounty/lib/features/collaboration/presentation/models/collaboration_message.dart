import 'package:freezed_annotation/freezed_annotation.dart';

part 'collaboration_message.freezed.dart';
part 'collaboration_message.g.dart';

@freezed
class CollaborationMessage with _$CollaborationMessage {
  const factory CollaborationMessage({
    required String id,
    required String content,
    required String senderId,
    required String senderName,
    String? senderAvatarUrl,
    required DateTime timestamp,
    String? reportId,
    Map<String, dynamic>? metadata,
  }) = _CollaborationMessage;

  factory CollaborationMessage.fromJson(Map<String, dynamic> json) =>
      _$CollaborationMessageFromJson(json);
}

extension CollaborationMessageExtension on CollaborationMessage {
  Map<String, dynamic> toJson() => {
        'id': id,
        'content': content,
        'senderId': senderId,
        'senderName': senderName,
        'senderAvatarUrl': senderAvatarUrl,
        'timestamp': timestamp.toIso8601String(),
        'reportId': reportId,
        'metadata': metadata,
      };
}

