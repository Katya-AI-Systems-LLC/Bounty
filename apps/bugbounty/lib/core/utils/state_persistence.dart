import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

/// Утилиты для сохранения состояния
class StatePersistence {
  final SharedPreferences _prefs;

  StatePersistence(this._prefs);

  /// Сохранить состояние
  Future<bool> saveState(String key, Map<String, dynamic> state) async {
    try {
      final json = jsonEncode(state);
      return await _prefs.setString(key, json);
    } catch (e) {
      return false;
    }
  }

  /// Загрузить состояние
  Map<String, dynamic>? loadState(String key) {
    try {
      final json = _prefs.getString(key);
      if (json == null) return null;
      return jsonDecode(json) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  /// Удалить состояние
  Future<bool> removeState(String key) async {
    return await _prefs.remove(key);
  }

  /// Очистить все состояния
  Future<bool> clearAllStates() async {
    return await _prefs.clear();
  }
}

