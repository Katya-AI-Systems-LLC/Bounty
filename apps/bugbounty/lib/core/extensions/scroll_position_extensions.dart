import 'package:flutter/material.dart';

/// Расширения для ScrollPosition
extension ScrollPositionExtensions on ScrollPosition {
  /// Проверить, находится ли вверху
  bool get isAtTop => pixels <= 0;

  /// Проверить, находится ли внизу
  bool get isAtBottom => pixels >= maxScrollExtent;

  /// Получить процент прокрутки
  double get scrollPercentage {
    if (maxScrollExtent == 0) return 0;
    return (pixels / maxScrollExtent).clamp(0.0, 1.0);
  }

  /// Проверить, видна ли позиция
  bool isPositionVisible(double position) {
    return position >= pixels && position <= pixels + viewportDimension;
  }
}

