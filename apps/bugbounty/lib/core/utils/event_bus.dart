import 'dart:async';

/// Глобальная шина событий
class EventBus {
  static final EventBus _instance = EventBus._internal();
  factory EventBus() => _instance;
  EventBus._internal();

  final Map<Type, List<StreamController>> _controllers = {};

  /// Подписаться на события типа T
  Stream<T> on<T>() {
    final controller = StreamController<T>.broadcast();
    final type = T;
    _controllers.putIfAbsent(type, () => []).add(controller);
    return controller.stream;
  }

  /// Отправить событие
  void fire<T>(T event) {
    final controllers = _controllers[T];
    if (controllers != null) {
      for (final controller in controllers) {
        (controller as StreamController<T>).add(event);
      }
    }
  }

  /// Отменить подписку
  void off<T>(StreamSubscription<T> subscription) {
    subscription.cancel();
  }

  /// Очистить все подписки
  void clear() {
    for (final controllers in _controllers.values) {
      for (final controller in controllers) {
        controller.close();
      }
    }
    _controllers.clear();
  }
}
