import 'dart:convert';
import '../utils/json_utils.dart';

/// Mixin для сериализуемых объектов
mixin SerializableMixin {
  /// Сериализовать в Map
  Map<String, dynamic> toJson();

  /// Сериализовать в JSON строку
  String toJsonString() {
    return JsonUtils.toJsonString(toJson()) ?? '{}';
  }

  /// Красиво форматировать JSON
  String toPrettyJson() {
    return JsonUtils.prettyPrint(toJson()) ?? '{}';
  }
}

/// Mixin для десериализуемых объектов
mixin DeserializableMixin<T> {
  /// Десериализовать из Map
  T fromJson(Map<String, dynamic> json);

  /// Десериализовать из JSON строки
  T fromJsonString(String jsonString) {
    final json = JsonUtils.parseJson(jsonString);
    if (json == null) {
      throw FormatException('Invalid JSON string');
    }
    return fromJson(json);
  }
}

