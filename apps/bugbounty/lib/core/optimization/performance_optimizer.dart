import 'dart:async';
import 'package:flutter/foundation.dart';
import '../utils/result.dart';
import '../cache/cache_manager.dart';

/// Продвинутый оптимизатор производительности
class PerformanceOptimizer {
  final CacheManager _cacheManager;
  final Map<String, PerformanceMetric> _metrics = {};
  Timer? _optimizationTimer;
  bool _isOptimizing = false;

  PerformanceOptimizer({
    required CacheManager cacheManager,
  }) : _cacheManager = cacheManager;

  /// Инициализация оптимизатора
  Future<void> initialize() {
    // Настроить периодическую оптимизацию
    _optimizationTimer = Timer.periodic(const Duration(minutes: 5), (_) {
      performOptimization();
    });
    return Future.value();
  }

  /// Регистрация метрики производительности
  void registerMetric(String name, PerformanceMetric metric) {
    _metrics[name] = metric;
  }

  /// Измерение времени выполнения операции
  Future<T> measureOperation<T>({
    required String operationName,
    required Future<T> Function() operation,
  }) async {
    final stopwatch = Stopwatch()..start();
    try {
      final result = await operation();
      stopwatch.stop();

      final metric = PerformanceMetric(
        name: operationName,
        duration: stopwatch.elapsed,
        timestamp: DateTime.now(),
      );

      _metrics[operationName] = metric;
      await _saveMetrics();

      return result;
    } catch (e) {
      stopwatch.stop();
      final metric = PerformanceMetric(
        name: operationName,
        duration: stopwatch.elapsed,
        timestamp: DateTime.now(),
        error: e.toString(),
      );

      _metrics[operationName] = metric;
      await _saveMetrics();

      rethrow;
    }
  }

  /// Выполнить оптимизацию
  Future<void> performOptimization() async {
    if (_isOptimizing) return;

    _isOptimizing = true;

    try {
      // Оптимизация кэша
      await _optimizeCache();

      // Оптимизация памяти
      await _optimizeMemory();

      // Анализ метрик
      await _analyzeMetrics();

      // Очистка старых данных
      await _cleanupOldData();
    } finally {
      _isOptimizing = false;
    }
  }

  /// Оптимизация кэша
  Future<void> _optimizeCache() async {
    // Удалить истекшие записи кэша
    // Здесь должна быть логика очистки кэша
  }

  /// Оптимизация памяти
  Future<void> _optimizeMemory() async {
    // Принудительная сборка мусора (если доступно)
    // Очистка неиспользуемых ресурсов
  }

  /// Анализ метрик
  Future<void> _analyzeMetrics() async {
    final slowOperations = _metrics.values
        .where((m) => m.duration.inMilliseconds > 1000)
        .toList();

    if (slowOperations.isNotEmpty) {
      debugPrint('Slow operations detected: ${slowOperations.length}');
      for (final metric in slowOperations) {
        debugPrint('  - ${metric.name}: ${metric.duration.inMilliseconds}ms');
      }
    }
  }

  /// Очистка старых данных
  Future<void> _cleanupOldData() async {
    final now = DateTime.now();
    final oldMetrics = _metrics.entries
        .where((e) => now.difference(e.value.timestamp) > const Duration(days: 7))
        .map((e) => e.key)
        .toList();

    for (final key in oldMetrics) {
      _metrics.remove(key);
    }

    await _saveMetrics();
  }

  /// Получить отчет о производительности
  Map<String, dynamic> getPerformanceReport() {
    if (_metrics.isEmpty) {
      return {'message': 'No metrics available'};
    }

    final durations = _metrics.values.map((m) => m.duration.inMilliseconds).toList();
    final avgDuration = durations.reduce((a, b) => a + b) / durations.length;
    final maxDuration = durations.reduce((a, b) => a > b ? a : b);
    final minDuration = durations.reduce((a, b) => a < b ? a : b);

    return {
      'total_operations': _metrics.length,
      'average_duration_ms': avgDuration,
      'max_duration_ms': maxDuration,
      'min_duration_ms': minDuration,
      'slow_operations': _metrics.values
          .where((m) => m.duration.inMilliseconds > 1000)
          .map((m) => {
                'name': m.name,
                'duration_ms': m.duration.inMilliseconds,
              })
          .toList(),
    };
  }

  /// Сохранение метрик
  Future<void> _saveMetrics() async {
    final metricsData = _metrics.map((key, value) => MapEntry(
          key,
          {
            'name': value.name,
            'duration_ms': value.duration.inMilliseconds,
            'timestamp': value.timestamp.toIso8601String(),
            if (value.error != null) 'error': value.error,
          },
        ));

    await _cacheManager.set('performance_metrics', metricsData);
  }

  /// Загрузка метрик
  Future<void> loadMetrics() async {
    final cached = await _cacheManager.get<Map<String, dynamic>>('performance_metrics');
    if (cached != null) {
      // Восстановить метрики из кэша
    }
  }

  /// Очистка ресурсов
  void dispose() {
    _optimizationTimer?.cancel();
    _metrics.clear();
  }
}

/// Метрика производительности
class PerformanceMetric {
  final String name;
  final Duration duration;
  final DateTime timestamp;
  final String? error;

  PerformanceMetric({
    required this.name,
    required this.duration,
    required this.timestamp,
    this.error,
  });
}

