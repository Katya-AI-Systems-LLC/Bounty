import 'dart:async';

/// Утилиты для работы со Stream
class StreamUtils {
  /// Объединить несколько Stream в один
  static Stream<T> merge<T>(List<Stream<T>> streams) {
    final controller = StreamController<T>.broadcast();
    final subscriptions = <StreamSubscription>[];

    for (final stream in streams) {
      subscriptions.add(
        stream.listen(
          controller.add,
          onError: controller.addError,
          onDone: () {
            subscriptions.removeWhere((s) => s.isPaused);
            if (subscriptions.isEmpty) {
              controller.close();
            }
          },
        ),
      );
    }

    controller.onCancel = () {
      for (final subscription in subscriptions) {
        subscription.cancel();
      }
    };

    return controller.stream;
  }

  /// Дебаунсинг Stream
  static Stream<T> debounce<T>(Stream<T> stream, Duration duration) {
    Timer? timer;
    final controller = StreamController<T>.broadcast();

    final subscription = stream.listen((event) {
      timer?.cancel();
      timer = Timer(duration, () {
        controller.add(event);
      });
    });

    controller.onCancel = () {
      timer?.cancel();
      subscription.cancel();
    };

    return controller.stream;
  }

  /// Троттлинг Stream
  static Stream<T> throttle<T>(Stream<T> stream, Duration duration) {
    Timer? timer;
    bool isThrottled = false;
    final controller = StreamController<T>.broadcast();

    final subscription = stream.listen((event) {
      if (!isThrottled) {
        isThrottled = true;
        controller.add(event);
        timer = Timer(duration, () {
          isThrottled = false;
        });
      }
    });

    controller.onCancel = () {
      timer?.cancel();
      subscription.cancel();
    };

    return controller.stream;
  }
}

