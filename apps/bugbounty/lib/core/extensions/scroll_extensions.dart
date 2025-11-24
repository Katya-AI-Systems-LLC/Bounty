import 'package:flutter/material.dart';

/// Расширения для ScrollController
extension ScrollControllerExtensions on ScrollController {
  /// Прокрутить наверх
  Future<void> scrollToTop() {
    return animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  /// Прокрутить вниз
  Future<void> scrollToBottom() {
    if (!hasClients) return Future.value();
    return animateTo(
      position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  /// Прокрутить к позиции
  Future<void> scrollTo(double offset) {
    return animateTo(
      offset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  /// Проверить, находится ли вверху
  bool get isAtTop => !hasClients || offset <= 0;

  /// Проверить, находится ли внизу
  bool get isAtBottom {
    if (!hasClients) return false;
    return offset >= position.maxScrollExtent;
  }

  /// Получить процент прокрутки
  double get scrollPercentage {
    if (!hasClients || position.maxScrollExtent == 0) return 0;
    return offset / position.maxScrollExtent;
  }
}

