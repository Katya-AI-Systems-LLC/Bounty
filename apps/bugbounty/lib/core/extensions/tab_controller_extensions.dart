import 'package:flutter/material.dart';

/// Расширения для TabController
extension TabControllerExtensions on TabController {
  /// Перейти на следующую вкладку
  void next() {
    if (index < length - 1) {
      animateTo(index + 1);
    }
  }

  /// Перейти на предыдущую вкладку
  void previous() {
    if (index > 0) {
      animateTo(index - 1);
    }
  }

  /// Проверить, можно ли перейти дальше
  bool get canGoNext => index < length - 1;

  /// Проверить, можно ли перейти назад
  bool get canGoPrevious => index > 0;

  /// Перейти на первую вкладку
  void goToFirst() {
    animateTo(0);
  }

  /// Перейти на последнюю вкладку
  void goToLast() {
    animateTo(length - 1);
  }
}

