import 'dart:io';
import 'package:flutter/foundation.dart';

/// Утилиты для работы с платформами
class PlatformUtils {
  /// Получить информацию о платформе
  static String getPlatformInfo() {
    if (kIsWeb) {
      return 'Web';
    } else if (Platform.isAndroid) {
      return 'Android ${Platform.operatingSystemVersion}';
    } else if (Platform.isIOS) {
      return 'iOS ${Platform.operatingSystemVersion}';
    } else if (Platform.isWindows) {
      return 'Windows ${Platform.operatingSystemVersion}';
    } else if (Platform.isMacOS) {
      return 'macOS ${Platform.operatingSystemVersion}';
    } else if (Platform.isLinux) {
      return 'Linux ${Platform.operatingSystemVersion}';
    }
    return 'Unknown';
  }

  /// Проверить, является ли платформа мобильной
  static bool get isMobile => !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  /// Проверить, является ли платформа десктопной
  static bool get isDesktop =>
      !kIsWeb && (Platform.isWindows || Platform.isMacOS || Platform.isLinux);

  /// Проверить, является ли платформа веб
  static bool get isWeb => kIsWeb;

  /// Получить версию приложения (нужно добавить package_info_plus)
  static Future<String> getAppVersion() async {
    // TODO: Use package_info_plus to get version
    return '1.0.0';
  }

  /// Получить build number
  static Future<String> getBuildNumber() async {
    // TODO: Use package_info_plus to get build number
    return '1';
  }
}

