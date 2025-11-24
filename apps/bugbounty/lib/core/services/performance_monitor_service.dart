import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

/// Сервис мониторинга производительности
class PerformanceMonitorService {
  static final PerformanceMonitorService _instance =
      PerformanceMonitorService._internal();
  factory PerformanceMonitorService() => _instance;
  PerformanceMonitorService._internal();

  final List<PerformanceMetric> _metrics = [];
  Timer? _fpsTimer;
  int _frameCount = 0;
  DateTime? _lastFrameTime;

  /// Начать мониторинг FPS
  void startFpsMonitoring() {
    _fpsTimer?.cancel();
    _frameCount = 0;
    _lastFrameTime = DateTime.now();

    SchedulerBinding.instance.addPostFrameCallback(_onFrame);

    _fpsTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      if (_lastFrameTime != null) {
        final duration = now.difference(_lastFrameTime!);
        final fps = _frameCount / duration.inSeconds;
        _addMetric(PerformanceMetric(
          type: MetricType.fps,
          value: fps,
          timestamp: now,
        ));
        _frameCount = 0;
      }
      _lastFrameTime = now;
    });
  }

  void _onFrame(Duration timestamp) {
    _frameCount++;
    SchedulerBinding.instance.addPostFrameCallback(_onFrame);
  }

  /// Остановить мониторинг FPS
  void stopFpsMonitoring() {
    _fpsTimer?.cancel();
    _fpsTimer = null;
  }

  /// Измерить время выполнения функции
  Future<T> measureExecution<T>(
    Future<T> Function() function,
    String name,
  ) async {
    final stopwatch = Stopwatch()..start();
    try {
      final result = await function();
      stopwatch.stop();
      _addMetric(PerformanceMetric(
        type: MetricType.executionTime,
        name: name,
        value: stopwatch.elapsedMilliseconds.toDouble(),
        timestamp: DateTime.now(),
      ));
      return result;
    } catch (e) {
      stopwatch.stop();
      _addMetric(PerformanceMetric(
        type: MetricType.executionTime,
        name: name,
        value: stopwatch.elapsedMilliseconds.toDouble(),
        timestamp: DateTime.now(),
        error: e.toString(),
      ));
      rethrow;
    }
  }

  /// Измерить время выполнения синхронной функции
  T measureExecutionSync<T>(
    T Function() function,
    String name,
  ) {
    final stopwatch = Stopwatch()..start();
    try {
      final result = function();
      stopwatch.stop();
      _addMetric(PerformanceMetric(
        type: MetricType.executionTime,
        name: name,
        value: stopwatch.elapsedMilliseconds.toDouble(),
        timestamp: DateTime.now(),
      ));
      return result;
    } catch (e) {
      stopwatch.stop();
      _addMetric(PerformanceMetric(
        type: MetricType.executionTime,
        name: name,
        value: stopwatch.elapsedMilliseconds.toDouble(),
        timestamp: DateTime.now(),
        error: e.toString(),
      ));
      rethrow;
    }
  }

  /// Добавить метрику
  void _addMetric(PerformanceMetric metric) {
    _metrics.add(metric);
    if (_metrics.length > 1000) {
      _metrics.removeAt(0);
    }
  }

  /// Получить метрики
  List<PerformanceMetric> getMetrics({
    MetricType? type,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    var filtered = _metrics;

    if (type != null) {
      filtered = filtered.where((m) => m.type == type).toList();
    }

    if (startDate != null) {
      filtered = filtered.where((m) => m.timestamp.isAfter(startDate)).toList();
    }

    if (endDate != null) {
      filtered = filtered.where((m) => m.timestamp.isBefore(endDate)).toList();
    }

    return filtered;
  }

  /// Получить средний FPS
  double getAverageFps({Duration? duration}) {
    final fpsMetrics = getMetrics(type: MetricType.fps);
    if (fpsMetrics.isEmpty) return 0;

    var filtered = fpsMetrics;
    if (duration != null) {
      final cutoff = DateTime.now().subtract(duration);
      filtered = filtered.where((m) => m.timestamp.isAfter(cutoff)).toList();
    }

    if (filtered.isEmpty) return 0;

    final sum = filtered.map((m) => m.value).reduce((a, b) => a + b);
    return sum / filtered.length;
  }

  /// Очистить метрики
  void clearMetrics() {
    _metrics.clear();
  }

  /// Очистить ресурсы
  void dispose() {
    stopFpsMonitoring();
    clearMetrics();
  }
}

enum MetricType {
  fps,
  executionTime,
  memory,
  network,
}

class PerformanceMetric {
  final MetricType type;
  final String? name;
  final double value;
  final DateTime timestamp;
  final String? error;

  PerformanceMetric({
    required this.type,
    this.name,
    required this.value,
    required this.timestamp,
    this.error,
  });
}

