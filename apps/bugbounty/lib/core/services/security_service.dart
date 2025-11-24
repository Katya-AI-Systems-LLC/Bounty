import 'dart:async';
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import '../utils/result.dart';
import '../cache/cache_manager.dart';
import '../security/encryption_service.dart';

/// Продвинутый сервис безопасности
class SecurityService {
  final EncryptionService _encryptionService;
  final CacheManager _cacheManager;
  final Map<String, String> _sessionTokens = {};
  Timer? _tokenRefreshTimer;

  SecurityService({
    required EncryptionService encryptionService,
    required CacheManager cacheManager,
  })  : _encryptionService = encryptionService,
        _cacheManager = cacheManager;

  /// Инициализация сервиса
  Future<void> initialize() async {
    // Настроить автоматическое обновление токенов
    _tokenRefreshTimer = Timer.periodic(const Duration(minutes: 30), (_) {
      refreshTokens();
    });
  }

  /// Хеширование пароля
  Future<Result<String>> hashPassword(String password) async {
    try {
      final bytes = utf8.encode(password);
      final hash = sha256.convert(bytes);
      return success(hash.toString());
    } catch (e) {
      return failure('Failed to hash password: ${e.toString()}');
    }
  }

  /// Проверка пароля
  Future<Result<bool>> verifyPassword(
    String password,
    String hashedPassword,
  ) async {
    try {
      final hashResult = await hashPassword(password);
      if (hashResult.isFailure) {
        return failure(hashResult.failureOrNull!.message);
      }
      return success(hashResult.dataOrNull == hashedPassword);
    } catch (e) {
      return failure('Failed to verify password: ${e.toString()}');
    }
  }

  /// Генерация токена
  Future<Result<String>> generateToken({
    required String userId,
    Duration? expiration,
  }) async {
    try {
      final payload = {
        'user_id': userId,
        'issued_at': DateTime.now().toIso8601String(),
        'expires_at': (DateTime.now().add(expiration ?? const Duration(hours: 24)))
            .toIso8601String(),
      };

      final token = base64Encode(utf8.encode(jsonEncode(payload)));
      _sessionTokens[userId] = token;

      // Сохранить токен в безопасном хранилище
      await _cacheManager.set('token_$userId', token);

      return success(token);
    } catch (e) {
      return failure('Failed to generate token: ${e.toString()}');
    }
  }

  /// Валидация токена
  Future<Result<bool>> validateToken(String token) async {
    try {
      final payload = jsonDecode(utf8.decode(base64Decode(token)));
      final expiresAt = DateTime.parse(payload['expires_at'] as String);

      if (DateTime.now().isAfter(expiresAt)) {
        return success(false);
      }

      return success(true);
    } catch (e) {
      return failure('Failed to validate token: ${e.toString()}');
    }
  }

  /// Обновление токенов
  Future<void> refreshTokens() async {
    for (final entry in _sessionTokens.entries) {
      final validation = await validateToken(entry.value);
      if (validation.isSuccess && !validation.dataOrNull!) {
        // Токен истек, обновить
        await generateToken(userId: entry.key);
      }
    }
  }

  /// Шифрование данных
  Future<Result<String>> encryptData(String data) async {
    try {
      final encrypted = await _encryptionService.encrypt(data);
      return success(encrypted);
    } catch (e) {
      return failure('Failed to encrypt data: ${e.toString()}');
    }
  }

  /// Расшифровка данных
  Future<Result<String>> decryptData(String encryptedData) async {
    try {
      final decrypted = await _encryptionService.decrypt(encryptedData);
      return success(decrypted);
    } catch (e) {
      return failure('Failed to decrypt data: ${e.toString()}');
    }
  }

  /// Генерация безопасного ключа
  Future<Result<String>> generateSecureKey({int length = 32}) async {
    try {
      final key = encrypt.Key.fromSecureRandom(length);
      return success(key.base64);
    } catch (e) {
      return failure('Failed to generate secure key: ${e.toString()}');
    }
  }

  /// Генерация случайной строки
  String generateRandomString({int length = 16}) {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = DateTime.now().millisecondsSinceEpoch;
    final buffer = StringBuffer();

    for (int i = 0; i < length; i++) {
      buffer.write(chars[(random + i) % chars.length]);
    }

    return buffer.toString();
  }

  /// Проверка силы пароля
  Result<Map<String, dynamic>> checkPasswordStrength(String password) {
    final checks = <String, bool>{
      'length': password.length >= 8,
      'uppercase': password.contains(RegExp(r'[A-Z]')),
      'lowercase': password.contains(RegExp(r'[a-z]')),
      'numbers': password.contains(RegExp(r'[0-9]')),
      'special': password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]')),
    };

    final score = checks.values.where((v) => v).length;
    String strength;

    if (score < 3) {
      strength = 'weak';
    } else if (score < 5) {
      strength = 'medium';
    } else {
      strength = 'strong';
    }

    return success({
      'strength': strength,
      'score': score,
      'checks': checks,
    });
  }

  /// Валидация email
  bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  /// Валидация URL
  bool isValidUrl(String url) {
    try {
      Uri.parse(url);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Санитизация ввода
  String sanitizeInput(String input) {
    // Удалить потенциально опасные символы
    return input
        .replaceAll(RegExp(r'[<>"\']'), '')
        .replaceAll(RegExp(r'[\x00-\x1F\x7F]'), '')
        .trim();
  }

  /// Очистка ресурсов
  void dispose() {
    _tokenRefreshTimer?.cancel();
    _sessionTokens.clear();
  }
}

