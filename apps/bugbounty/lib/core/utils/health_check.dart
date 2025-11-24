import 'dart:async';

/// Результат проверки здоровья
enum HealthStatus {
  healthy,
  degraded,
  unhealthy,
}

class HealthCheckResult {
  final HealthStatus status;
  final String message;
  final Map<String, dynamic>? details;
  final DateTime timestamp;

  HealthCheckResult({
    required this.status,
    required this.message,
    this.details,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}

/// Проверка здоровья системы
abstract class HealthCheck {
  Future<HealthCheckResult> check();
}

/// Менеджер проверок здоровья
class HealthCheckManager {
  final List<HealthCheck> _checks = [];
  final Duration timeout;

  HealthCheckManager({this.timeout = const Duration(seconds: 5)});

  void addCheck(HealthCheck check) {
    _checks.add(check);
  }

  Future<Map<String, HealthCheckResult>> runAllChecks() async {
    final results = <String, HealthCheckResult>{};

    for (final check in _checks) {
      try {
        final result = await check.check().timeout(timeout);
        results[check.runtimeType.toString()] = result;
      } catch (e) {
        results[check.runtimeType.toString()] = HealthCheckResult(
          status: HealthStatus.unhealthy,
          message: 'Check failed: $e',
        );
      }
    }

    return results;
  }

  Future<HealthStatus> getOverallStatus() async {
    final results = await runAllChecks();
    
    if (results.values.every((r) => r.status == HealthStatus.healthy)) {
      return HealthStatus.healthy;
    }
    
    if (results.values.any((r) => r.status == HealthStatus.unhealthy)) {
      return HealthStatus.unhealthy;
    }
    
    return HealthStatus.degraded;
  }
}
