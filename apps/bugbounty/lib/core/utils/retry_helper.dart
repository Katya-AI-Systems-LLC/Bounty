import 'dart:async';
import 'dart:math';

/// Помощник для повторных попыток выполнения операций
class RetryHelper {
  /// Выполнить операцию с повторными попытками
  static Future<T> retry<T>({
    required Future<T> Function() operation,
    int maxAttempts = 3,
    Duration delay = const Duration(seconds: 1),
    bool Function(dynamic error)? shouldRetry,
    void Function(int attempt, dynamic error)? onRetry,
  }) async {
    int attempt = 0;
    final random = Random();

    while (attempt < maxAttempts) {
      try {
        return await operation();
      } catch (error) {
        attempt++;

        // Проверить, нужно ли повторять попытку
        if (shouldRetry != null && !shouldRetry(error)) {
          rethrow;
        }

        // Если это последняя попытка, пробросить ошибку
        if (attempt >= maxAttempts) {
          rethrow;
        }

        // Вызвать callback перед повторной попыткой
        onRetry?.call(attempt, error);

        // Экспоненциальная задержка с джиттером
        final exponentialDelay = delay * pow(2, attempt - 1).toInt();
        final jitter = Duration(milliseconds: random.nextInt(500));
        await Future.delayed(exponentialDelay + jitter);
      }
    }

    throw Exception('Max retry attempts reached');
  }

  /// Выполнить операцию с экспоненциальной задержкой
  static Future<T> retryWithExponentialBackoff<T>({
    required Future<T> Function() operation,
    int maxAttempts = 3,
    Duration initialDelay = const Duration(seconds: 1),
    double multiplier = 2.0,
    Duration maxDelay = const Duration(seconds: 30),
    bool Function(dynamic error)? shouldRetry,
  }) async {
    int attempt = 0;
    Duration delay = initialDelay;

    while (attempt < maxAttempts) {
      try {
        return await operation();
      } catch (error) {
        attempt++;

        if (shouldRetry != null && !shouldRetry(error)) {
          rethrow;
        }

        if (attempt >= maxAttempts) {
          rethrow;
        }

        // Экспоненциальная задержка с ограничением максимума
        delay = Duration(
          milliseconds: (delay.inMilliseconds * multiplier).toInt(),
        ).compareTo(maxDelay) > 0
            ? maxDelay
            : delay;

        await Future.delayed(delay);
      }
    }

    throw Exception('Max retry attempts reached');
  }
}

