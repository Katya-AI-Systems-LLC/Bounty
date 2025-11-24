import 'package:flutter/material.dart';

/// Расширения для Radius
extension RadiusExtensions on Radius {
  /// Умножить на число
  Radius operator *(double factor) {
    return Radius.elliptical(x * factor, y * factor);
  }

  /// Разделить на число
  Radius operator /(double factor) {
    return Radius.elliptical(x / factor, y / factor);
  }

  /// Добавить радиусы
  Radius operator +(Radius other) {
    return Radius.elliptical(x + other.x, y + other.y);
  }

  /// Вычесть радиусы
  Radius operator -(Radius other) {
    return Radius.elliptical(x - other.x, y - other.y);
  }

  /// Получить средний радиус
  double get average => (x + y) / 2;
}

