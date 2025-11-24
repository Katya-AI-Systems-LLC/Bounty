import 'package:flutter/material.dart';

/// Расширения для ScrollMetrics
extension ScrollMetricsExtensions on ScrollMetrics {
  /// Получить процент прокрутки
  double get scrollPercentage {
    if (maxScrollExtent == 0) return 0;
    return (pixels / maxScrollExtent).clamp(0.0, 1.0);
  }

  /// Проверить, находится ли вверху
  bool get isAtTop => pixels <= 0;

  /// Проверить, находится ли внизу
  bool get isAtBottom => pixels >= maxScrollExtent;

  /// Получить оставшееся расстояние до низа
  double get remainingScrollExtent => maxScrollExtent - pixels;
}

