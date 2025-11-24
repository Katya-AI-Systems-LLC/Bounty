import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/services/analytics_service.dart';
import '../models/analytics_data.dart';

part 'analytics_provider.freezed.dart';

@freezed
class AnalyticsState with _$AnalyticsState {
  const factory AnalyticsState({
    @Default(0) int totalReports,
    @Default(0.0) double totalBounty,
    @Default(0.0) double avgResponseTime,
    @Default(0.0) double successRate,
    @Default(0.0) double reportsTrend,
    @Default(0.0) double bountyTrend,
    @Default(0.0) double responseTimeTrend,
    @Default(0.0) double successRateTrend,
    @Default([]) List<FlSpot> reportsOverTime,
    @Default({}) Map<String, int> severityDistribution,
    @Default(false) bool isLoading,
    @Default(false) bool hasError,
    String? errorMessage,
  }) = _AnalyticsState;
}

class AnalyticsNotifier extends StateNotifier<AnalyticsState> {
  final AnalyticsService _analyticsService;

  AnalyticsNotifier(this._analyticsService) : super(const AnalyticsState());

  Future<void> loadAnalytics({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    state = state.copyWith(isLoading: true, hasError: false);
    try {
      final analytics = await _analyticsService.getAnalytics(
        startDate: startDate,
        endDate: endDate,
      );

      state = state.copyWith(
        totalReports: analytics.totalReports,
        totalBounty: analytics.totalBounty,
        avgResponseTime: analytics.avgResponseTime,
        successRate: analytics.successRate,
        reportsOverTime: analytics.reportsOverTime,
        severityDistribution: analytics.severityDistribution,
        isLoading: false,
      );

      // Calculate trends
      _calculateTrends();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  void _calculateTrends() {
    // Calculate trends based on historical data
    // This is a simplified version
    state = state.copyWith(
      reportsTrend: 5.2, // Example trend
      bountyTrend: 12.5,
      responseTimeTrend: -3.1,
      successRateTrend: 2.8,
    );
  }
}

final analyticsProvider =
    StateNotifierProvider<AnalyticsNotifier, AnalyticsState>((ref) {
  final analyticsService = ref.watch(analyticsServiceProvider);
  return AnalyticsNotifier(analyticsService);
});

