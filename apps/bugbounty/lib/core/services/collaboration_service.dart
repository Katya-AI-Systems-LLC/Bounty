import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../features/collaboration/presentation/models/team_member.dart';
import '../../features/collaboration/presentation/models/shared_report.dart';
import '../../features/collaboration/presentation/models/collaboration_message.dart';

class CollaborationService {
  final Box<Map> _teamBox;
  final Box<Map> _sharedReportsBox;
  final Box<Map> _messagesBox;
  final _uuid = const Uuid();

  CollaborationService({
    required Box<Map> teamBox,
    required Box<Map> sharedReportsBox,
    required Box<Map> messagesBox,
  })  : _teamBox = teamBox,
        _sharedReportsBox = sharedReportsBox,
        _messagesBox = messagesBox;

  Future<List<TeamMember>> getTeamMembers() async {
    final membersData = _teamBox.values.toList();
    return membersData
        .map((data) => TeamMember.fromJson(Map<String, dynamic>.from(data)))
        .toList();
  }

  Future<void> inviteMember(String email) async {
    final member = TeamMember(
      id: _uuid.v4(),
      email: email,
      name: email.split('@').first,
      role: TeamMemberRole.member,
      joinedAt: DateTime.now(),
      status: TeamMemberStatus.pending,
    );
    await _teamBox.put(member.id, member.toJson());
  }

  Future<List<SharedReport>> getSharedReports() async {
    final reportsData = _sharedReportsBox.values.toList();
    return reportsData
        .map((data) => SharedReport.fromJson(Map<String, dynamic>.from(data)))
        .toList();
  }

  Future<void> shareReport(String reportId, List<String> memberIds) async {
    final sharedReport = SharedReport(
      id: _uuid.v4(),
      reportId: reportId,
      sharedWith: memberIds,
      sharedAt: DateTime.now(),
      permissions: SharedReportPermissions.read,
    );
    await _sharedReportsBox.put(sharedReport.id, sharedReport.toJson());
  }

  Future<List<CollaborationMessage>> getMessages() async {
    final messagesData = _messagesBox.values.toList();
    return messagesData
        .map((data) => CollaborationMessage.fromJson(Map<String, dynamic>.from(data)))
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  Future<void> sendMessage(String content) async {
    final message = CollaborationMessage(
      id: _uuid.v4(),
      content: content,
      senderId: 'current_user', // TODO: Get from auth
      senderName: 'You',
      timestamp: DateTime.now(),
    );
    await _messagesBox.put(message.id, message.toJson());
  }
}

final collaborationServiceProvider = Provider<CollaborationService>((ref) {
  final teamBox = Hive.box<Map>('team_members');
  final sharedReportsBox = Hive.box<Map>('shared_reports');
  final messagesBox = Hive.box<Map>('collaboration_messages');
  return CollaborationService(
    teamBox: teamBox,
    sharedReportsBox: sharedReportsBox,
    messagesBox: messagesBox,
  );
});

