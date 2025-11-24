import 'package:flutter/material.dart';

/// Расширения для ThemeData
extension ThemeDataExtensions on ThemeData {
  /// Проверить, является ли темной темой
  bool get isDark => brightness == Brightness.dark;

  /// Проверить, является ли светлой темой
  bool get isLight => brightness == Brightness.light;

  /// Получить контрастный цвет
  Color getContrastColor(Color color) {
    final luminance = color.computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}

