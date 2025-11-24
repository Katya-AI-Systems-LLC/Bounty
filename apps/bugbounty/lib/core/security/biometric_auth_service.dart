import 'package:local_auth/local_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../utils/result.dart';

/// Сервис биометрической аутентификации
class BiometricAuthService {
  final LocalAuthentication _localAuth;

  BiometricAuthService({
    LocalAuthentication? localAuth,
  }) : _localAuth = localAuth ?? LocalAuthentication();

  /// Проверить доступность биометрии
  Future<Result<bool>> checkBiometricsAvailable() async {
    try {
      final isAvailable = await _localAuth.canCheckBiometrics;
      final isDeviceSupported = await _localAuth.isDeviceSupported();

      return success(isAvailable && isDeviceSupported);
    } catch (e) {
      return failure('Failed to check biometrics: ${e.toString()}');
    }
  }

  /// Получить список доступных типов биометрии
  Future<Result<List<BiometricType>>> getAvailableBiometrics() async {
    try {
      final availableBiometrics = await _localAuth.getAvailableBiometrics();
      return success(availableBiometrics);
    } catch (e) {
      return failure('Failed to get available biometrics: ${e.toString()}');
    }
  }

  /// Аутентификация с биометрией
  Future<Result<bool>> authenticate({
    String reason = 'Please authenticate to continue',
    bool useErrorDialogs = true,
    bool stickyAuth = true,
  }) async {
    try {
      final isAvailable = await checkBiometricsAvailable();
      if (!isAvailable.value ?? false) {
        return failure('Biometrics not available');
      }

      final didAuthenticate = await _localAuth.authenticate(
        localizedReason: reason,
        options: AuthenticationOptions(
          useErrorDialogs: useErrorDialogs,
          stickyAuth: stickyAuth,
        ),
      );

      return success(didAuthenticate);
    } catch (e) {
      return failure('Authentication failed: ${e.toString()}');
    }
  }

  /// Аутентификация с биометрией (с опциями)
  Future<Result<bool>> authenticateWithOptions({
    required String reason,
    bool useErrorDialogs = true,
    bool stickyAuth = true,
    bool biometricOnly = false,
  }) async {
    try {
      final isAvailable = await checkBiometricsAvailable();
      if (!isAvailable.value ?? false) {
        return failure('Biometrics not available');
      }

      final didAuthenticate = await _localAuth.authenticate(
        localizedReason: reason,
        options: AuthenticationOptions(
          useErrorDialogs: useErrorDialogs,
          stickyAuth: stickyAuth,
          biometricOnly: biometricOnly,
        ),
      );

      return success(didAuthenticate);
    } catch (e) {
      return failure('Authentication failed: ${e.toString()}');
    }
  }

  /// Остановить аутентификацию
  Future<Result<void>> stopAuthentication() async {
    try {
      await _localAuth.stopAuthentication();
      return success(null);
    } catch (e) {
      return failure('Failed to stop authentication: ${e.toString()}');
    }
  }
}

// Провайдер уже определен в dependency_injection.dart

