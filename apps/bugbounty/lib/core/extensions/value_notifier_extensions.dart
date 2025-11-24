import 'package:flutter/foundation.dart';

/// Расширения для ValueNotifier
extension ValueNotifierExtensions<T> on ValueNotifier<T> {
  /// Обновить значение безопасно
  void updateValue(T newValue) {
    if (value != newValue) {
      value = newValue;
    }
  }

  /// Обновить значение с помощью функции
  void updateValueWith(T Function(T current) updater) {
    value = updater(value);
  }

  /// Получить значение
  T get currentValue => value;

  /// Подписаться на изменения
  void listen(void Function(T value) onChanged) {
    addListener(() => onChanged(value));
  }
}

