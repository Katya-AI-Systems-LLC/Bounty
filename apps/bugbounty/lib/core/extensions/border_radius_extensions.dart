import 'package:flutter/material.dart';

/// Расширения для BorderRadius
extension BorderRadiusExtensions on BorderRadius {
  /// Умножить на число
  BorderRadius operator *(double factor) {
    return BorderRadius.only(
      topLeft: topLeft * factor,
      topRight: topRight * factor,
      bottomLeft: bottomLeft * factor,
      bottomRight: bottomRight * factor,
    );
  }

  /// Разделить на число
  BorderRadius operator /(double factor) {
    return BorderRadius.only(
      topLeft: topLeft / factor,
      topRight: topRight / factor,
      bottomLeft: bottomLeft / factor,
      bottomRight: bottomRight / factor,
    );
  }

  /// Создать из одного радиуса
  static BorderRadius all(double radius) {
    return BorderRadius.circular(radius);
  }

  /// Создать из вертикальных радиусов
  static BorderRadius vertical({
    double top = 0,
    double bottom = 0,
  }) {
    return BorderRadius.vertical(
      top: Radius.circular(top),
      bottom: Radius.circular(bottom),
    );
  }

  /// Создать из горизонтальных радиусов
  static BorderRadius horizontal({
    double left = 0,
    double right = 0,
  }) {
    return BorderRadius.horizontal(
      left: Radius.circular(left),
      right: Radius.circular(right),
    );
  }
}

