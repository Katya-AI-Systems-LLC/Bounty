import 'package:flutter/material.dart';

/// Расширения для Decoration
extension DecorationExtensions on Decoration {
  /// Создать BoxDecoration с цветом
  static BoxDecoration withColor(Color color) {
    return BoxDecoration(color: color);
  }

  /// Создать BoxDecoration с градиентом
  static BoxDecoration withGradient(Gradient gradient) {
    return BoxDecoration(gradient: gradient);
  }

  /// Создать BoxDecoration с изображением
  static BoxDecoration withImage(DecorationImage image) {
    return BoxDecoration(image: image);
  }

  /// Создать BoxDecoration с границей
  static BoxDecoration withBorder({
    Border? border,
    BorderRadius? borderRadius,
  }) {
    return BoxDecoration(
      border: border,
      borderRadius: borderRadius,
    );
  }
}

