import 'package:flutter/material.dart';

/// Расширения для PageController
extension PageControllerExtensions on PageController {
  /// Перейти на следующую страницу
  Future<void> goToNextPage({Duration duration = const Duration(milliseconds: 300), Curve curve = Curves.easeInOut}) {
    if (!hasClients) return Future.value();
    if (page! < pageCount - 1) {
      return animateToPage(page! + 1, duration: duration, curve: curve);
    }
    return Future.value();
  }

  /// Перейти на предыдущую страницу
  Future<void> goToPreviousPage({Duration duration = const Duration(milliseconds: 300), Curve curve = Curves.easeInOut}) {
    if (!hasClients) return Future.value();
    if (page! > 0) {
      return animateToPage(page! - 1, duration: duration, curve: curve);
    }
    return Future.value();
  }

  /// Перейти на страницу
  Future<void> goToPage(int page, {Duration duration = const Duration(milliseconds: 300), Curve curve = Curves.easeInOut}) {
    if (!hasClients) return Future.value();
    if (page >= 0 && page < pageCount) {
      return animateToPage(page, duration: duration, curve: curve);
    }
    return Future.value();
  }

  /// Получить количество страниц
  int get pageCount {
    if (!hasClients) return 0;
    return (position.maxScrollExtent / position.viewportDimension).ceil() + 1;
  }

  /// Проверить, можно ли перейти дальше
  bool get canGoNext {
    if (!hasClients) return false;
    return page! < pageCount - 1;
  }

  /// Проверить, можно ли перейти назад
  bool get canGoPrevious {
    if (!hasClients) return false;
    return page! > 0;
  }
}

