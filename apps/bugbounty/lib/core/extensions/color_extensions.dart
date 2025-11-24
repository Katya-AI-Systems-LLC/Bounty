import '../utils/color_utils.dart';
import 'package:flutter/material.dart';

/// Расширения для Color
extension ColorExtensions on Color {
  /// Конвертировать в hex
  String toHex({bool includeAlpha = false}) => ColorUtils.colorToHex(this, includeAlpha: includeAlpha);

  /// Получить контрастный цвет
  Color get contrastColor => ColorUtils.getContrastColor(this);

  /// Затемнить
  Color darken([double amount = 0.1]) => ColorUtils.darken(this, amount);

  /// Осветлить
  Color lighten([double amount = 0.1]) => ColorUtils.lighten(this, amount);

  /// Смешать с другим цветом
  Color blend(Color other, double ratio) => ColorUtils.blendColors(this, other, ratio);

  /// Проверить, является ли светлым
  bool get isLight => ColorUtils.isLightColor(this);

  /// Проверить, является ли темным
  bool get isDark => ColorUtils.isDarkColor(this);
}

/// Расширения для String (hex to color)
extension StringColorExtensions on String {
  /// Конвертировать hex в Color
  Color? toColor() => ColorUtils.hexToColor(this);
}
