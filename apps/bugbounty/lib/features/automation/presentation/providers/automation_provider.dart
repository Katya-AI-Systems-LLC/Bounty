import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/services/automation_service.dart';
import '../models/automation_rule.dart';

part 'automation_provider.freezed.dart';

@freezed
class AutomationState with _$AutomationState {
  const factory AutomationState({
    @Default([]) List<AutomationRule> rules,
    @Default(false) bool isLoading,
    @Default(false) bool hasError,
    String? errorMessage,
  }) = _AutomationState;
}

class AutomationNotifier extends StateNotifier<AutomationState> {
  final AutomationService _automationService;

  AutomationNotifier(this._automationService) : super(const AutomationState()) {
    loadRules();
  }

  Future<void> loadRules() async {
    state = state.copyWith(isLoading: true, hasError: false);
    try {
      final rules = await _automationService.getAllRules();
      state = state.copyWith(
        rules: rules,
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

  Future<void> createRule(AutomationRule rule) async {
    try {
      await _automationService.createRule(rule);
      await loadRules();
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> updateRule(AutomationRule rule) async {
    try {
      await _automationService.updateRule(rule);
      await loadRules();
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> deleteRule(String ruleId) async {
    try {
      await _automationService.deleteRule(ruleId);
      await loadRules();
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> toggleRule(String ruleId, bool enabled) async {
    try {
      await _automationService.toggleRule(ruleId, enabled);
      await loadRules();
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }
}

final automationProvider =
    StateNotifierProvider<AutomationNotifier, AutomationState>((ref) {
  final automationService = ref.watch(automationServiceProvider);
  return AutomationNotifier(automationService);
});

