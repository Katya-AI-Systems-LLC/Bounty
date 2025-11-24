import 'dart:io';
import 'package:flutter/foundation.dart';

/// Информация об устройстве
class DeviceInfo {
  /// Получить платформу
  static String get platform {
    if (kIsWeb) return 'Web';
    if (Platform.isAndroid) return 'Android';
    if (Platform.isIOS) return 'iOS';
    if (Platform.isWindows) return 'Windows';
    if (Platform.isMacOS) return 'macOS';
    if (Platform.isLinux) return 'Linux';
    return 'Unknown';
  }

  /// Проверить, является ли платформа мобильной
  static bool get isMobile {
    return Platform.isAndroid || Platform.isIOS;
  }

  /// Проверить, является ли платформа десктопной
  static bool get isDesktop {
    return Platform.isWindows || Platform.isMacOS || Platform.isLinux;
  }

  /// Проверить, является ли платформа веб
  static bool get isWeb {
    return kIsWeb;
  }

  /// Проверить, является ли платформа Android
  static bool get isAndroid {
    return Platform.isAndroid;
  }

  /// Проверить, является ли платформа iOS
  static bool get isIOS {
    return Platform.isIOS;
  }

  /// Проверить, является ли платформа Windows
  static bool get isWindows {
    return Platform.isWindows;
  }

  /// Проверить, является ли платформа macOS
  static bool get isMacOS {
    return Platform.isMacOS;
  }

  /// Проверить, является ли платформа Linux
  static bool get isLinux {
    return Platform.isLinux;
  }

  /// Получить версию операционной системы
  static String get osVersion {
    return Platform.operatingSystemVersion;
  }

  /// Получить количество процессоров
  static int get processorCount {
    return Platform.numberOfProcessors;
  }

  /// Проверить, работает ли в режиме отладки
  static bool get isDebugMode {
    return kDebugMode;
  }

  /// Проверить, работает ли в режиме профилирования
  static bool get isProfileMode {
    return kProfileMode;
  }

  /// Проверить, работает ли в релизном режиме
  static bool get isReleaseMode {
    return kReleaseMode;
  }
}

