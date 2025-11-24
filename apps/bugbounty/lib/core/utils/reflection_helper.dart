/// Помощник для рефлексии (ограниченная поддержка в Dart)
class ReflectionHelper {
  /// Получить имя класса
  static String getClassName(dynamic object) {
    return object.runtimeType.toString();
  }

  /// Проверить, является ли объект экземпляром типа
  static bool isInstanceOf<T>(dynamic object) {
    return object is T;
  }

  /// Получить все свойства объекта как Map
  static Map<String, dynamic>? toMap(dynamic object) {
    try {
      if (object is Map) {
        return Map<String, dynamic>.from(object);
      }
      // Для обычных объектов нужно использовать toJson, если он есть
      if (object.toString().contains('{') && object.toString().contains('}')) {
        // Простая попытка парсинга
        return null;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Клонировать объект (поверхностное копирование)
  static T? clone<T>(T object) {
    if (object is Map) {
      return Map<T, dynamic>.from(object) as T;
    }
    if (object is List) {
      return List<T>.from(object) as T;
    }
    return object;
  }
}

