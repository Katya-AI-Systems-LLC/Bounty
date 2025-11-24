import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fl_chart/fl_chart.dart';

part 'analytics_data.freezed.dart';
part 'analytics_data.g.dart';

@freezed
class AnalyticsData with _$AnalyticsData {
  const factory AnalyticsData({
    @Default(0) int totalReports,
    @Default(0.0) double totalBounty,
    @Default(0.0) double avgResponseTime,
    @Default(0.0) double successRate,
    @Default([]) List<FlSpot> reportsOverTime,
    @Default({}) Map<String, int> severityDistribution,
    DateTime? startDate,
    DateTime? endDate,
  }) = _AnalyticsData;

  factory AnalyticsData.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsDataFromJson(json);
}

