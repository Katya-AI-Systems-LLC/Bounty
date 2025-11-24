import 'dart:async';

/// Помощник для измерения времени выполнения
class TimingHelper {
  /// Измерить время выполнения функции
  static Future<({T result, Duration duration})> measure<T>(
    Future<T> Function() function,
  ) async {
    final stopwatch = Stopwatch()..start();
    final result = await function();
    stopwatch.stop();
    return (result: result, duration: stopwatch.elapsed);
  }

  /// Измерить время выполнения синхронной функции
  static ({T result, Duration duration}) measureSync<T>(
    T Function() function,
  ) {
    final stopwatch = Stopwatch()..start();
    final result = function();
    stopwatch.stop();
    return (result: result, duration: stopwatch.elapsed);
  }

  /// Создать таймер с callback
  static Timer createTimer(
    Duration duration,
    void Function() callback,
  ) {
    return Timer(duration, callback);
  }

  /// Создать периодический таймер
  static Timer createPeriodicTimer(
    Duration duration,
    void Function(Timer) callback,
  ) {
    return Timer.periodic(duration, callback);
  }

  /// Задержка
  static Future<void> delay(Duration duration) {
    return Future.delayed(duration);
  }
}

