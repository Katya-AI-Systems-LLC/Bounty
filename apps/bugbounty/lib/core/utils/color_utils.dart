import 'package:flutter/material.dart';

/// Утилиты для работы с цветами
class ColorUtils {
  /// Конвертировать hex строку в Color
  static Color? hexToColor(String hexString) {
    try {
      final buffer = StringBuffer();
      if (hexString.length == 6 || hexString.length == 7) {
        buffer.write('ff');
        buffer.write(hexString.replaceFirst('#', ''));
        return Color(int.parse(buffer.toString(), radix: 16));
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Конвертировать Color в hex строку
  static String colorToHex(Color color, {bool includeAlpha = false}) {
    if (includeAlpha) {
      return '#${color.value.toRadixString(16).padLeft(8, '0')}';
    }
    return '#${color.value.toRadixString(16).padLeft(8, '0').substring(2)}';
  }

  /// Получить контрастный цвет (черный или белый)
  static Color getContrastColor(Color color) {
    // Вычислить яркость по формуле W3C
    final luminance = color.computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }

  /// Затемнить цвет
  static Color darken(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }

  /// Осветлить цвет
  static Color lighten(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));
    return hslLight.toColor();
  }

  /// Смешать два цвета
  static Color blendColors(Color color1, Color color2, double ratio) {
    assert(ratio >= 0 && ratio <= 1);
    return Color.fromRGBO(
      ((color1.red * (1 - ratio)) + (color2.red * ratio)).round(),
      ((color1.green * (1 - ratio)) + (color2.green * ratio)).round(),
      ((color1.blue * (1 - ratio)) + (color2.blue * ratio)).round(),
      ((color1.opacity * (1 - ratio)) + (color2.opacity * ratio)),
    );
  }

  /// Получить случайный цвет
  static Color randomColor() {
    final random = DateTime.now().millisecondsSinceEpoch;
    return Color.fromRGBO(
      (random % 256),
      ((random * 7) % 256),
      ((random * 13) % 256),
      1.0,
    );
  }

  /// Проверить, является ли цвет светлым
  static bool isLightColor(Color color) {
    return color.computeLuminance() > 0.5;
  }

  /// Проверить, является ли цвет темным
  static bool isDarkColor(Color color) {
    return color.computeLuminance() <= 0.5;
  }
}

