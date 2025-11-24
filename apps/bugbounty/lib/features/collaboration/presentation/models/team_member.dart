import 'package:freezed_annotation/freezed_annotation.dart';

part 'team_member.freezed.dart';
part 'team_member.g.dart';

enum TeamMemberRole {
  owner,
  admin,
  member,
  viewer,
}

enum TeamMemberStatus {
  active,
  pending,
  inactive,
}

@freezed
class TeamMember with _$TeamMember {
  const factory TeamMember({
    required String id,
    required String email,
    required String name,
    String? avatarUrl,
    required TeamMemberRole role,
    required TeamMemberStatus status,
    required DateTime joinedAt,
    DateTime? lastActiveAt,
    Map<String, dynamic>? metadata,
  }) = _TeamMember;

  factory TeamMember.fromJson(Map<String, dynamic> json) =>
      _$TeamMemberFromJson(json);
}

extension TeamMemberExtension on TeamMember {
  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'name': name,
        'avatarUrl': avatarUrl,
        'role': role.name,
        'status': status.name,
        'joinedAt': joinedAt.toIso8601String(),
        'lastActiveAt': lastActiveAt?.toIso8601String(),
        'metadata': metadata,
      };
}

