import 'package:flutter/material.dart';

/// Помощник для работы с темой
class ThemeHelper {
  /// Получить цвет на основе brightness
  static Color getColorByBrightness(
    BuildContext context,
    Color lightColor,
    Color darkColor,
  ) {
    final brightness = Theme.of(context).brightness;
    return brightness == Brightness.light ? lightColor : darkColor;
  }

  /// Получить контрастный цвет
  static Color getContrastColor(Color color) {
    final luminance = color.computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }

  /// Проверить, является ли тема темной
  static bool isDarkTheme(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  /// Получить цвет поверхности
  static Color getSurfaceColor(BuildContext context) {
    return Theme.of(context).colorScheme.surface;
  }

  /// Получить цвет фона
  static Color getBackgroundColor(BuildContext context) {
    return Theme.of(context).scaffoldBackgroundColor;
  }

  /// Получить цвет текста
  static Color getTextColor(BuildContext context) {
    return Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
  }

  /// Получить цвет текста заголовка
  static Color getTitleColor(BuildContext context) {
    return Theme.of(context).textTheme.titleLarge?.color ?? Colors.black;
  }

  /// Получить цвет ошибки
  static Color getErrorColor(BuildContext context) {
    return Theme.of(context).colorScheme.error;
  }

  /// Получить цвет успеха
  static Color getSuccessColor(BuildContext context) {
    return Theme.of(context).colorScheme.primary;
  }
}

