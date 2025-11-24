import 'dart:convert';

/// Утилиты для работы с JSON
class JsonUtils {
  /// Безопасно парсить JSON
  static Map<String, dynamic>? parseJson(String jsonString) {
    try {
      return jsonDecode(jsonString) as Map<String, dynamic>?;
    } catch (e) {
      return null;
    }
  }

  /// Безопасно парсить JSON список
  static List<dynamic>? parseJsonList(String jsonString) {
    try {
      return jsonDecode(jsonString) as List<dynamic>?;
    } catch (e) {
      return null;
    }
  }

  /// Конвертировать объект в JSON строку
  static String? toJsonString(dynamic object) {
    try {
      return jsonEncode(object);
    } catch (e) {
      return null;
    }
  }

  /// Красиво форматировать JSON
  static String? prettyPrint(dynamic object) {
    try {
      const encoder = JsonEncoder.withIndent('  ');
      return encoder.convert(object);
    } catch (e) {
      return null;
    }
  }

  /// Получить значение из JSON по пути
  static dynamic getValueByPath(Map<String, dynamic> json, String path) {
    final keys = path.split('.');
    dynamic current = json;

    for (final key in keys) {
      if (current is Map<String, dynamic>) {
        current = current[key];
        if (current == null) return null;
      } else {
        return null;
      }
    }

    return current;
  }

  /// Установить значение в JSON по пути
  static bool setValueByPath(
    Map<String, dynamic> json,
    String path,
    dynamic value,
  ) {
    try {
      final keys = path.split('.');
      Map<String, dynamic> current = json;

      for (int i = 0; i < keys.length - 1; i++) {
        final key = keys[i];
        if (!current.containsKey(key)) {
          current[key] = <String, dynamic>{};
        }
        current = current[key] as Map<String, dynamic>;
      }

      current[keys.last] = value;
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Удалить значение из JSON по пути
  static bool removeValueByPath(Map<String, dynamic> json, String path) {
    try {
      final keys = path.split('.');
      Map<String, dynamic> current = json;

      for (int i = 0; i < keys.length - 1; i++) {
        final key = keys[i];
        if (!current.containsKey(key)) {
          return false;
        }
        current = current[key] as Map<String, dynamic>;
      }

      current.remove(keys.last);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Объединить два JSON объекта
  static Map<String, dynamic> merge(
    Map<String, dynamic> json1,
    Map<String, dynamic> json2,
  ) {
    return {...json1, ...json2};
  }

  /// Глубокое копирование JSON
  static Map<String, dynamic> deepCopy(Map<String, dynamic> json) {
    return parseJson(toJsonString(json)!) ?? {};
  }

  /// Проверить, является ли строка валидным JSON
  static bool isValidJson(String jsonString) {
    try {
      jsonDecode(jsonString);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Извлечь все ключи из JSON
  static List<String> getAllKeys(Map<String, dynamic> json) {
    final keys = <String>[];
    
    void extractKeys(dynamic value, String prefix) {
      if (value is Map<String, dynamic>) {
        for (final entry in value.entries) {
          final key = prefix.isEmpty ? entry.key : '$prefix.${entry.key}';
          keys.add(key);
          extractKeys(entry.value, key);
        }
      } else if (value is List) {
        for (int i = 0; i < value.length; i++) {
          extractKeys(value[i], '$prefix[$i]');
        }
      }
    }

    extractKeys(json, '');
    return keys;
  }
}

