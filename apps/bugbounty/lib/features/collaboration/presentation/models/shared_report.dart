import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared_report.freezed.dart';
part 'shared_report.g.dart';

enum SharedReportPermissions {
  read,
  write,
  admin,
}

@freezed
class SharedReport with _$SharedReport {
  const factory SharedReport({
    required String id,
    required String reportId,
    required List<String> sharedWith,
    required SharedReportPermissions permissions,
    required DateTime sharedAt,
    String? sharedBy,
    Map<String, dynamic>? metadata,
  }) = _SharedReport;

  factory SharedReport.fromJson(Map<String, dynamic> json) =>
      _$SharedReportFromJson(json);
}

extension SharedReportExtension on SharedReport {
  Map<String, dynamic> toJson() => {
        'id': id,
        'reportId': reportId,
        'sharedWith': sharedWith,
        'permissions': permissions.name,
        'sharedAt': sharedAt.toIso8601String(),
        'sharedBy': sharedBy,
        'metadata': metadata,
      };
}

