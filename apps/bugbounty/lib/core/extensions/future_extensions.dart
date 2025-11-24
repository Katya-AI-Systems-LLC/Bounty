import '../utils/async_helper.dart';
import '../utils/performance_monitor.dart';
import '../utils/retry_helper.dart';
import 'dart:async';

/// Расширения для Future
extension FutureExtensions<T> on Future<T> {
  /// Измерить время выполнения
  Future<T> measure(String operation) => PerformanceExtension(this).measure(operation);

  /// Выполнить с таймаутом
  Future<T> withTimeout(
    Duration timeout, {
    T? defaultValue,
  }) => AsyncHelper.withTimeout(this, timeout, defaultValue: defaultValue);

  /// Выполнить с повторными попытками
  Future<T> withRetry({
    int maxAttempts = 3,
    Duration delay = const Duration(seconds: 1),
    bool Function(dynamic error)? shouldRetry,
  }) => RetryHelper.retry(
        operation: () => this,
        maxAttempts: maxAttempts,
        delay: delay,
        shouldRetry: shouldRetry,
      );

  /// Обработать ошибку
  Future<T> onError(T Function(dynamic error) handler) {
    return catchError(handler);
  }

  /// Обработать ошибку асинхронно
  Future<T> onErrorAsync(Future<T> Function(dynamic error) handler) {
    return catchError((error) => handler(error));
  }
}

/// Расширения для FutureOr
extension FutureOrExtensions<T> on FutureOr<T> {
  /// Преобразовать в Future
  Future<T> toFuture() {
    if (this is Future<T>) {
      return this as Future<T>;
    }
    return Future.value(this as T);
  }
}
