import 'package:permission_handler/permission_handler.dart';

/// Утилиты для работы с разрешениями
class PermissionUtils {
  /// Запросить разрешение
  static Future<bool> requestPermission(Permission permission) async {
    final status = await permission.request();
    return status.isGranted;
  }

  /// Проверить разрешение
  static Future<bool> checkPermission(Permission permission) async {
    final status = await permission.status;
    return status.isGranted;
  }

  /// Запросить несколько разрешений
  static Future<Map<Permission, PermissionStatus>> requestPermissions(
    List<Permission> permissions,
  ) async {
    return await permissions.request();
  }

  /// Открыть настройки приложения
  static Future<bool> openAppSettings() async {
    return await openAppSettings();
  }

  /// Проверить, должны ли показать объяснение
  static Future<bool> shouldShowRequestRationale(Permission permission) async {
    final status = await permission.status;
    return status.isDenied;
  }
}

