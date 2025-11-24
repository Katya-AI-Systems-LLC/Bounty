import 'dart:convert';

/// Расширенные утилиты для работы с JSON
class JsonUtilsAdvanced {
  /// Безопасный парсинг JSON
  static Map<String, dynamic>? safeParse(String jsonString) {
    try {
      return jsonDecode(jsonString) as Map<String, dynamic>?;
    } catch (e) {
      return null;
    }
  }

  /// Безопасный парсинг JSON списка
  static List<dynamic>? safeParseList(String jsonString) {
    try {
      return jsonDecode(jsonString) as List<dynamic>?;
    } catch (e) {
      return null;
    }
  }

  /// Преобразование объекта в JSON строку
  static String? toJsonString(dynamic object) {
    try {
      return jsonEncode(object);
    } catch (e) {
      return null;
    }
  }

  /// Получить значение по пути (например, "user.name")
  static dynamic getValueByPath(Map<String, dynamic> json, String path) {
    final keys = path.split('.');
    dynamic value = json;

    for (final key in keys) {
      if (value is Map<String, dynamic>) {
        value = value[key];
      } else {
        return null;
      }
    }

    return value;
  }

  /// Установить значение по пути
  static void setValueByPath(Map<String, dynamic> json, String path, dynamic value) {
    final keys = path.split('.');
    dynamic current = json;

    for (int i = 0; i < keys.length - 1; i++) {
      final key = keys[i];
      if (current[key] is! Map<String, dynamic>) {
        current[key] = <String, dynamic>{};
      }
      current = current[key];
    }

    current[keys.last] = value;
  }

  /// Удалить значение по пути
  static void removeValueByPath(Map<String, dynamic> json, String path) {
    final keys = path.split('.');
    dynamic current = json;

    for (int i = 0; i < keys.length - 1; i++) {
      final key = keys[i];
      if (current[key] is! Map<String, dynamic>) {
        return;
      }
      current = current[key];
    }

    current.remove(keys.last);
  }

  /// Проверить существование пути
  static bool hasPath(Map<String, dynamic> json, String path) {
    return getValueByPath(json, path) != null;
  }

  /// Объединить два JSON объекта
  static Map<String, dynamic> merge(
    Map<String, dynamic> json1,
    Map<String, dynamic> json2,
  ) {
    final result = Map<String, dynamic>.from(json1);
    json2.forEach((key, value) {
      if (value is Map<String, dynamic> && result[key] is Map<String, dynamic>) {
        result[key] = merge(result[key] as Map<String, dynamic>, value);
      } else {
        result[key] = value;
      }
    });
    return result;
  }

  /// Получить все ключи рекурсивно
  static List<String> getAllKeys(Map<String, dynamic> json, {String prefix = ''}) {
    final keys = <String>[];
    json.forEach((key, value) {
      final fullKey = prefix.isEmpty ? key : '$prefix.$key';
      keys.add(fullKey);
      if (value is Map<String, dynamic>) {
        keys.addAll(getAllKeys(value, prefix: fullKey));
      }
    });
    return keys;
  }

  /// Фильтровать JSON по ключам
  static Map<String, dynamic> filterKeys(
    Map<String, dynamic> json,
    List<String> allowedKeys,
  ) {
    final result = <String, dynamic>{};
    json.forEach((key, value) {
      if (allowedKeys.contains(key)) {
        result[key] = value;
      }
    });
    return result;
  }

  /// Преобразовать JSON в плоскую структуру
  static Map<String, dynamic> flatten(Map<String, dynamic> json, {String prefix = ''}) {
    final result = <String, dynamic>{};
    json.forEach((key, value) {
      final fullKey = prefix.isEmpty ? key : '$prefix.$key';
      if (value is Map<String, dynamic>) {
        result.addAll(flatten(value, prefix: fullKey));
      } else {
        result[fullKey] = value;
      }
    });
    return result;
  }

  /// Преобразовать плоскую структуру в вложенную
  static Map<String, dynamic> unflatten(Map<String, dynamic> flatJson) {
    final result = <String, dynamic>{};
    flatJson.forEach((key, value) {
      setValueByPath(result, key, value);
    });
    return result;
  }

  /// Сравнить два JSON объекта
  static bool areEqual(Map<String, dynamic> json1, Map<String, dynamic> json2) {
    return jsonEncode(json1) == jsonEncode(json2);
  }

  /// Клонировать JSON объект
  static Map<String, dynamic> clone(Map<String, dynamic> json) {
    return jsonDecode(jsonEncode(json)) as Map<String, dynamic>;
  }

  /// Валидация JSON структуры
  static bool validateStructure(
    Map<String, dynamic> json,
    Map<String, Type> requiredFields,
  ) {
    for (final entry in requiredFields.entries) {
      final value = json[entry.key];
      if (value == null || value.runtimeType != entry.value) {
        return false;
      }
    }
    return true;
  }

  /// Преобразовать список объектов в JSON
  static List<Map<String, dynamic>> listToJson(List<dynamic> list) {
    return list.map((item) {
      if (item is Map<String, dynamic>) {
        return item;
      } else {
        return jsonDecode(jsonEncode(item)) as Map<String, dynamic>;
      }
    }).toList();
  }
}

