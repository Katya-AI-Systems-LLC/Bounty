import 'package:flutter/material.dart';

class ColorHelperAdvanced {
  /// Получить цвет для severity
  static Color getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
        return Colors.red;
      case 'high':
        return Colors.orange;
      case 'medium':
        return Colors.amber;
      case 'low':
        return Colors.blue;
      case 'informational':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  /// Получить цвет для статуса
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'new':
      case 'triaged':
        return Colors.blue;
      case 'resolved':
      case 'closed':
        return Colors.green;
      case 'duplicate':
      case 'not applicable':
        return Colors.grey;
      case 'informative':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  /// Создать градиент из цвета
  static LinearGradient createGradient(Color color, {bool isVertical = true}) {
    return LinearGradient(
      begin: isVertical ? Alignment.topCenter : Alignment.centerLeft,
      end: isVertical ? Alignment.bottomCenter : Alignment.centerRight,
      colors: [
        color,
        color.withOpacity(0.7),
      ],
    );
  }

  /// Получить контрастный цвет (черный или белый)
  static Color getContrastColor(Color color) {
    // Calculate relative luminance
    final luminance = color.computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }

  /// Создать палитру из основного цвета
  static List<Color> createPalette(Color baseColor) {
    return [
      baseColor.withOpacity(0.1),
      baseColor.withOpacity(0.3),
      baseColor.withOpacity(0.5),
      baseColor.withOpacity(0.7),
      baseColor,
      baseColor.withOpacity(0.9),
    ];
  }

  /// Смешать два цвета
  static Color blendColors(Color color1, Color color2, double ratio) {
    final r = (color1.red * (1 - ratio) + color2.red * ratio).round();
    final g = (color1.green * (1 - ratio) + color2.green * ratio).round();
    final b = (color1.blue * (1 - ratio) + color2.blue * ratio).round();
    final a = (color1.alpha * (1 - ratio) + color2.alpha * ratio).round();
    return Color.fromARGB(a, r, g, b);
  }

  /// Получить цвет из hex строки
  static Color? fromHex(String hexString) {
    try {
      final buffer = StringBuffer();
      if (hexString.length == 6 || hexString.length == 7) {
        buffer.write('ff');
        buffer.write(hexString.replaceFirst('#', ''));
        return Color(int.parse(buffer.toString(), radix: 16));
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  /// Конвертировать цвет в hex строку
  static String toHex(Color color, {bool includeAlpha = false}) {
    if (includeAlpha) {
      return '#${color.value.toRadixString(16).padLeft(8, '0')}';
    }
    return '#${color.value.toRadixString(16).substring(2)}';
  }

  /// Создать Material Color из цвета
  static MaterialColor createMaterialColor(Color color) {
    final strengths = <double>[0.05, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9];
    final swatch = <int, Color>{};
    final r = color.red;
    final g = color.green;
    final b = color.blue;

    for (final strength in strengths) {
      final ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }
    return MaterialColor(color.value, swatch);
  }
}

