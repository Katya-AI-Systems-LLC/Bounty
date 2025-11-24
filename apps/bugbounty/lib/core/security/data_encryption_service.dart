import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../utils/result.dart';

/// Сервис шифрования данных
class DataEncryptionService {
  final FlutterSecureStorage _secureStorage;
  static const String _keyStorageKey = 'encryption_key';

  DataEncryptionService({
    FlutterSecureStorage? secureStorage,
  }) : _secureStorage = secureStorage ?? const FlutterSecureStorage();

  /// Получить или создать ключ шифрования
  Future<Result<encrypt.Key>> _getOrCreateKey() async {
    try {
      final keyString = await _secureStorage.read(key: _keyStorageKey);

      if (keyString != null) {
        return success(encrypt.Key.fromBase64(keyString));
      }

      // Создать новый ключ
      final key = encrypt.Key.fromSecureRandom(32);
      await _secureStorage.write(
        key: _keyStorageKey,
        value: key.base64,
      );

      return success(key);
    } catch (e) {
      return failure('Failed to get encryption key: ${e.toString()}');
    }
  }

  /// Получить IV (Initialization Vector)
  encrypt.IV _getIV() {
    return encrypt.IV.fromSecureRandom(16);
  }

  /// Зашифровать данные
  Future<Result<String>> encryptData(String data) async {
    try {
      final keyResult = await _getOrCreateKey();
      if (keyResult.isFailure) {
        return failure(keyResult.errorMessage ?? 'Failed to get key');
      }

      final key = keyResult.value!;
      final iv = _getIV();
      final encrypter = encrypt.Encrypter(encrypt.AES(key));

      final encrypted = encrypter.encrypt(data, iv: iv);

      // Сохранить IV вместе с зашифрованными данными
      final result = {
        'data': encrypted.base64,
        'iv': iv.base64,
      };

      return success(jsonEncode(result));
    } catch (e) {
      return failure('Encryption failed: ${e.toString()}');
    }
  }

  /// Расшифровать данные
  Future<Result<String>> decryptData(String encryptedData) async {
    try {
      final keyResult = await _getOrCreateKey();
      if (keyResult.isFailure) {
        return failure(keyResult.errorMessage ?? 'Failed to get key');
      }

      final key = keyResult.value!;
      final dataMap = jsonDecode(encryptedData) as Map<String, dynamic>;

      final encrypted = encrypt.Encrypted.fromBase64(dataMap['data'] as String);
      final iv = encrypt.IV.fromBase64(dataMap['iv'] as String);

      final encrypter = encrypt.Encrypter(encrypt.AES(key));
      final decrypted = encrypter.decrypt(encrypted, iv: iv);

      return success(decrypted);
    } catch (e) {
      return failure('Decryption failed: ${e.toString()}');
    }
  }

  /// Хешировать данные (SHA-256)
  Result<String> hashData(String data) {
    try {
      final bytes = utf8.encode(data);
      final digest = sha256.convert(bytes);
      return success(digest.toString());
    } catch (e) {
      return failure('Hashing failed: ${e.toString()}');
    }
  }

  /// Хешировать данные с солью
  Result<String> hashDataWithSalt(String data, String salt) {
    try {
      final saltedData = '$data$salt';
      return hashData(saltedData);
    } catch (e) {
      return failure('Hashing with salt failed: ${e.toString()}');
    }
  }

  /// Создать случайную соль
  String generateSalt({int length = 32}) {
    final random = encrypt.Key.fromSecureRandom(length);
    return random.base64;
  }

  /// Проверить целостность данных
  Future<Result<bool>> verifyIntegrity({
    required String data,
    required String hash,
  }) async {
    try {
      final computedHash = hashData(data);
      if (computedHash.isFailure) {
        return failure('Failed to compute hash');
      }

      return success(computedHash.value == hash);
    } catch (e) {
      return failure('Integrity check failed: ${e.toString()}');
    }
  }

  /// Зашифровать файл
  Future<Result<String>> encryptFile(String filePath) async {
    try {
      // TODO: Implement file encryption
      return failure('File encryption not implemented');
    } catch (e) {
      return failure('File encryption failed: ${e.toString()}');
    }
  }

  /// Расшифровать файл
  Future<Result<String>> decryptFile(String encryptedFilePath) async {
    try {
      // TODO: Implement file decryption
      return failure('File decryption not implemented');
    } catch (e) {
      return failure('File decryption failed: ${e.toString()}');
    }
  }
}

// Провайдер уже определен в dependency_injection.dart

