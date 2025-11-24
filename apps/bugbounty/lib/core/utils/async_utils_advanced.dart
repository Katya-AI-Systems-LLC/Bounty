import 'dart:async';

/// Расширенные утилиты для работы с асинхронными операциями
class AsyncUtilsAdvanced {
  /// Выполнить с таймаутом
  static Future<T> withTimeout<T>(
    Future<T> future,
    Duration timeout, {
    T Function()? onTimeout,
  }) async {
    try {
      return await future.timeout(timeout);
    } on TimeoutException {
      if (onTimeout != null) {
        return onTimeout();
      }
      rethrow;
    }
  }

  /// Выполнить с повторными попытками
  static Future<T> retry<T>(
    Future<T> Function() operation, {
    int maxAttempts = 3,
    Duration delay = const Duration(seconds: 1),
    bool Function(dynamic error)? retryIf,
  }) async {
    int attempts = 0;
    while (attempts < maxAttempts) {
      try {
        return await operation();
      } catch (e) {
        attempts++;
        if (attempts >= maxAttempts) {
          rethrow;
        }
        if (retryIf != null && !retryIf(e)) {
          rethrow;
        }
        await Future.delayed(delay);
      }
    }
    throw Exception('Max attempts reached');
  }

  /// Выполнить с задержкой
  static Future<T> delay<T>(Future<T> future, Duration delay) async {
    await Future.delayed(delay);
    return await future;
  }

  /// Выполнить параллельно с ограничением
  static Future<List<T>> parallelLimit<T>(
    List<Future<T> Function()> operations, {
    int limit = 5,
  }) async {
    final results = <T>[];
    final queue = List<Future<T> Function()>.from(operations);

    while (queue.isNotEmpty) {
      final batch = queue.take(limit).toList();
      queue.removeRange(0, batch.length);

      final batchResults = await Future.wait(
        batch.map((op) => op()),
      );
      results.addAll(batchResults);
    }

    return results;
  }

  /// Выполнить последовательно
  static Future<List<T>> sequential<T>(
    List<Future<T> Function()> operations,
  ) async {
    final results = <T>[];
    for (final operation in operations) {
      results.add(await operation());
    }
    return results;
  }

  /// Выполнить с debounce
  static Future<T> debounce<T>(
    Future<T> Function() operation,
    Duration delay,
  ) async {
    await Future.delayed(delay);
    return await operation();
  }

  /// Выполнить с throttle
  static Future<T?> throttle<T>(
    Future<T> Function() operation,
    Duration duration,
  ) async {
    final now = DateTime.now();
    if (_lastThrottleCall != null &&
        now.difference(_lastThrottleCall!) < duration) {
      return null;
    }
    _lastThrottleCall = now;
    return await operation();
  }

  static DateTime? _lastThrottleCall;

  /// Ожидать выполнения условия
  static Future<void> waitUntil(
    bool Function() condition, {
    Duration checkInterval = const Duration(milliseconds: 100),
    Duration timeout = const Duration(seconds: 5),
  }) async {
    final startTime = DateTime.now();
    while (!condition()) {
      if (DateTime.now().difference(startTime) > timeout) {
        throw TimeoutException('Condition not met within timeout');
      }
      await Future.delayed(checkInterval);
    }
  }

  /// Выполнить с обработкой ошибок
  static Future<T?> tryCatch<T>(
    Future<T> Function() operation, {
    T? Function(dynamic error)? onError,
  }) async {
    try {
      return await operation();
    } catch (e) {
      if (onError != null) {
        return onError(e);
      }
      return null;
    }
  }

  /// Выполнить несколько операций и получить первую успешную
  static Future<T?> firstSuccess<T>(
    List<Future<T> Function()> operations,
  ) async {
    for (final operation in operations) {
      try {
        return await operation();
      } catch (e) {
        continue;
      }
    }
    return null;
  }

  /// Выполнить несколько операций и получить все успешные
  static Future<List<T>> allSuccess<T>(
    List<Future<T> Function()> operations,
  ) async {
    final results = <T>[];
    for (final operation in operations) {
      try {
        results.add(await operation());
      } catch (e) {
        continue;
      }
    }
    return results;
  }

  /// Преобразовать Stream в Future
  static Future<List<T>> streamToFuture<T>(Stream<T> stream) async {
    final results = <T>[];
    await for (final value in stream) {
      results.add(value);
    }
    return results;
  }

  /// Создать Stream из списка
  static Stream<T> listToStream<T>(List<T> list) async* {
    for (final item in list) {
      yield item;
    }
  }

  /// Объединить несколько Stream
  static Stream<T> mergeStreams<T>(List<Stream<T>> streams) {
    return Stream.fromIterable(streams).asyncExpand((stream) => stream);
  }

  /// Выполнить с прогрессом
  static Future<T> withProgress<T>(
    Future<T> Function(void Function(double) onProgress) operation,
    void Function(double) onProgress,
  ) async {
    return await operation(onProgress);
  }

  /// Кэшировать результат Future
  static Future<T> cache<T>(
    Future<T> Function() operation,
    Duration cacheDuration,
  ) async {
    final now = DateTime.now();
    if (_cacheData != null &&
        _cacheKey == operation &&
        now.difference(_cacheTime!) < cacheDuration) {
      return _cacheData as T;
    }

    final result = await operation();
    _cacheData = result;
    _cacheKey = operation;
    _cacheTime = now;
    return result;
  }

  static dynamic _cacheData;
  static dynamic _cacheKey;
  static DateTime? _cacheTime;
}

