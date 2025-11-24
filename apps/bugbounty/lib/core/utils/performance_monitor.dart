import 'dart:async';

/// Монитор производительности для отслеживания времени выполнения операций
class PerformanceMonitor {
  static final Map<String, Stopwatch> _stopwatches = {};
  static final Map<String, List<Duration>> _measurements = {};

  /// Начать измерение
  static void start(String operation) {
    _stopwatches[operation] = Stopwatch()..start();
  }

  /// Остановить измерение
  static Duration? stop(String operation) {
    final stopwatch = _stopwatches.remove(operation);
    if (stopwatch == null) return null;

    stopwatch.stop();
    final duration = stopwatch.elapsed;

    _measurements.putIfAbsent(operation, () => []).add(duration);
    return duration;
  }

  /// Получить среднее время выполнения операции
  static Duration? getAverageTime(String operation) {
    final measurements = _measurements[operation];
    if (measurements == null || measurements.isEmpty) return null;

    final total = measurements.fold<int>(
      0,
      (sum, duration) => sum + duration.inMicroseconds,
    );
    return Duration(microseconds: total ~/ measurements.length);
  }

  /// Получить все измерения для операции
  static List<Duration>? getMeasurements(String operation) {
    return _measurements[operation];
  }

  /// Очистить все измерения
  static void clear() {
    _stopwatches.clear();
    _measurements.clear();
  }

  /// Очистить измерения для конкретной операции
  static void clearOperation(String operation) {
    _stopwatches.remove(operation);
    _measurements.remove(operation);
  }

  /// Получить статистику по всем операциям
  static Map<String, Duration> getStatistics() {
    final stats = <String, Duration>{};
    for (final entry in _measurements.entries) {
      final average = getAverageTime(entry.key);
      if (average != null) {
        stats[entry.key] = average;
      }
    }
    return stats;
  }
}

/// Расширение для измерения производительности функций
extension PerformanceExtension<T> on Future<T> {
  /// Измерить время выполнения Future
  Future<T> measure(String operation) async {
    PerformanceMonitor.start(operation);
    try {
      final result = await this;
      PerformanceMonitor.stop(operation);
      return result;
    } catch (e) {
      PerformanceMonitor.stop(operation);
      rethrow;
    }
  }
}

