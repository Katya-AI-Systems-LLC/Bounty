import 'dart:async';

/// Помощник для работы со Stream
class StreamHelper {
  /// Объединить несколько Stream в один
  static Stream<T> merge<T>(List<Stream<T>> streams) {
    return Stream.fromIterable(streams).asyncExpand((stream) => stream);
  }

  /// Создать Stream из Future с таймаутом
  static Stream<T> fromFutureWithTimeout<T>(
    Future<T> future,
    Duration timeout, {
    T? defaultValue,
  }) {
    return future
        .timeout(
          timeout,
          onTimeout: () {
            if (defaultValue != null) {
              return defaultValue;
            }
            throw TimeoutException('Operation timed out', timeout);
          },
        )
        .asStream();
  }

  /// Дебаунсинг для Stream
  static Stream<T> debounce<T>(
    Stream<T> stream,
    Duration duration,
  ) {
    StreamController<T>? controller;
    Timer? timer;

    controller = StreamController<T>(
      onListen: () {
        stream.listen(
          (event) {
            timer?.cancel();
            timer = Timer(duration, () {
              controller?.add(event);
            });
          },
          onError: (error) => controller?.addError(error),
          onDone: () {
            timer?.cancel();
            controller?.close();
          },
          cancelOnError: false,
        );
      },
      onCancel: () {
        timer?.cancel();
      },
    );

    return controller.stream;
  }

  /// Троттлинг для Stream
  static Stream<T> throttle<T>(
    Stream<T> stream,
    Duration duration,
  ) {
    StreamController<T>? controller;
    Timer? timer;
    T? lastEvent;
    bool isThrottled = false;

    controller = StreamController<T>(
      onListen: () {
        stream.listen(
          (event) {
            lastEvent = event;
            if (!isThrottled) {
              isThrottled = true;
              controller?.add(event);
              timer = Timer(duration, () {
                isThrottled = false;
                if (lastEvent != null && lastEvent != event) {
                  controller?.add(lastEvent as T);
                }
              });
            }
          },
          onError: (error) => controller?.addError(error),
          onDone: () {
            timer?.cancel();
            controller?.close();
          },
          cancelOnError: false,
        );
      },
      onCancel: () {
        timer?.cancel();
      },
    );

    return controller.stream;
  }

  /// Фильтровать Stream по условию
  static Stream<T> where<T>(
    Stream<T> stream,
    bool Function(T) test,
  ) {
    return stream.where(test);
  }

  /// Преобразовать Stream
  static Stream<R> map<T, R>(
    Stream<T> stream,
    R Function(T) mapper,
  ) {
    return stream.map(mapper);
  }

  /// Обработать ошибки в Stream
  static Stream<T> handleErrors<T>(
    Stream<T> stream,
    T Function(dynamic error) onError,
  ) {
    return stream.handleError(onError);
  }
}

