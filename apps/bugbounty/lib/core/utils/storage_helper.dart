import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Помощник для работы с хранилищем
class StorageHelper {
  static SharedPreferences? _prefs;
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  /// Инициализировать хранилище
  static Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // SharedPreferences методы

  /// Сохранить строку
  static Future<bool> saveString(String key, String value) async {
    return await _prefs?.setString(key, value) ?? false;
  }

  /// Получить строку
  static String? getString(String key) {
    return _prefs?.getString(key);
  }

  /// Сохранить число
  static Future<bool> saveInt(String key, int value) async {
    return await _prefs?.setInt(key, value) ?? false;
  }

  /// Получить число
  static int? getInt(String key) {
    return _prefs?.getInt(key);
  }

  /// Сохранить булево значение
  static Future<bool> saveBool(String key, bool value) async {
    return await _prefs?.setBool(key, value) ?? false;
  }

  /// Получить булево значение
  static bool? getBool(String key) {
    return _prefs?.getBool(key);
  }

  /// Сохранить список строк
  static Future<bool> saveStringList(String key, List<String> value) async {
    return await _prefs?.setStringList(key, value) ?? false;
  }

  /// Получить список строк
  static List<String>? getStringList(String key) {
    return _prefs?.getStringList(key);
  }

  /// Удалить значение
  static Future<bool> remove(String key) async {
    return await _prefs?.remove(key) ?? false;
  }

  /// Очистить все значения
  static Future<bool> clear() async {
    return await _prefs?.clear() ?? false;
  }

  // Secure Storage методы

  /// Сохранить безопасную строку
  static Future<void> saveSecureString(String key, String value) async {
    await _secureStorage.write(key: key, value: value);
  }

  /// Получить безопасную строку
  static Future<String?> getSecureString(String key) async {
    return await _secureStorage.read(key: key);
  }

  /// Удалить безопасную строку
  static Future<void> removeSecureString(String key) async {
    await _secureStorage.delete(key: key);
  }

  /// Очистить все безопасные значения
  static Future<void> clearSecure() async {
    await _secureStorage.deleteAll();
  }

  /// Проверить, существует ли ключ
  static bool containsKey(String key) {
    return _prefs?.containsKey(key) ?? false;
  }

  /// Получить все ключи
  static Set<String> getAllKeys() {
    return _prefs?.getKeys() ?? {};
  }
}

