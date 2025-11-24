/// Базовый класс для Singleton паттерна
abstract class Singleton {
  Singleton._();
}

/// Реализация Singleton с ленивой инициализацией
class SingletonImpl<T> {
  static final Map<Type, dynamic> _instances = {};

  static T getInstance<T>(T Function() factory) {
    if (!_instances.containsKey(T)) {
      _instances[T] = factory();
    }
    return _instances[T] as T;
  }

  static void reset<T>() {
    _instances.remove(T);
  }

  static void resetAll() {
    _instances.clear();
  }
}

