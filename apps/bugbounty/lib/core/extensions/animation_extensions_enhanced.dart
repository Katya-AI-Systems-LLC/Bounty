import 'package:flutter/material.dart';

/// Расширения для Animation (расширенная версия)
extension AnimationExtensionsEnhanced<T> on Animation<T> {
  /// Получить значение с учетом типа
  T get value => this.value;

  /// Проверить, завершена ли анимация
  bool get isCompleted => status == AnimationStatus.completed;

  /// Проверить, в процессе ли анимация
  bool get isAnimating => status == AnimationStatus.forward || status == AnimationStatus.reverse;

  /// Проверить, остановлена ли анимация
  bool get isDismissed => status == AnimationStatus.dismissed;

  /// Получить статус
  AnimationStatus get status => this.status;

  /// Получить значение как double (если возможно)
  double? get doubleValue {
    if (value is double) {
      return value as double;
    }
    if (value is int) {
      return (value as int).toDouble();
    }
    return null;
  }

  /// Получить значение как int (если возможно)
  int? get intValue {
    if (value is int) {
      return value as int;
    }
    if (value is double) {
      return (value as double).toInt();
    }
    return null;
  }
}

