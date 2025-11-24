import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../utils/result.dart';
import '../network/network_info.dart';
import '../cache/cache_manager.dart';
import '../error/error_handler.dart';

// Импорт функций success и failure
import '../utils/result.dart' show success, failure;

/// Продвинутый API клиент с поддержкой кэширования и обработки ошибок
abstract class ApiClient {
  final Dio _dio;
  final NetworkInfo _networkInfo;
  final CacheManager _cacheManager;
  final ErrorHandler _errorHandler;

  ApiClient({
    required Dio dio,
    required NetworkInfo networkInfo,
    required CacheManager cacheManager,
    required ErrorHandler errorHandler,
  })  : _dio = dio,
        _networkInfo = networkInfo,
        _cacheManager = cacheManager,
        _errorHandler = errorHandler;

  /// Выполнить GET запрос
  Future<Result<T>> get<T>({
    required String path,
    Map<String, dynamic>? queryParameters,
    Options? options,
    bool useCache = false,
    Duration? cacheDuration,
  }) async {
    if (!await _networkInfo.isConnected && !useCache) {
      return failure('No internet connection');
    }

    final cacheKey = _getCacheKey('GET', path, queryParameters);

    if (useCache) {
      final cached = await _cacheManager.get<T>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );

      final data = _parseResponse<T>(response.data);

      if (useCache && cacheDuration != null) {
        await _cacheManager.set(cacheKey, data, duration: cacheDuration);
      }

      return success(data);
    } catch (e) {
      final error = _errorHandler.handleError(e);
      return failure(error.message);
    }
  }

  /// Выполнить POST запрос
  Future<Result<T>> post<T>({
    required String path,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );

      final result = _parseResponse<T>(response.data);
      return success(result);
    } catch (e) {
      final error = _errorHandler.handleError(e);
      return failure(error.message);
    }
  }

  /// Выполнить PUT запрос
  Future<Result<T>> put<T>({
    required String path,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    try {
      final response = await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );

      final result = _parseResponse<T>(response.data);
      return success(result);
    } catch (e) {
      final error = _errorHandler.handleError(e);
      return failure(error.message);
    }
  }

  /// Выполнить DELETE запрос
  Future<Result<T>> delete<T>({
    required String path,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    try {
      final response = await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );

      final result = _parseResponse<T>(response.data);
      return success(result);
    } catch (e) {
      final error = _errorHandler.handleError(e);
      return failure(error.message);
    }
  }

  /// Выполнить PATCH запрос
  Future<Result<T>> patch<T>({
    required String path,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    try {
      final response = await _dio.patch(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );

      final result = _parseResponse<T>(response.data);
      return success(result);
    } catch (e) {
      final error = _errorHandler.handleError(e);
      return failure(error.message);
    }
  }

  /// Инвалидировать кэш для пути
  Future<void> invalidateCache(String path) async {
    final cacheKey = _getCacheKey('GET', path, null);
    await _cacheManager.remove(cacheKey);
  }

  /// Получить ключ кэша
  String _getCacheKey(String method, String path, Map<String, dynamic>? queryParameters) {
    final query = queryParameters?.entries
        .map((e) => '${e.key}=${e.value}')
        .join('&') ?? '';
    return '${method}_$path${query.isNotEmpty ? '?$query' : ''}';
  }

  /// Парсинг ответа
  T _parseResponse<T>(dynamic data) {
    // Здесь должна быть логика парсинга в зависимости от типа T
    return data as T;
  }
}

