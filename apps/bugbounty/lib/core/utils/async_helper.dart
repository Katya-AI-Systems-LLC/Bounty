import 'dart:async';

/// Помощник для работы с асинхронными операциями
class AsyncHelper {
  /// Выполнить операции параллельно
  static Future<List<T>> parallel<T>(
    List<Future<T>> operations, {
    int? maxConcurrent,
  }) async {
    if (maxConcurrent == null) {
      return Future.wait(operations);
    }

    final results = <T>[];
    for (int i = 0; i < operations.length; i += maxConcurrent) {
      final batch = operations.sublist(
        i,
        i + maxConcurrent > operations.length
            ? operations.length
            : i + maxConcurrent,
      );
      final batchResults = await Future.wait(batch);
      results.addAll(batchResults);
    }
    return results;
  }

  /// Выполнить операции последовательно
  static Future<List<T>> sequential<T>(List<Future<T>> operations) async {
    final results = <T>[];
    for (final operation in operations) {
      results.add(await operation);
    }
    return results;
  }

  /// Выполнить операцию с таймаутом
  static Future<T> withTimeout<T>(
    Future<T> future,
    Duration timeout, {
    T? defaultValue,
  }) async {
    try {
      return await future.timeout(timeout);
    } on TimeoutException {
      if (defaultValue != null) {
        return defaultValue;
      }
      rethrow;
    }
  }

  /// Выполнить операцию с повторными попытками
  static Future<T> withRetry<T>(
    Future<T> Function() operation, {
    int maxAttempts = 3,
    Duration delay = const Duration(seconds: 1),
    bool Function(dynamic error)? shouldRetry,
  }) async {
    int attempt = 0;
    while (attempt < maxAttempts) {
      try {
        return await operation();
      } catch (e) {
        attempt++;
        if (shouldRetry != null && !shouldRetry(e)) {
          rethrow;
        }
        if (attempt >= maxAttempts) {
          rethrow;
        }
        await Future.delayed(delay);
      }
    }
    throw Exception('Max retry attempts reached');
  }

  /// Дождаться выполнения всех операций или первой ошибки
  static Future<List<T>> waitAll<T>(List<Future<T>> operations) {
    return Future.wait(operations);
  }

  /// Дождаться выполнения любой операции
  static Future<T> waitAny<T>(List<Future<T>> operations) {
    return Future.any(operations);
  }

  /// Преобразовать Stream в Future
  static Future<T> streamToFuture<T>(Stream<T> stream) {
    return stream.first;
  }

  /// Создать Future с задержкой
  static Future<void> delay(Duration duration) {
    return Future.delayed(duration);
  }
}

