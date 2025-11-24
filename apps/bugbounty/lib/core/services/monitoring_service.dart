import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import '../utils/result.dart';
import '../cache/cache_manager.dart';

/// Продвинутый сервис мониторинга
class MonitoringService {
  final CacheManager _cacheManager;
  Timer? _healthCheckTimer;
  final Map<String, dynamic> _metrics = {};
  final List<Map<String, dynamic>> _logs = [];
  bool _isInitialized = false;

  MonitoringService({
    required CacheManager cacheManager,
  }) : _cacheManager = cacheManager;

  /// Инициализация сервиса
  Future<void> initialize() async {
    if (_isInitialized) return;

    // Настроить периодическую проверку здоровья
    _healthCheckTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      performHealthCheck();
    });

    // Загрузить метрики из кэша
    final cachedMetrics = await _cacheManager.get<Map<String, dynamic>>('monitoring_metrics');
    if (cachedMetrics != null) {
      _metrics.addAll(cachedMetrics);
    }

    _isInitialized = true;
  }

  /// Регистрация метрики
  void recordMetric({
    required String name,
    required double value,
    Map<String, String>? tags,
    DateTime? timestamp,
  }) {
    final metric = {
      'name': name,
      'value': value,
      'tags': tags ?? {},
      'timestamp': (timestamp ?? DateTime.now()).toIso8601String(),
    };

    if (!_metrics.containsKey(name)) {
      _metrics[name] = [];
    }
    (_metrics[name] as List).add(metric);

    // Сохранить в кэш
    _saveMetrics();
  }

  /// Увеличение счетчика
  void incrementCounter({
    required String name,
    int value = 1,
    Map<String, String>? tags,
  }) {
    recordMetric(
      name: 'counter.$name',
      value: value.toDouble(),
      tags: tags,
    );
  }

  /// Измерение времени выполнения
  Future<T> measureExecutionTime<T>({
    required String operationName,
    required Future<T> Function() operation,
    Map<String, String>? tags,
  }) async {
    final stopwatch = Stopwatch()..start();
    try {
      final result = await operation();
      stopwatch.stop();
      
      recordMetric(
        name: 'execution_time.$operationName',
        value: stopwatch.elapsedMilliseconds.toDouble(),
        tags: tags,
      );
      
      return result;
    } catch (e) {
      stopwatch.stop();
      recordMetric(
        name: 'execution_time.$operationName',
        value: stopwatch.elapsedMilliseconds.toDouble(),
        tags: {...?tags, 'error': 'true'},
      );
      rethrow;
    }
  }

  /// Измерение размера данных
  void recordDataSize({
    required String name,
    required int bytes,
    Map<String, String>? tags,
  }) {
    recordMetric(
      name: 'data_size.$name',
      value: bytes.toDouble(),
      tags: tags,
    );
  }

  /// Логирование события
  void log({
    required String level,
    required String message,
    Map<String, dynamic>? context,
    StackTrace? stackTrace,
  }) {
    final logEntry = {
      'level': level,
      'message': message,
      'context': context ?? {},
      if (stackTrace != null) 'stack_trace': stackTrace.toString(),
      'timestamp': DateTime.now().toIso8601String(),
    };

    _logs.add(logEntry);

    // Ограничить размер логов
    if (_logs.length > 1000) {
      _logs.removeRange(0, _logs.length - 1000);
    }

    // Вывести в консоль в режиме отладки
    if (kDebugMode) {
      print('[$level] $message');
      if (context != null) {
        print('Context: $context');
      }
    }
  }

  /// Логирование информации
  void logInfo(String message, {Map<String, dynamic>? context}) {
    log(level: 'INFO', message: message, context: context);
  }

  /// Логирование предупреждения
  void logWarning(String message, {Map<String, dynamic>? context}) {
    log(level: 'WARNING', message: message, context: context);
  }

  /// Логирование ошибки
  void logError(
    String message, {
    Map<String, dynamic>? context,
    StackTrace? stackTrace,
  }) {
    log(
      level: 'ERROR',
      message: message,
      context: context,
      stackTrace: stackTrace,
    );
  }

  /// Проверка здоровья системы
  Future<Map<String, dynamic>> performHealthCheck() async {
    final health = <String, dynamic>{
      'status': 'healthy',
      'timestamp': DateTime.now().toIso8601String(),
      'checks': <String, dynamic>{},
    };

    // Проверка памяти
    try {
      final memoryInfo = await _getMemoryInfo();
      health['checks']['memory'] = memoryInfo;
    } catch (e) {
      health['checks']['memory'] = {'status': 'error', 'error': e.toString()};
    }

    // Проверка дискового пространства
    try {
      final diskInfo = await _getDiskInfo();
      health['checks']['disk'] = diskInfo;
    } catch (e) {
      health['checks']['disk'] = {'status': 'error', 'error': e.toString()};
    }

    // Проверка сети
    try {
      final networkInfo = await _getNetworkInfo();
      health['checks']['network'] = networkInfo;
    } catch (e) {
      health['checks']['network'] = {'status': 'error', 'error': e.toString()};
    }

    // Определить общий статус
    final checks = health['checks'] as Map<String, dynamic>;
    final hasErrors = checks.values.any((check) => 
      check is Map && check['status'] == 'error'
    );
    
    if (hasErrors) {
      health['status'] = 'degraded';
    }

    // Сохранить результат проверки
    recordMetric(
      name: 'health_check.status',
      value: health['status'] == 'healthy' ? 1.0 : 0.0,
    );

    return health;
  }

  /// Получить информацию о памяти
  Future<Map<String, dynamic>> _getMemoryInfo() async {
    // Это упрощенная версия, в реальном приложении нужно использовать
    // платформо-специфичные API
    return {
      'status': 'ok',
      'available': 'unknown',
      'used': 'unknown',
    };
  }

  /// Получить информацию о диске
  Future<Map<String, dynamic>> _getDiskInfo() async {
    try {
      // Попытка получить информацию о диске
      // Это зависит от платформы
      return {
        'status': 'ok',
        'available': 'unknown',
        'used': 'unknown',
      };
    } catch (e) {
      return {
        'status': 'error',
        'error': e.toString(),
      };
    }
  }

  /// Получить информацию о сети
  Future<Map<String, dynamic>> _getNetworkInfo() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return {
        'status': result.isNotEmpty ? 'ok' : 'error',
        'connected': result.isNotEmpty,
      };
    } catch (e) {
      return {
        'status': 'error',
        'connected': false,
        'error': e.toString(),
      };
    }
  }

  /// Получить все метрики
  Map<String, dynamic> getMetrics() {
    return Map<String, dynamic>.from(_metrics);
  }

  /// Получить логи
  List<Map<String, dynamic>> getLogs({int? limit}) {
    if (limit != null) {
      return _logs.reversed.take(limit).toList();
    }
    return List<Map<String, dynamic>>.from(_logs.reversed);
  }

  /// Сохранение метрик
  Future<void> _saveMetrics() async {
    await _cacheManager.set('monitoring_metrics', _metrics);
  }

  /// Очистка ресурсов
  void dispose() {
    _healthCheckTimer?.cancel();
    _saveMetrics();
  }
}

