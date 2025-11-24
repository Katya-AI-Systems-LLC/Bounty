import 'package:flutter/material.dart';

/// Расширения для BoxDecoration
extension BoxDecorationExtensions on BoxDecoration {
  /// Создать копию с изменениями
  BoxDecoration copyWith({
    Color? color,
    DecorationImage? image,
    BoxBorder? border,
    BorderRadiusGeometry? borderRadius,
    List<BoxShadow>? boxShadow,
    Gradient? gradient,
    BoxShape? shape,
    BlendMode? backgroundBlendMode,
  }) {
    return BoxDecoration(
      color: color ?? this.color,
      image: image ?? this.image,
      border: border ?? this.border,
      borderRadius: borderRadius ?? this.borderRadius,
      boxShadow: boxShadow ?? this.boxShadow,
      gradient: gradient ?? this.gradient,
      shape: shape ?? this.shape,
      backgroundBlendMode: backgroundBlendMode ?? this.backgroundBlendMode,
    );
  }

  /// Изменить цвет
  BoxDecoration withColor(Color color) => copyWith(color: color);

  /// Изменить градиент
  BoxDecoration withGradient(Gradient gradient) => copyWith(gradient: gradient);

  /// Изменить границу
  BoxDecoration withBorder(BoxBorder border) => copyWith(border: border);

  /// Изменить радиус скругления
  BoxDecoration withBorderRadius(BorderRadiusGeometry radius) => copyWith(borderRadius: radius);

  /// Изменить тени
  BoxDecoration withBoxShadow(List<BoxShadow> shadows) => copyWith(boxShadow: shadows);

  /// Добавить тень
  BoxDecoration addShadow(BoxShadow shadow) {
    final shadows = boxShadow ?? [];
    return copyWith(boxShadow: [...shadows, shadow]);
  }
}

