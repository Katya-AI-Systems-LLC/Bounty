import 'package:flutter/material.dart';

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
      stop();
    } else {
      return forward();
    }
  }

  /// Проверить, завершена ли анимация
  bool get isCompleted => status == AnimationStatus.completed;

  /// Проверить, в процессе ли анимация
  bool get isAnimating => status == AnimationStatus.forward || status == AnimationStatus.reverse;

  /// Проверить, остановлена ли анимация
  bool get isDismissed => status == AnimationStatus.dismissed;

  /// Проверить, в обратном направлении ли анимация
  bool get isReversing => status == AnimationStatus.reverse;
}

