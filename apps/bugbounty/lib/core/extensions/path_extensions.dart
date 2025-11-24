import 'package:flutter/material.dart';
import 'dart:math' as math;

/// Расширения для Path
extension PathExtensions on Path {
  /// Получить ограничивающий прямоугольник
  Rect get bounds => getBounds();

  /// Получить длину пути
  double get length {
    final metrics = computeMetrics();
    return metrics.fold(0.0, (sum, metric) => sum + metric.length);
  }

  /// Проверить, содержит ли точку
  bool containsPoint(Offset point) {
    return contains(point);
  }

  /// Получить точку на пути по проценту
  Offset? getPointAtPercentage(double percentage) {
    final metrics = computeMetrics();
    final totalLength = metrics.fold(0.0, (sum, metric) => sum + metric.length);
    final targetLength = totalLength * percentage.clamp(0.0, 1.0);

    double currentLength = 0.0;
    for (final metric in metrics) {
      if (currentLength + metric.length >= targetLength) {
        final localPercentage = (targetLength - currentLength) / metric.length;
        final tangent = metric.getTangentForOffset(metric.length * localPercentage);
        return tangent?.position;
      }
      currentLength += metric.length;
    }
    return null;
  }
}

