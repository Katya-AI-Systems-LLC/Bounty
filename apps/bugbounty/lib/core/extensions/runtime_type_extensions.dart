/// Расширения для RuntimeType
extension RuntimeTypeExtensions on Type {
  /// Получить имя типа без параметров
  String get simpleName {
    final name = toString();
    final match = RegExp(r'^(\w+)').firstMatch(name);
    return match?.group(1) ?? name;
  }

  /// Получить полное имя типа
  String get fullName => toString();

  /// Проверить, является ли nullable
  bool get isNullable => toString().endsWith('?');

  /// Получить базовый тип (без nullable)
  String get baseName {
    final name = toString();
    return name.replaceAll('?', '');
  }
}

