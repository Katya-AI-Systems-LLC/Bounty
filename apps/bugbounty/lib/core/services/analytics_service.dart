import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:fl_chart/fl_chart.dart';
import '../utils/result.dart';
import '../cache/cache_manager.dart';
import '../../features/analytics/presentation/models/analytics_data.dart';

/// Продвинутый сервис аналитики
class AnalyticsService {
  final CacheManager _cacheManager;
  final List<Map<String, dynamic>> _eventQueue = [];
  Timer? _flushTimer;
  bool _isInitialized = false;

  AnalyticsService({
    required CacheManager cacheManager,
  }) : _cacheManager = cacheManager;

  /// Инициализация сервиса
  Future<void> initialize() async {
    if (_isInitialized) return;

    // Загрузить очередь событий из кэша
    final cachedQueue = await _cacheManager.get<List<Map<String, dynamic>>>('analytics_queue');
    if (cachedQueue != null) {
      _eventQueue.addAll(cachedQueue);
    }

    // Настроить автоматическую отправку каждые 30 секунд
    _flushTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      flushEvents();
    });

    _isInitialized = true;
  }

  /// Отслеживание события
  Future<void> trackEvent({
    required String eventName,
    Map<String, dynamic>? parameters,
    Map<String, String>? userProperties,
  }) async {
    final event = {
      'event_name': eventName,
      'parameters': parameters ?? {},
      'user_properties': userProperties ?? {},
      'timestamp': DateTime.now().toIso8601String(),
      'platform': defaultTargetPlatform.name,
    };

    _eventQueue.add(event);
    await _saveQueueToCache();
  }

  /// Отслеживание производительности
  Future<void> trackPerformance({
    required String metricName,
    required Duration duration,
    Map<String, dynamic>? metadata,
  }) async {
    await trackEvent(
      eventName: 'performance_metric',
      parameters: {
        'metric_name': metricName,
        'duration_ms': duration.inMilliseconds,
        ...?metadata,
      },
    );
  }

  /// Отслеживание конверсии
  Future<void> trackConversion({
    required String conversionType,
    required double value,
    Map<String, dynamic>? metadata,
  }) async {
    await trackEvent(
      eventName: 'conversion',
      parameters: {
        'conversion_type': conversionType,
        'value': value,
        ...?metadata,
      },
    );
  }

  /// Отправка всех событий
  Future<void> flushEvents() async {
    if (_eventQueue.isEmpty) return;

    final eventsToFlush = List<Map<String, dynamic>>.from(_eventQueue);
    _eventQueue.clear();

    try {
      // Здесь должна быть отправка на сервер
      // await _sendEventsToServer(eventsToFlush);

      // Пока просто сохраняем в кэш
      await _cacheManager.set('analytics_events', eventsToFlush);
    } catch (e) {
      // В случае ошибки возвращаем события в очередь
      _eventQueue.insertAll(0, eventsToFlush);
    }

    await _saveQueueToCache();
  }

  /// Сохранение очереди в кэш
  Future<void> _saveQueueToCache() async {
    await _cacheManager.set('analytics_queue', _eventQueue);
  }

  /// Получение аналитики
  Future<AnalyticsData> getAnalytics({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    // Загрузить события из кэша
    final events = await _cacheManager.get<List<Map<String, dynamic>>>('analytics_events') ?? [];

    // Фильтровать по датам
    final filteredEvents = events.where((event) {
      final timestamp = DateTime.tryParse(event['timestamp'] ?? '');
      if (timestamp == null) return false;

      if (startDate != null && timestamp.isBefore(startDate)) return false;
      if (endDate != null && timestamp.isAfter(endDate)) return false;

      return true;
    }).toList();

    // Вычислить метрики
    final totalReports = filteredEvents
        .where((e) => e['event_name'] == 'report_created')
        .length;

    final totalBounty = filteredEvents
        .where((e) => e['event_name'] == 'bounty_awarded')
        .fold<double>(0.0, (sum, e) => sum + (e['parameters']?['amount'] ?? 0.0));

    final responseTimes = filteredEvents
        .where((e) => e['event_name'] == 'report_response')
        .map((e) => e['parameters']?['response_time_hours'] ?? 0.0)
        .where((t) => t > 0)
        .toList();

    final avgResponseTime = responseTimes.isEmpty
        ? 0.0
        : responseTimes.reduce((a, b) => a + b) / responseTimes.length;

    final successfulReports = filteredEvents
        .where((e) => e['event_name'] == 'report_resolved')
        .length;

    final successRate = totalReports > 0
        ? successfulReports / totalReports
        : 0.0;

    // Генерация данных для графика
    final reportsOverTime = _generateReportsOverTime(filteredEvents, startDate, endDate);

    // Распределение по severity
    final severityDistribution = <String, int>{};
    for (final event in filteredEvents) {
      if (event['event_name'] == 'report_created') {
        final severity = event['parameters']?['severity']?.toString().toLowerCase() ?? 'unknown';
        severityDistribution[severity] = (severityDistribution[severity] ?? 0) + 1;
      }
    }

    return AnalyticsData(
      totalReports: totalReports,
      totalBounty: totalBounty,
      avgResponseTime: avgResponseTime,
      successRate: successRate,
      reportsOverTime: reportsOverTime,
      severityDistribution: severityDistribution,
      startDate: startDate,
      endDate: endDate,
    );
  }

  List<FlSpot> _generateReportsOverTime(
    List<Map<String, dynamic>> events,
    DateTime? startDate,
    DateTime? endDate,
  ) {
    final now = endDate ?? DateTime.now();
    final start = startDate ?? now.subtract(const Duration(days: 30));
    final days = now.difference(start).inDays;

    final dailyReports = <int, int>{};
    for (int i = 0; i < days; i++) {
      dailyReports[i] = 0;
    }

    for (final event in events) {
      if (event['event_name'] == 'report_created') {
        final timestamp = DateTime.tryParse(event['timestamp'] ?? '');
        if (timestamp != null) {
          final dayIndex = timestamp.difference(start).inDays;
          if (dayIndex >= 0 && dayIndex < days) {
            dailyReports[dayIndex] = (dailyReports[dayIndex] ?? 0) + 1;
          }
        }
      }
    }

    return dailyReports.entries
        .map((e) => FlSpot(e.key.toDouble(), e.value.toDouble()))
        .toList();
  }

  /// Очистка данных
  Future<void> clearData() async {
    _eventQueue.clear();
    await _cacheManager.delete('analytics_queue');
    await _cacheManager.delete('analytics_events');
  }

  /// Закрытие сервиса
  void dispose() {
    _flushTimer?.cancel();
    flushEvents();
  }
}

final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  final cacheManager = ref.watch(programsCacheProvider);
  return AnalyticsService(cacheManager: cacheManager);
});
