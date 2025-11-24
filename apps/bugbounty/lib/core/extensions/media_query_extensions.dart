import 'package:flutter/material.dart';

/// Расширения для MediaQueryData
extension MediaQueryDataExtensions on MediaQueryData {
  /// Получить ширину экрана
  double get width => size.width;

  /// Получить высоту экрана
  double get height => size.height;

  /// Получить диагональ экрана
  double get diagonal => size.width * size.width + size.height * size.height;

  /// Проверить, является ли мобильным
  bool get isMobile => size.width < 600;

  /// Проверить, является ли планшетом
  bool get isTablet => size.width >= 600 && size.width < 1200;

  /// Проверить, является ли десктопом
  bool get isDesktop => size.width >= 1200;

  /// Получить ориентацию
  Orientation get orientation => this.orientation;

  /// Проверить, является ли портретной
  bool get isPortrait => orientation == Orientation.portrait;

  /// Проверить, является ли альбомной
  bool get isLandscape => orientation == Orientation.landscape;

  /// Получить масштаб текста
  double get textScaleFactor => this.textScaleFactor;

  /// Получить яркость
  Brightness get brightness => this.brightness;

  /// Проверить, является ли темной
  bool get isDark => brightness == Brightness.dark;

  /// Проверить, является ли светлой
  bool get isLight => brightness == Brightness.light;
}

