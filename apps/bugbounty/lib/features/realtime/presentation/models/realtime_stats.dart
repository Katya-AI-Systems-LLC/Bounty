import 'package:freezed_annotation/freezed_annotation.dart';

part 'realtime_stats.freezed.dart';
part 'realtime_stats.g.dart';

@freezed
class RealtimeStats with _$RealtimeStats {
  const factory RealtimeStats({
    @Default(0) int activeReports,
    @Default(0) int newSubmissions,
    @Default(0) int resolvedReports,
    @Default(0.0) double totalBounty,
    @Default(0) int pendingReports,
    @Default(0) int duplicateReports,
    @Default(0) int informativeReports,
    @Default(0) int notApplicableReports,
  }) = _RealtimeStats;

  factory RealtimeStats.fromJson(Map<String, dynamic> json) =>
      _$RealtimeStatsFromJson(json);
}

