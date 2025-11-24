import 'dart:async';

/// Расширения для Zone
extension ZoneExtensions on Zone {
  /// Выполнить в зоне
  R runInZone<R>(R Function() action) {
    return run(action);
  }

  /// Выполнить в зоне асинхронно
  Future<R> runInZoneAsync<R>(Future<R> Function() action) {
    return run(action);
  }

  /// Обработать ошибку в зоне
  void handleError(Object error, StackTrace stackTrace) {
    handleUncaughtError(error, stackTrace);
  }
}

