import 'package:flutter/material.dart';

/// Помощник для создания текстовых стилей
class TextStyleHelper {
  /// Создать стиль заголовка
  static TextStyle headline({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    return TextStyle(
      fontSize: fontSize ?? 24,
      fontWeight: fontWeight ?? FontWeight.bold,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  /// Создать стиль подзаголовка
  static TextStyle subheadline({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    return TextStyle(
      fontSize: fontSize ?? 20,
      fontWeight: fontWeight ?? FontWeight.w600,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  /// Создать стиль тела
  static TextStyle body({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    return TextStyle(
      fontSize: fontSize ?? 16,
      fontWeight: fontWeight ?? FontWeight.normal,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  /// Создать стиль кнопки
  static TextStyle button({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontSize: fontSize ?? 14,
      fontWeight: fontWeight ?? FontWeight.w600,
      color: color,
      letterSpacing: letterSpacing ?? 1.2,
    );
  }

  /// Создать стиль caption
  static TextStyle caption({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontSize: fontSize ?? 12,
      fontWeight: fontWeight ?? FontWeight.normal,
      color: color,
      letterSpacing: letterSpacing,
    );
  }

  /// Создать стиль overline
  static TextStyle overline({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontSize: fontSize ?? 10,
      fontWeight: fontWeight ?? FontWeight.w500,
      color: color,
      letterSpacing: letterSpacing ?? 1.5,
    );
  }

  /// Создать стиль с градиентом
  static TextStyle withGradient(
    TextStyle baseStyle,
    Gradient gradient,
  ) {
    return baseStyle.copyWith(
      foreground: Paint()..shader = gradient.createShader(
        const Rect.fromLTWH(0, 0, 200, 70),
      ),
    );
  }
}

