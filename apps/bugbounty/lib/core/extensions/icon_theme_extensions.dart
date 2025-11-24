import 'package:flutter/material.dart';

/// Расширения для IconThemeData
extension IconThemeDataExtensions on IconThemeData {
  /// Создать копию с изменениями
  IconThemeData copyWith({
    Color? color,
    double? opacity,
    double? size,
  }) {
    return IconThemeData(
      color: color ?? this.color,
      opacity: opacity ?? this.opacity,
      size: size ?? this.size,
    );
  }

  /// Изменить цвет
  IconThemeData withColor(Color color) => copyWith(color: color);

  /// Изменить размер
  IconThemeData withSize(double size) => copyWith(size: size);

  /// Изменить прозрачность
  IconThemeData withOpacity(double opacity) => copyWith(opacity: opacity);
}

