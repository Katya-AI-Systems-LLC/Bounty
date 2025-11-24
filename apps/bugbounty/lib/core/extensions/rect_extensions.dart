import 'package:flutter/material.dart';

/// Расширения для Rect
extension RectExtensions on Rect {
  /// Получить центр
  Offset get center => Offset(left + width / 2, top + height / 2);

  /// Получить площадь
  double get area => width * height;

  /// Получить периметр
  double get perimeter => 2 * (width + height);

  /// Проверить, содержит ли точку
  bool containsPoint(Offset point) {
    return left <= point.dx && point.dx <= right && top <= point.dy && point.dy <= bottom;
  }

  /// Расширить
  Rect expand(double delta) {
    return Rect.fromLTRB(
      left - delta,
      top - delta,
      right + delta,
      bottom + delta,
    );
  }

  /// Уменьшить
  Rect shrink(double delta) {
    return expand(-delta);
  }

  /// Масштабировать
  Rect scale(double factor) {
    final center = this.center;
    return Rect.fromCenter(
      center: center,
      width: width * factor,
      height: height * factor,
    );
  }
}

