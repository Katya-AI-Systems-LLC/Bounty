import 'package:flutter/material.dart';

/// Помощник для работы с цветовыми схемами
class ColorSchemeHelper {
  /// Создать светлую цветовую схему из цвета
  static ColorScheme lightFromColor(Color seedColor) {
    return ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.light,
    );
  }

  /// Создать темную цветовую схему из цвета
  static ColorScheme darkFromColor(Color seedColor) {
    return ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
    );
  }

  /// Создать цветовую схему с кастомными цветами
  static ColorScheme custom({
    required Color primary,
    required Color secondary,
    required Color surface,
    required Color error,
    required Color onPrimary,
    required Color onSecondary,
    required Color onSurface,
    required Color onError,
    Brightness brightness = Brightness.light,
  }) {
    return ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: onPrimary,
      secondary: secondary,
      onSecondary: onSecondary,
      error: error,
      onError: onError,
      surface: surface,
      onSurface: onSurface,
      // Дополнительные цвета
      tertiary: secondary,
      onTertiary: onSecondary,
      surfaceVariant: surface,
      onSurfaceVariant: onSurface,
      outline: onSurface.withOpacity(0.12),
      outlineVariant: onSurface.withOpacity(0.38),
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: onSurface,
      onInverseSurface: surface,
      inversePrimary: primary,
    );
  }

  /// Получить контрастный цвет
  static Color getContrastColor(Color color) {
    final luminance = color.computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }

  /// Создать градиент из цветовой схемы
  static LinearGradient gradientFromScheme(
    ColorScheme scheme, {
    AlignmentGeometry begin = Alignment.topLeft,
    AlignmentGeometry end = Alignment.bottomRight,
  }) {
    return LinearGradient(
      begin: begin,
      end: end,
      colors: [
        scheme.primary,
        scheme.secondary,
        scheme.tertiary,
      ],
    );
  }

  /// Получить цвет для статуса
  static Color getStatusColor(String status, ColorScheme scheme) {
    switch (status.toLowerCase()) {
      case 'success':
      case 'completed':
        return Colors.green;
      case 'error':
      case 'failed':
        return scheme.error;
      case 'warning':
      case 'pending':
        return Colors.orange;
      case 'info':
      default:
        return scheme.primary;
    }
  }
}

