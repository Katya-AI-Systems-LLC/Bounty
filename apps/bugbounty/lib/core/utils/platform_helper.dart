import 'dart:io';
import 'package:flutter/foundation.dart';

/// Помощник для работы с платформами
class PlatformHelper {
  /// Проверить, является ли платформа Android
  static bool get isAndroid => !kIsWeb && Platform.isAndroid;

  /// Проверить, является ли платформа iOS
  static bool get isIOS => !kIsWeb && Platform.isIOS;

  /// Проверить, является ли платформа Windows
  static bool get isWindows => !kIsWeb && Platform.isWindows;

  /// Проверить, является ли платформа macOS
  static bool get isMacOS => !kIsWeb && Platform.isMacOS;

  /// Проверить, является ли платформа Linux
  static bool get isLinux => !kIsWeb && Platform.isLinux;

  /// Проверить, является ли платформа Web
  static bool get isWeb => kIsWeb;

  /// Проверить, является ли платформа мобильной
  static bool get isMobile => isAndroid || isIOS;

  /// Проверить, является ли платформа десктопной
  static bool get isDesktop => isWindows || isMacOS || isLinux;

  /// Получить имя платформы
  static String get platformName {
    if (isWeb) return 'Web';
    if (isAndroid) return 'Android';
    if (isIOS) return 'iOS';
    if (isWindows) return 'Windows';
    if (isMacOS) return 'macOS';
    if (isLinux) return 'Linux';
    return 'Unknown';
  }

  /// Получить версию операционной системы
  static String get osVersion => Platform.operatingSystemVersion;

  /// Получить количество процессоров
  static int get processorCount => Platform.numberOfProcessors;
}

