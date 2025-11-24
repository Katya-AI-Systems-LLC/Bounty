import 'package:local_auth/local_auth.dart';
import 'package:flutter/services.dart';

/// Сервис для биометрической аутентификации
class BiometricService {
  final LocalAuthentication _localAuth = LocalAuthentication();

  /// Проверить доступность биометрии
  Future<bool> isAvailable() async {
    try {
      return await _localAuth.canCheckBiometrics ||
          await _localAuth.isDeviceSupported();
    } catch (e) {
      return false;
    }
  }

  /// Получить доступные типы биометрии
  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _localAuth.getAvailableBiometrics();
    } catch (e) {
      return [];
    }
  }

  /// Аутентификация с биометрией
  Future<bool> authenticate({
    String reason = 'Please authenticate to continue',
    bool useErrorDialogs = true,
    bool stickyAuth = true,
  }) async {
    try {
      return await _localAuth.authenticate(
        localizedReason: reason,
        options: AuthenticationOptions(
          useErrorDialogs: useErrorDialogs,
          stickyAuth: stickyAuth,
        ),
      );
    } on PlatformException catch (e) {
      // Handle platform exceptions
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Остановить аутентификацию
  Future<bool> stopAuthentication() async {
    try {
      return await _localAuth.stopAuthentication();
    } catch (e) {
      return false;
    }
  }

  /// Проверить, поддерживается ли устройство
  Future<bool> isDeviceSupported() async {
    try {
      return await _localAuth.isDeviceSupported();
    } catch (e) {
      return false;
    }
  }
}

