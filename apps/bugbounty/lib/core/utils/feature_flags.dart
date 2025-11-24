import 'package:shared_preferences/shared_preferences.dart';

/// Управление feature flags
class FeatureFlags {
  final SharedPreferences _prefs;
  final Map<String, bool> _defaults = {};

  FeatureFlags(this._prefs);

  /// Установить значение по умолчанию
  void setDefault(String flag, bool value) {
    _defaults[flag] = value;
  }

  /// Получить значение флага
  bool isEnabled(String flag) {
    return _prefs.getBool('feature_$flag') ?? _defaults[flag] ?? false;
  }

  /// Включить флаг
  Future<void> enable(String flag) async {
    await _prefs.setBool('feature_$flag', true);
  }

  /// Выключить флаг
  Future<void> disable(String flag) async {
    await _prefs.setBool('feature_$flag', false);
  }

  /// Установить значение флага
  Future<void> set(String flag, bool value) async {
    await _prefs.setBool('feature_$flag', value);
  }
}

