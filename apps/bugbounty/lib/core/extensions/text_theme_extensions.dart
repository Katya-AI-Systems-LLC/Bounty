import 'package:flutter/material.dart';

/// Расширения для TextTheme
extension TextThemeExtensions on TextTheme {
  /// Получить стиль для заголовка
  TextStyle? get headline => displayLarge;

  /// Получить стиль для подзаголовка
  TextStyle? get subheadline => displayMedium;

  /// Получить стиль для тела
  TextStyle? get body => bodyLarge;

  /// Получить стиль для маленького тела
  TextStyle? get bodySmall => bodySmall;

  /// Получить стиль для кнопки
  TextStyle? get button => labelLarge;

  /// Получить стиль для caption
  TextStyle? get caption => bodySmall;

  /// Получить стиль для overline
  TextStyle? get overline => labelSmall;
}

