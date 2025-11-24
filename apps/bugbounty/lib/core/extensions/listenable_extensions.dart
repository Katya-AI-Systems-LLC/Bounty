import 'package:flutter/foundation.dart';

/// Расширения для Listenable
extension ListenableExtensions on Listenable {
  /// Проверить, есть ли слушатели
  bool get hasListeners => this.hasListeners;
}

/// Расширения для ValueListenable
extension ValueListenableExtensions<T> on ValueListenable<T> {
  /// Получить значение
  T get value => this.value;

  /// Подписаться на изменения
  void listen(void Function(T value) onChanged) {
    addListener(() => onChanged(value));
  }
}

