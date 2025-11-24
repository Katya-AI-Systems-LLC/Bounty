import 'package:flutter/material.dart';

/// Расширенные утилиты для работы с цветами
class ColorUtilsAdvanced {
  /// Смешать два цвета
  static Color blendColors(Color color1, Color color2, double ratio) {
    final r = (color1.red * (1 - ratio) + color2.red * ratio).round();
    final g = (color1.green * (1 - ratio) + color2.green * ratio).round();
    final b = (color1.blue * (1 - ratio) + color2.blue * ratio).round();
    final a = (color1.alpha * (1 - ratio) + color2.alpha * ratio).round();
    return Color.fromARGB(a, r, g, b);
  }

  /// Осветлить цвет
  static Color lighten(Color color, double amount) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness + amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }

  /// Затемнить цвет
  static Color darken(Color color, double amount) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness - amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }

  /// Изменить насыщенность
  static Color saturate(Color color, double amount) {
    assert(amount >= -1 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final saturation = (hsl.saturation + amount).clamp(0.0, 1.0);
    return hsl.withSaturation(saturation).toColor();
  }

  /// Изменить прозрачность
  static Color withOpacity(Color color, double opacity) {
    assert(opacity >= 0 && opacity <= 1);
    return color.withOpacity(opacity);
  }

  /// Получить контрастный цвет (черный или белый)
  static Color getContrastColor(Color color) {
    final luminance = color.computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }

  /// Проверить, является ли цвет светлым
  static bool isLight(Color color) {
    return color.computeLuminance() > 0.5;
  }

  /// Проверить, является ли цвет темным
  static bool isDark(Color color) {
    return color.computeLuminance() <= 0.5;
  }

  /// Преобразовать цвет в hex строку
  static String toHex(Color color, {bool includeAlpha = false}) {
    if (includeAlpha) {
      return '#${color.value.toRadixString(16).padLeft(8, '0')}';
    }
    return '#${color.value.toRadixString(16).padLeft(8, '0').substring(2)}';
  }

  /// Преобразовать hex строку в цвет
  static Color fromHex(String hex) {
    hex = hex.replaceAll('#', '');
    if (hex.length == 6) {
      hex = 'FF$hex'; // Добавить alpha если отсутствует
    }
    return Color(int.parse(hex, radix: 16));
  }

  /// Получить цвет из RGB
  static Color fromRgb(int r, int g, int b, {int a = 255}) {
    return Color.fromARGB(a, r, g, b);
  }

  /// Получить цвет из HSL
  static Color fromHsl(double h, double s, double l, {double a = 1.0}) {
    return HSLColor.fromAHSL(a, h, s, l).toColor();
  }

  /// Получить RGB компоненты
  static Map<String, int> getRgb(Color color) {
    return {
      'r': color.red,
      'g': color.green,
      'b': color.blue,
      'a': color.alpha,
    };
  }

  /// Получить HSL компоненты
  static Map<String, double> getHsl(Color color) {
    final hsl = HSLColor.fromColor(color);
    return {
      'h': hsl.hue,
      's': hsl.saturation,
      'l': hsl.lightness,
      'a': hsl.alpha,
    };
  }

  /// Создать градиент из цветов
  static List<Color> createGradient(Color start, Color end, int steps) {
    final colors = <Color>[];
    for (int i = 0; i < steps; i++) {
      final ratio = i / (steps - 1);
      colors.add(blendColors(start, end, ratio));
    }
    return colors;
  }

  /// Получить случайный цвет
  static Color random() {
    final random = DateTime.now().millisecondsSinceEpoch;
    return Color.fromARGB(
      255,
      (random % 256),
      ((random * 7) % 256),
      ((random * 13) % 256),
    );
  }

  /// Получить цвет из имени (базовые цвета)
  static Color? fromName(String name) {
    final colors = {
      'red': Colors.red,
      'blue': Colors.blue,
      'green': Colors.green,
      'yellow': Colors.yellow,
      'orange': Colors.orange,
      'purple': Colors.purple,
      'pink': Colors.pink,
      'brown': Colors.brown,
      'grey': Colors.grey,
      'black': Colors.black,
      'white': Colors.white,
    };
    return colors[name.toLowerCase()];
  }

  /// Инвертировать цвет
  static Color invert(Color color) {
    return Color.fromARGB(
      color.alpha,
      255 - color.red,
      255 - color.green,
      255 - color.blue,
    );
  }

  /// Получить монохромную версию цвета
  static Color toMonochrome(Color color) {
    final gray = (color.red * 0.299 + color.green * 0.587 + color.blue * 0.114).round();
    return Color.fromARGB(color.alpha, gray, gray, gray);
  }
}

