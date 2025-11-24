import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/services/realtime_service.dart';
import '../models/realtime_activity.dart';
import '../models/realtime_stats.dart';

part 'realtime_provider.freezed.dart';

@freezed
class RealtimeState with _$RealtimeState {
  const factory RealtimeState({
    @Default(false) bool isLoading,
    @Default(false) bool hasError,
    String? errorMessage,
    @Default(false) bool isConnected,
    @Default(0) int activeReports,
    @Default(0) int newSubmissions,
    @Default(0) int resolvedReports,
    @Default(0.0) double totalBounty,
    @Default(0.0) double reportsTrend,
    @Default(0.0) double submissionsTrend,
    @Default(0.0) double resolvedTrend,
    @Default(0.0) double bountyTrend,
    @Default([]) List<RealtimeActivity> activities,
    @Default([]) List<FlSpot> chartData,
  }) = _RealtimeState;
}

class RealtimeNotifier extends StateNotifier<RealtimeState> {
  final RealtimeService _realtimeService;

  RealtimeNotifier(this._realtimeService) : super(const RealtimeState()) {
    _realtimeService.onActivity = _handleActivity;
    _realtimeService.onStatsUpdate = _handleStatsUpdate;
    _realtimeService.onConnectionChange = _handleConnectionChange;
    _realtimeService.onError = _handleError;
  }

  void _handleActivity(RealtimeActivity activity) {
    state = state.copyWith(
      activities: [activity, ...state.activities].take(50).toList(),
    );
  }

  void _handleStatsUpdate(RealtimeStats stats) {
    final oldStats = RealtimeStats(
      activeReports: state.activeReports,
      newSubmissions: state.newSubmissions,
      resolvedReports: state.resolvedReports,
      totalBounty: state.totalBounty,
    );

    state = state.copyWith(
      activeReports: stats.activeReports,
      newSubmissions: stats.newSubmissions,
      resolvedReports: stats.resolvedReports,
      totalBounty: stats.totalBounty,
      reportsTrend: _calculateTrend(
        oldStats.activeReports.toDouble(),
        stats.activeReports.toDouble(),
      ),
      submissionsTrend: _calculateTrend(
        oldStats.newSubmissions.toDouble(),
        stats.newSubmissions.toDouble(),
      ),
      resolvedTrend: _calculateTrend(
        oldStats.resolvedReports.toDouble(),
        stats.resolvedReports.toDouble(),
      ),
      bountyTrend: _calculateTrend(
        oldStats.totalBounty,
        stats.totalBounty,
      ),
      chartData: _updateChartData(stats),
    );
  }

  void _handleConnectionChange(bool isConnected) {
    state = state.copyWith(isConnected: isConnected);
  }

  void _handleError(String error) {
    state = state.copyWith(
      hasError: true,
      errorMessage: error,
    );
  }

  double _calculateTrend(double oldValue, double newValue) {
    if (oldValue == 0) return 0;
    return ((newValue - oldValue) / oldValue) * 100;
  }

  List<FlSpot> _updateChartData(RealtimeStats stats) {
    final now = DateTime.now().millisecondsSinceEpoch.toDouble();
    final newSpot = FlSpot(now, stats.activeReports.toDouble());

    return [
      ...state.chartData,
      newSpot,
    ].where((spot) {
      final spotTime = spot.x;
      final fiveMinutesAgo = now - (5 * 60 * 1000);
      return spotTime >= fiveMinutesAgo;
    }).toList();
  }

  Future<void> startListening() async {
    state = state.copyWith(isLoading: true, hasError: false);
    try {
      await _realtimeService.connect();
      state = state.copyWith(isLoading: false, isConnected: true);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> stopListening() async {
    await _realtimeService.disconnect();
    state = state.copyWith(isConnected: false);
  }

  Future<void> refresh() async {
    await _realtimeService.refresh();
  }
}

final realtimeProvider = StateNotifierProvider<RealtimeNotifier, RealtimeState>(
  (ref) {
    final realtimeService = ref.watch(realtimeServiceProvider);
    return RealtimeNotifier(realtimeService);
  },
);

