import 'dart:async';

/// Хелпер для оптимизации
class OptimizationHelper {
  /// Дебаунс функция
  static Function debounce(
    Function function,
    Duration delay,
  ) {
    Timer? timer;
    return () {
      timer?.cancel();
      timer = Timer(delay, () => function());
    };
  }

  /// Дебаунс асинхронная функция
  static Future<T> Function(A) debounceAsync<A, T>(
    Future<T> Function(A) function,
    Duration delay,
  ) {
    Timer? timer;
    A? lastArg;

    return (A arg) async {
      lastArg = arg;
      timer?.cancel();

      final completer = Completer<T>();

      timer = Timer(delay, () async {
        if (lastArg == arg) {
          try {
            final result = await function(arg);
            completer.complete(result);
          } catch (e) {
            completer.completeError(e);
          }
        }
      });

      return completer.future;
    };
  }

  /// Троттлинг функция
  static Function throttle(
    Function function,
    Duration delay,
  ) {
    Timer? timer;
    bool isThrottled = false;

    return () {
      if (isThrottled) return;

      isThrottled = true;
      function();

      timer = Timer(delay, () {
        isThrottled = false;
      });
    };
  }

  /// Троттлинг асинхронная функция
  static Future<T> Function(A) throttleAsync<A, T>(
    Future<T> Function(A) function,
    Duration delay,
  ) {
    Timer? timer;
    bool isThrottled = false;
    A? pendingArg;
    Completer<T>? pendingCompleter;

    return (A arg) async {
      if (isThrottled) {
        pendingArg = arg;
        pendingCompleter = Completer<T>();
        return pendingCompleter!.future;
      }

      isThrottled = true;
      final completer = Completer<T>();

      try {
        final result = await function(arg);
        completer.complete(result);
      } catch (e) {
        completer.completeError(e);
      }

      timer = Timer(delay, () {
        isThrottled = false;
        if (pendingArg != null && pendingCompleter != null) {
          final arg = pendingArg!;
          final completer = pendingCompleter!;
          pendingArg = null;
          pendingCompleter = null;

          function(arg).then(
            (result) => completer.complete(result),
            onError: (e) => completer.completeError(e),
          );
        }
      });

      return completer.future;
    };
  }

  /// Ленивая инициализация
  static T lazyInit<T>(T Function() initializer) {
    T? _value;
    return _value ??= initializer();
  }

  /// Батчинг запросов
  static Future<List<T>> batchProcess<A, T>(
    List<A> items,
    Future<T> Function(A) processor,
    int batchSize,
  ) async {
    final results = <T>[];

    for (int i = 0; i < items.length; i += batchSize) {
      final batch = items.skip(i).take(batchSize).toList();
      final batchResults = await Future.wait(
        batch.map((item) => processor(item)),
      );
      results.addAll(batchResults);
    }

    return results;
  }
}

