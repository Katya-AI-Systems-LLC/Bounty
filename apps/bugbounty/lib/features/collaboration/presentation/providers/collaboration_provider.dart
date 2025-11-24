import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/services/collaboration_service.dart';
import '../models/team_member.dart';
import '../models/shared_report.dart';
import '../models/collaboration_message.dart';

part 'collaboration_provider.freezed.dart';

@freezed
class CollaborationState with _$CollaborationState {
  const factory CollaborationState({
    @Default([]) List<TeamMember> teamMembers,
    @Default([]) List<SharedReport> sharedReports,
    @Default([]) List<CollaborationMessage> messages,
    @Default(false) bool isLoading,
    @Default(false) bool hasError,
    String? errorMessage,
  }) = _CollaborationState;
}

class CollaborationNotifier extends StateNotifier<CollaborationState> {
  final CollaborationService _collaborationService;

  CollaborationNotifier(this._collaborationService) : super(const CollaborationState()) {
    loadTeamMembers();
    loadSharedReports();
    loadMessages();
  }

  Future<void> loadTeamMembers() async {
    state = state.copyWith(isLoading: true, hasError: false);
    try {
      final members = await _collaborationService.getTeamMembers();
      state = state.copyWith(
        teamMembers: members,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> loadSharedReports() async {
    state = state.copyWith(isLoading: true, hasError: false);
    try {
      final reports = await _collaborationService.getSharedReports();
      state = state.copyWith(
        sharedReports: reports,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> loadMessages() async {
    try {
      final messages = await _collaborationService.getMessages();
      state = state.copyWith(messages: messages);
    } catch (e) {
      // Silent fail for messages
    }
  }

  Future<void> sendMessage(String message) async {
    try {
      await _collaborationService.sendMessage(message);
      await loadMessages();
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> inviteMember(String email) async {
    try {
      await _collaborationService.inviteMember(email);
      await loadTeamMembers();
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> shareReport(String reportId, List<String> memberIds) async {
    try {
      await _collaborationService.shareReport(reportId, memberIds);
      await loadSharedReports();
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }
}

final collaborationProvider =
    StateNotifierProvider<CollaborationNotifier, CollaborationState>((ref) {
  final collaborationService = ref.watch(collaborationServiceProvider);
  return CollaborationNotifier(collaborationService);
});

