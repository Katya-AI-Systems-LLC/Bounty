import 'package:flutter/material.dart';

/// Расширения для Paint
extension PaintExtensions on Paint {
  /// Установить цвет
  Paint withColor(Color color) {
    return Paint()
      ..color = color
      ..style = style
      ..strokeWidth = strokeWidth
      ..blendMode = blendMode;
  }

  /// Установить стиль
  Paint withStyle(PaintingStyle style) {
    return Paint()
      ..color = color
      ..style = style
      ..strokeWidth = strokeWidth
      ..blendMode = blendMode;
  }

  /// Установить ширину линии
  Paint withStrokeWidth(double width) {
    return Paint()
      ..color = color
      ..style = style
      ..strokeWidth = width
      ..blendMode = blendMode;
  }
}

