import 'package:freezed_annotation/freezed_annotation.dart';

part 'realtime_activity.freezed.dart';
part 'realtime_activity.g.dart';

@freezed
class RealtimeActivity with _$RealtimeActivity {
  const factory RealtimeActivity({
    required String id,
    required String type,
    required String title,
    required String description,
    required DateTime timestamp,
    String? userId,
    String? reportId,
    String? programId,
    Map<String, dynamic>? metadata,
  }) = _RealtimeActivity;

  factory RealtimeActivity.fromJson(Map<String, dynamic> json) =>
      _$RealtimeActivityFromJson(json);
}

extension RealtimeActivityExtension on RealtimeActivity {
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inSeconds < 60) {
      return '${difference.inSeconds}s ago';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  IconData get icon {
    switch (type) {
      case 'report_submitted':
        return Icons.bug_report;
      case 'report_triaged':
        return Icons.assignment;
      case 'report_resolved':
        return Icons.check_circle;
      case 'bounty_awarded':
        return Icons.attach_money;
      case 'program_updated':
        return Icons.update;
      default:
        return Icons.notifications;
    }
  }

  Color get color {
    switch (type) {
      case 'report_submitted':
        return Colors.blue;
      case 'report_triaged':
        return Colors.orange;
      case 'report_resolved':
        return Colors.green;
      case 'bounty_awarded':
        return Colors.purple;
      case 'program_updated':
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }
}

