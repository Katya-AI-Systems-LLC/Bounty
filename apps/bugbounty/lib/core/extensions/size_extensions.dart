import 'package:flutter/material.dart';

/// Расширения для Size
extension SizeExtensions on Size {
  /// Получить площадь
  double get area => width * height;

  /// Получить периметр
  double get perimeter => 2 * (width + height);

  /// Проверить, является ли квадратом
  bool get isSquare => width == height;

  /// Получить соотношение сторон
  double get aspectRatio => width / height;

  /// Масштабировать
  Size scale(double factor) => Size(width * factor, height * factor);

  /// Увеличить
  Size expand(double delta) => Size(width + delta, height + delta);

  /// Уменьшить
  Size shrink(double delta) => Size(width - delta, height - delta);
}

/// Расширения для Offset
extension OffsetExtensions on Offset {
  /// Получить расстояние
  double distance(Offset other) {
    return (this - other).distance;
  }

  /// Получить расстояние до начала координат
  double get distanceFromOrigin => distance(Offset.zero);

  /// Масштабировать
  Offset scale(double factor) => Offset(dx * factor, dy * factor);

  /// Повернуть
  Offset rotate(double angle) {
    final cos = angle.cos;
    final sin = angle.sin;
    return Offset(
      dx * cos - dy * sin,
      dx * sin + dy * cos,
    );
  }
}

