import 'package:permission_handler/permission_handler.dart';

/// Помощник для работы с разрешениями
class PermissionHelper {
  /// Запросить разрешение
  static Future<bool> requestPermission(Permission permission) async {
    final status = await permission.request();
    return status.isGranted;
  }

  /// Проверить статус разрешения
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

  /// Проверить, нужно ли показать объяснение
  static Future<bool> shouldShowRequestRationale(Permission permission) async {
    final status = await permission.status;
    return status.isDenied || status.isLimited;
  }

  /// Открыть настройки приложения
  static Future<bool> openAppSettings() async {
    return await openAppSettings();
  }

  /// Проверить, разрешено ли разрешение
  static Future<bool> isGranted(Permission permission) async {
    return await checkPermission(permission);
  }

  /// Проверить, отклонено ли разрешение
  static Future<bool> isDenied(Permission permission) async {
    final status = await permission.status;
    return status.isDenied;
  }

  /// Проверить, заблокировано ли разрешение
  static Future<bool> isPermanentlyDenied(Permission permission) async {
    final status = await permission.status;
    return status.isPermanentlyDenied;
  }
}

