import 'dart:async';

/// Расширения для Sink
extension SinkExtensions<T> on Sink<T> {
  /// Добавить значение безопасно
  void addSafely(T value) {
    try {
      add(value);
    } catch (e) {
      // Игнорировать ошибки при закрытом sink
    }
  }

  /// Добавить ошибку безопасно
  void addErrorSafely(Object error, [StackTrace? stackTrace]) {
    try {
      addError(error, stackTrace);
    } catch (e) {
      // Игнорировать ошибки при закрытом sink
    }
  }
}

