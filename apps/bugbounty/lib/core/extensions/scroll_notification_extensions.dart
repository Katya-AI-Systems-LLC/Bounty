import 'package:flutter/material.dart';

/// Расширения для ScrollNotification
extension ScrollNotificationExtensions on ScrollNotification {
  /// Получить процент прокрутки
  double get scrollPercentage {
    final metrics = this.metrics;
    if (metrics.maxScrollExtent == 0) return 0;
    return (metrics.pixels / metrics.maxScrollExtent).clamp(0.0, 1.0);
  }

  /// Проверить, находится ли вверху
  bool get isAtTop => metrics.pixels <= 0;

  /// Проверить, находится ли внизу
  bool get isAtBottom => metrics.pixels >= metrics.maxScrollExtent;
}

