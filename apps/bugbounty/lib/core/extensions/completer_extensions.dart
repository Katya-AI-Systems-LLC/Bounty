import 'dart:async';

/// Расширения для Completer
extension CompleterExtensions<T> on Completer<T> {
  /// Завершить безопасно
  void completeSafely([FutureOr<T>? value]) {
    if (!isCompleted) {
      complete(value);
    }
  }

  /// Завершить с ошибкой безопасно
  void completeErrorSafely(Object error, [StackTrace? stackTrace]) {
    if (!isCompleted) {
      completeError(error, stackTrace);
    }
  }

  /// Проверить, завершен ли completer
  bool get isCompleted => this.isCompleted;

  /// Проверить, есть ли future
  bool get hasFuture => !isCompleted;
}

