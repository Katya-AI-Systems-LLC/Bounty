import 'package:freezed_annotation/freezed_annotation.dart';

part 'osint_result.freezed.dart';
part 'osint_result.g.dart';

enum OSINTResultType {
  subdomain,
  dns,
  port,
  ssl,
  whois,
  email,
  social,
  dataBreach,
  ip,
  domain,
  technology,
  vulnerability,
}

@freezed
class OSINTResult with _$OSINTResult {
  const factory OSINTResult({
    required String id,
    required OSINTResultType type,
    required String title,
    required String description,
    required Map<String, dynamic> data,
    required DateTime timestamp,
    String? source,
    double? confidence,
    List<String>? tags,
  }) = _OSINTResult;

  factory OSINTResult.fromJson(Map<String, dynamic> json) =>
      _$OSINTResultFromJson(json);
}

extension OSINTResultExtension on OSINTResult {
  IconData get icon {
    switch (type) {
      case OSINTResultType.subdomain:
        return Icons.dns;
      case OSINTResultType.dns:
        return Icons.storage;
      case OSINTResultType.port:
        return Icons.network_check;
      case OSINTResultType.ssl:
        return Icons.lock;
      case OSINTResultType.whois:
        return Icons.info;
      case OSINTResultType.email:
        return Icons.email;
      case OSINTResultType.social:
        return Icons.people;
      case OSINTResultType.dataBreach:
        return Icons.warning;
      case OSINTResultType.ip:
        return Icons.computer;
      case OSINTResultType.domain:
        return Icons.language;
      case OSINTResultType.technology:
        return Icons.build;
      case OSINTResultType.vulnerability:
        return Icons.bug_report;
    }
  }

  Color get color {
    switch (type) {
      case OSINTResultType.subdomain:
        return Colors.blue;
      case OSINTResultType.dns:
        return Colors.green;
      case OSINTResultType.port:
        return Colors.orange;
      case OSINTResultType.ssl:
        return Colors.purple;
      case OSINTResultType.whois:
        return Colors.teal;
      case OSINTResultType.email:
        return Colors.red;
      case OSINTResultType.social:
        return Colors.pink;
      case OSINTResultType.dataBreach:
        return Colors.amber;
      case OSINTResultType.ip:
        return Colors.indigo;
      case OSINTResultType.domain:
        return Colors.cyan;
      case OSINTResultType.technology:
        return Colors.brown;
      case OSINTResultType.vulnerability:
        return Colors.deepOrange;
    }
  }
}

