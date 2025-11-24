import 'package:flutter/material.dart';

/// Расширения для Animation
extension AnimationExtensions<T> on Animation<T> {
  /// Проверить, завершена ли анимация
  bool get isCompleted => status == AnimationStatus.completed;

  /// Проверить, в процессе ли анимация
  bool get isAnimating => status == AnimationStatus.forward || status == AnimationStatus.reverse;

  /// Проверить, остановлена ли анимация
  bool get isDismissed => status == AnimationStatus.dismissed;
}

/// Расширения для AnimationController
extension AnimationControllerExtensions on AnimationController {
  /// Перезапустить анимацию
  Future<void> restart() async {
    reset();
    return forward();
  }

  /// Переключить анимацию
  Future<void> toggle() async {
    if (isAnimating) {
      return stop();
    } else {
      return forward();
    }
  }

  /// Остановить анимацию
  Future<void> stop() async {
    if (isAnimating) {
      return stop();
    }
  }
}

