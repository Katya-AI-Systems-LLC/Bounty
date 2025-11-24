import 'dart:async';

/// Метрика для сбора данных
class Metric {
  final String name;
  final dynamic value;
  final DateTime timestamp;
  final Map<String, dynamic>? tags;

  Metric({
    required this.name,
    required this.value,
    DateTime? timestamp,
    this.tags,
  }) : timestamp = timestamp ?? DateTime.now();
}

/// Сборщик метрик
class MetricsCollector {
  static final MetricsCollector _instance = MetricsCollector._internal();
  factory MetricsCollector() => _instance;
  MetricsCollector._internal();

  final List<Metric> _metrics = [];
  final int _maxMetrics = 1000;

  /// Записать метрику
  void record(String name, dynamic value, {Map<String, dynamic>? tags}) {
    _metrics.add(Metric(name: name, value: value, tags: tags));

    // Ограничить размер списка
    if (_metrics.length > _maxMetrics) {
      _metrics.removeAt(0);
    }
  }

  /// Увеличить счетчик
  void increment(String name, {int amount = 1, Map<String, dynamic>? tags}) {
    record(name, amount, tags: tags);
  }

  /// Записать время выполнения
  void recordDuration(String name, Duration duration, {Map<String, dynamic>? tags}) {
    record(name, duration.inMilliseconds, tags: tags);
  }

  /// Получить все метрики
  List<Metric> getMetrics() => List.unmodifiable(_metrics);

  /// Получить метрики по имени
  List<Metric> getMetricsByName(String name) {
    return _metrics.where((m) => m.name == name).toList();
  }

  /// Очистить метрики
  void clear() {
    _metrics.clear();
  }

  /// Получить статистику по метрике
  Map<String, dynamic> getStatistics(String name) {
    final metrics = getMetricsByName(name);
    if (metrics.isEmpty) {
      return {'count': 0};
    }

    final values = metrics.map((m) {
      if (m.value is num) {
        return (m.value as num).toDouble();
      }
      return 0.0;
    }).toList();

    if (values.isEmpty) {
      return {'count': metrics.length};
    }

    values.sort();
    final sum = values.fold<double>(0, (a, b) => a + b);
    final avg = sum / values.length;
    final min = values.first;
    final max = values.last;
    final median = values[values.length ~/ 2];

    return {
      'count': metrics.length,
      'sum': sum,
      'avg': avg,
      'min': min,
      'max': max,
      'median': median,
    };
  }
}

