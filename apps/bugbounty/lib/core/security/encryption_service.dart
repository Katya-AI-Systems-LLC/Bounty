import 'package:encrypt/encrypt.dart';
import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Сервис для шифрования данных
class EncryptionService {
  static const String _keyName = 'encryption_key';
  final FlutterSecureStorage _secureStorage;
  late final Encrypter _encrypter;

  EncryptionService(this._secureStorage) {
    _initializeEncrypter();
  }

  /// Инициализация шифратора
  Future<void> _initializeEncrypter() async {
    String? keyString = await _secureStorage.read(key: _keyName);
    
    if (keyString == null) {
      final key = Key.fromSecureRandom(32);
      keyString = key.base64;
      await _secureStorage.write(key: _keyName, value: keyString);
    }

    final key = Key.fromBase64(keyString);
    final iv = IV.fromLength(16);
    _encrypter = Encrypter(AES(key));
  }

  /// Зашифровать данные
  String encrypt(String plainText) {
    final iv = IV.fromLength(16);
    final encrypted = _encrypter.encrypt(plainText, iv: iv);
    return '${iv.base64}:${encrypted.base64}';
  }

  /// Расшифровать данные
  String decrypt(String encryptedText) {
    final parts = encryptedText.split(':');
    if (parts.length != 2) {
      throw Exception('Invalid encrypted text format');
    }

    final iv = IV.fromBase64(parts[0]);
    final encrypted = Encrypted.fromBase64(parts[1]);
    return _encrypter.decrypt(encrypted, iv: iv);
  }

  /// Зашифровать JSON объект
  String encryptJson(Map<String, dynamic> json) {
    final jsonString = jsonEncode(json);
    return encrypt(jsonString);
  }

  /// Расшифровать JSON объект
  Map<String, dynamic> decryptJson(String encryptedJson) {
    final decrypted = decrypt(encryptedJson);
    return jsonDecode(decrypted) as Map<String, dynamic>;
  }
}

