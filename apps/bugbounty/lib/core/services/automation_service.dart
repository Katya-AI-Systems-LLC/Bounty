import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../features/automation/presentation/models/automation_rule.dart';

class AutomationService {
  final Box<Map> _rulesBox;
  final _uuid = const Uuid();

  AutomationService(this._rulesBox);

  Future<List<AutomationRule>> getAllRules() async {
    final rulesData = _rulesBox.values.toList();
    return rulesData
        .map((data) => AutomationRule.fromJson(Map<String, dynamic>.from(data)))
        .toList();
  }

  Future<AutomationRule> createRule(AutomationRule rule) async {
    final ruleWithId = rule.copyWith(id: _uuid.v4());
    await _rulesBox.put(ruleWithId.id, ruleWithId.toJson());
    return ruleWithId;
  }

  Future<void> updateRule(AutomationRule rule) async {
    await _rulesBox.put(rule.id, rule.toJson());
  }

  Future<void> deleteRule(String ruleId) async {
    await _rulesBox.delete(ruleId);
  }

  Future<void> toggleRule(String ruleId, bool enabled) async {
    final ruleData = _rulesBox.get(ruleId);
    if (ruleData != null) {
      final rule = AutomationRule.fromJson(Map<String, dynamic>.from(ruleData));
      final updatedRule = rule.copyWith(enabled: enabled);
      await _rulesBox.put(ruleId, updatedRule.toJson());
    }
  }

  Future<void> executeRule(AutomationRule rule) async {
    if (!rule.enabled) return;

    // Execute rule based on type
    switch (rule.trigger.type) {
      case AutomationTriggerType.newReport:
        await _handleNewReport(rule);
        break;
      case AutomationTriggerType.reportStatusChange:
        await _handleReportStatusChange(rule);
        break;
      case AutomationTriggerType.bountyAwarded:
        await _handleBountyAwarded(rule);
        break;
      case AutomationTriggerType.scheduled:
        await _handleScheduled(rule);
        break;
    }
  }

  Future<void> _handleNewReport(AutomationRule rule) async {
    // Implementation for handling new report trigger
  }

  Future<void> _handleReportStatusChange(AutomationRule rule) async {
    // Implementation for handling report status change trigger
  }

  Future<void> _handleBountyAwarded(AutomationRule rule) async {
    // Implementation for handling bounty awarded trigger
  }

  Future<void> _handleScheduled(AutomationRule rule) async {
    // Implementation for handling scheduled trigger
  }
}

final automationServiceProvider = Provider<AutomationService>((ref) {
  // This should be initialized in setupDependencies
  final box = Hive.box<Map>('automation_rules');
  return AutomationService(box);
});

