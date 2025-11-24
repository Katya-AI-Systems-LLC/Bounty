import 'dart:async';
import 'dart:collection';
import 'package:dio/dio.dart';
import '../cache/cache_manager.dart';
import '../network/network_info.dart';

/// Оптимизатор сетевых запросов
class NetworkOptimizer {
  final Dio _dio;
  final CacheManager _cacheManager;
  final NetworkInfo _networkInfo;
  final Map<String, RequestCache> _requestCache = {};
  Timer? _cleanupTimer;

  NetworkOptimizer({
    required Dio dio,
    required CacheManager cacheManager,
    required NetworkInfo networkInfo,
  })  : _dio = dio,
        _cacheManager = cacheManager,
        _networkInfo = networkInfo;

  /// Инициализация оптимизатора
  Future<void> initialize() {
    // Настроить периодическую очистку кэша запросов
    _cleanupTimer = Timer.periodic(const Duration(minutes: 15), (_) {
      cleanupRequestCache();
    });
    return Future.value();
  }

  /// Оптимизированный GET запрос
  Future<Response> optimizedGet(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    Duration? cacheDuration,
    bool forceRefresh = false,
  }) async {
    final cacheKey = _getCacheKey('GET', path, queryParameters);

    // Проверить кэш
    if (!forceRefresh) {
      final cached = _requestCache[cacheKey];
      if (cached != null && !cached.isExpired) {
        return cached.response;
      }
    }

    // Выполнить запрос
    final response = await _dio.get(
      path,
      queryParameters: queryParameters,
      options: options,
    );

    // Сохранить в кэш
    if (cacheDuration != null) {
      _requestCache[cacheKey] = RequestCache(
        response: response,
        expiresAt: DateTime.now().add(cacheDuration),
      );
    }

    return response;
  }

  /// Пакетная обработка запросов
  Future<List<Response>> batchRequests(
    List<Future<Response> Function()> requests, {
    int maxConcurrent = 5,
  }) async {
    final results = <Response>[];
    final queue = Queue<Future<Response> Function()>.from(requests);
    final active = <Future<Response>>{};

    while (queue.isNotEmpty || active.isNotEmpty) {
      // Запустить новые запросы до лимита
      while (active.length < maxConcurrent && queue.isNotEmpty) {
        final request = queue.removeFirst();
        final future = request();
        active.add(future);
      }

      // Дождаться завершения одного запроса
      if (active.isNotEmpty) {
        final completed = await Future.any(active);
        active.remove(completed);
        results.add(await completed);
      }
    }

    return results;
  }

  /// Очистка кэша запросов
  void cleanupRequestCache() {
    final now = DateTime.now();
    final expiredKeys = _requestCache.entries
        .where((e) => e.value.isExpired)
        .map((e) => e.key)
        .toList();

    for (final key in expiredKeys) {
      _requestCache.remove(key);
    }
  }

  /// Инвалидировать кэш для пути
  void invalidateCache(String path) {
    final keys = _requestCache.keys
        .where((key) => key.contains(path))
        .toList();

    for (final key in keys) {
      _requestCache.remove(key);
    }
  }

  /// Получить ключ кэша
  String _getCacheKey(String method, String path, Map<String, dynamic>? queryParameters) {
    final query = queryParameters?.entries
        .map((e) => '${e.key}=${e.value}')
        .join('&') ?? '';
    return '${method}_$path${query.isNotEmpty ? '?$query' : ''}';
  }

  /// Получить статистику сети
  Map<String, dynamic> getNetworkStats() {
    return {
      'cached_requests': _requestCache.length,
      'is_connected': _networkInfo.isConnected,
    };
  }

  /// Очистка ресурсов
  void dispose() {
    _cleanupTimer?.cancel();
    _requestCache.clear();
  }
}

/// Кэш запроса
class RequestCache {
  final Response response;
  final DateTime expiresAt;

  RequestCache({
    required this.response,
    required this.expiresAt,
  });

  bool get isExpired => DateTime.now().isAfter(expiresAt);
}

