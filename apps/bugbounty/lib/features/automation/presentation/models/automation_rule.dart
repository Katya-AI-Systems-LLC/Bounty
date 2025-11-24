import 'package:freezed_annotation/freezed_annotation.dart';

part 'automation_rule.freezed.dart';
part 'automation_rule.g.dart';

enum AutomationTriggerType {
  newReport,
  reportStatusChange,
  bountyAwarded,
  scheduled,
}

enum AutomationActionType {
  sendNotification,
  createTask,
  updateReport,
  sendEmail,
  runScript,
  webhook,
}

@freezed
class AutomationTrigger with _$AutomationTrigger {
  const factory AutomationTrigger({
    required AutomationTriggerType type,
    Map<String, dynamic>? conditions,
    String? schedule, // For scheduled triggers (cron format)
  }) = _AutomationTrigger;

  factory AutomationTrigger.fromJson(Map<String, dynamic> json) =>
      _$AutomationTriggerFromJson(json);
}

@freezed
class AutomationAction with _$AutomationAction {
  const factory AutomationAction({
    required AutomationActionType type,
    required Map<String, dynamic> parameters,
  }) = _AutomationAction;

  factory AutomationAction.fromJson(Map<String, dynamic> json) =>
      _$AutomationActionFromJson(json);
}

@freezed
class AutomationRule with _$AutomationRule {
  const factory AutomationRule({
    required String id,
    required String name,
    required String description,
    required AutomationTrigger trigger,
    required AutomationAction action,
    @Default(true) bool enabled,
    @Default(0) int executionCount,
    DateTime? lastExecuted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AutomationRule;

  factory AutomationRule.fromJson(Map<String, dynamic> json) =>
      _$AutomationRuleFromJson(json);
}

extension AutomationRuleExtension on AutomationRule {
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'trigger': {
          'type': trigger.type.name,
          'conditions': trigger.conditions,
          'schedule': trigger.schedule,
        },
        'action': {
          'type': action.type.name,
          'parameters': action.parameters,
        },
        'enabled': enabled,
        'executionCount': executionCount,
        'lastExecuted': lastExecuted?.toIso8601String(),
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}

