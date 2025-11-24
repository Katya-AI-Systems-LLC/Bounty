import '../utils/json_utils.dart';
import '../utils/transform_helper.dart';

/// Расширения для Map
extension MapExtensions<K, V> on Map<K, V> {
  /// Получить значение по пути
  dynamic getValueByPath(String path) {
    if (this is Map<String, dynamic>) {
      return JsonUtils.getValueByPath(this as Map<String, dynamic>, path);
    }
    return null;
  }

  /// Установить значение по пути
  bool setValueByPath(String path, dynamic value) {
    if (this is Map<String, dynamic>) {
      return JsonUtils.setValueByPath(this as Map<String, dynamic>, path, value);
    }
    return false;
  }

  /// Удалить значение по пути
  bool removeValueByPath(String path) {
    if (this is Map<String, dynamic>) {
      return JsonUtils.removeValueByPath(this as Map<String, dynamic>, path);
    }
    return false;
  }

  /// Объединить с другим Map
  Map<K, V> merge(Map<K, V> other) {
    if (this is Map<String, dynamic> && other is Map<String, dynamic>) {
      return JsonUtils.merge(
        this as Map<String, dynamic>,
        other as Map<String, dynamic>,
      ) as Map<K, V>;
    }
    return {...this, ...other};
  }

  /// Глубокое копирование
  Map<K, V> get deepCopy {
    if (this is Map<String, dynamic>) {
      return JsonUtils.deepCopy(this as Map<String, dynamic>) as Map<K, V>;
    }
    return Map<K, V>.from(this);
  }

  /// Получить все ключи
  List<String> get allKeys {
    if (this is Map<String, dynamic>) {
      return JsonUtils.getAllKeys(this as Map<String, dynamic>);
    }
    return keys.map((k) => k.toString()).toList();
  }

  /// Преобразовать в JSON строку
  String? toJsonString() => JsonUtils.toJsonString(this);

  /// Красиво форматировать JSON
  String? toPrettyJson() => JsonUtils.prettyPrint(this);
}

