import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';

/// Продвинутый сервис кэширования
class CacheServiceAdvanced {
  final Map<String, Box> _boxes = {};

  /// Открыть или получить box
  Future<Box> _getBox(String boxName) async {
    if (_boxes.containsKey(boxName)) {
      return _boxes[boxName]!;
    }

    if (!Hive.isBoxOpen(boxName)) {
      await Hive.openBox(boxName);
    }

    final box = Hive.box(boxName);
    _boxes[boxName] = box;
    return box;
  }

  /// Сохранить данные
  Future<void> set<T>(String boxName, String key, T value) async {
    final box = await _getBox(boxName);
    await box.put(key, value);
  }

  /// Получить данные
  T? get<T>(String boxName, String key) {
    final box = Hive.box(boxName);
    return box.get(key) as T?;
  }

  /// Получить данные с дефолтным значением
  T getOrDefault<T>(String boxName, String key, T defaultValue) {
    final value = get<T>(boxName, key);
    return value ?? defaultValue;
  }

  /// Удалить данные
  Future<void> delete(String boxName, String key) async {
    final box = await _getBox(boxName);
    await box.delete(key);
  }

  /// Очистить box
  Future<void> clear(String boxName) async {
    final box = await _getBox(boxName);
    await box.clear();
  }

  /// Получить все ключи
  List<String> getAllKeys(String boxName) {
    final box = Hive.box(boxName);
    return box.keys.map((k) => k.toString()).toList();
  }

  /// Получить все значения
  Map<String, dynamic> getAll(String boxName) {
    final box = Hive.box(boxName);
    final map = <String, dynamic>{};
    for (var key in box.keys) {
      map[key.toString()] = box.get(key);
    }
    return map;
  }

  /// Проверить существование ключа
  bool containsKey(String boxName, String key) {
    final box = Hive.box(boxName);
    return box.containsKey(key);
  }

  /// Получить размер box
  int getSize(String boxName) {
    final box = Hive.box(boxName);
    return box.length;
  }

  /// Сохранить JSON
  Future<void> setJson(String boxName, String key, Map<String, dynamic> json) async {
    final jsonString = jsonEncode(json);
    await set<String>(boxName, key, jsonString);
  }

  /// Получить JSON
  Map<String, dynamic>? getJson(String boxName, String key) {
    final jsonString = get<String>(boxName, key);
    if (jsonString == null) return null;
    try {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  /// Сохранить список
  Future<void> setList<T>(String boxName, String key, List<T> list) async {
    final jsonString = jsonEncode(list);
    await set<String>(boxName, key, jsonString);
  }

  /// Получить список
  List<T>? getList<T>(String boxName, String key) {
    final jsonString = get<String>(boxName, key);
    if (jsonString == null) return null;
    try {
      final decoded = jsonDecode(jsonString) as List;
      return decoded.cast<T>();
    } catch (e) {
      return null;
    }
  }

  /// Увеличить счетчик
  Future<int> increment(String boxName, String key, {int by = 1}) async {
    final current = get<int>(boxName, key) ?? 0;
    final newValue = current + by;
    await set<int>(boxName, key, newValue);
    return newValue;
  }

  /// Уменьшить счетчик
  Future<int> decrement(String boxName, String key, {int by = 1}) async {
    final current = get<int>(boxName, key) ?? 0;
    final newValue = current - by;
    await set<int>(boxName, key, newValue);
    return newValue;
  }

  /// Добавить в список
  Future<void> addToList<T>(String boxName, String key, T item) async {
    final list = getList<T>(boxName, key) ?? [];
    list.add(item);
    await setList<T>(boxName, key, list);
  }

  /// Удалить из списка
  Future<void> removeFromList<T>(String boxName, String key, T item) async {
    final list = getList<T>(boxName, key) ?? [];
    list.remove(item);
    await setList<T>(boxName, key, list);
  }

  /// Очистить все boxes
  Future<void> clearAll() async {
    for (var boxName in _boxes.keys) {
      await clear(boxName);
    }
  }

  /// Закрыть box
  Future<void> closeBox(String boxName) async {
    if (_boxes.containsKey(boxName)) {
      await _boxes[boxName]!.close();
      _boxes.remove(boxName);
    }
  }

  /// Закрыть все boxes
  Future<void> closeAll() async {
    for (var box in _boxes.values) {
      await box.close();
    }
    _boxes.clear();
  }
}

