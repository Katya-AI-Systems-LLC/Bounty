import 'package:freezed_annotation/freezed_annotation.dart';

part 'integration.freezed.dart';
part 'integration.g.dart';

enum IntegrationType {
  bugBountyPlatform,
  osintTool,
  other,
}

@freezed
class Integration with _$Integration {
  const factory Integration({
    required String id,
    required String name,
    required IntegrationType type,
    required bool isConnected,
    required DateTime connectedAt,
    String? description,
    String? iconUrl,
    Map<String, dynamic>? metadata,
  }) = _Integration;

  factory Integration.fromJson(Map<String, dynamic> json) =>
      _$IntegrationFromJson(json);
}

extension IntegrationExtension on Integration {
  IconData get icon {
    switch (id) {
      case 'hackerone':
        return Icons.security;
      case 'bugcrowd':
        return Icons.bug_report;
      case 'intigriti':
        return Icons.shield;
      case 'shodan':
        return Icons.search;
      case 'virustotal':
        return Icons.virus;
      default:
        return Icons.link;
    }
  }

  Color get color {
    switch (id) {
      case 'hackerone':
        return Colors.orange;
      case 'bugcrowd':
        return Colors.purple;
      case 'intigriti':
        return Colors.blue;
      case 'shodan':
        return Colors.green;
      case 'virustotal':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}

// Импорты
import 'package:flutter/material.dart';

