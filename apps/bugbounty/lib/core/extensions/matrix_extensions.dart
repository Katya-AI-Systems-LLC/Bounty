import 'package:flutter/material.dart';
import 'dart:math' as math;

/// Расширения для Matrix4
extension Matrix4Extensions on Matrix4 {
  /// Получить угол поворота
  double get rotation => math.atan2(m10, m00);

  /// Получить масштаб по X
  double get scaleX => math.sqrt(m00 * m00 + m10 * m10);

  /// Получить масштаб по Y
  double get scaleY => math.sqrt(m01 * m01 + m11 * m11);

  /// Получить смещение
  Offset get translation => Offset(m14, m24);

  /// Сбросить трансформацию
  Matrix4 reset() {
    return Matrix4.identity();
  }

  /// Повернуть
  Matrix4 rotate(double angle) {
    return clone()..rotateZ(angle);
  }

  /// Масштабировать
  Matrix4 scale(double x, double y) {
    return clone()..scale(x, y);
  }

  /// Переместить
  Matrix4 translate(double x, double y) {
    return clone()..translate(x, y);
  }
}

