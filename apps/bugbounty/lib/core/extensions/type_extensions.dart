/// Расширения для Type
extension TypeExtensions on Type {
  /// Получить имя типа
  String get name => toString().replaceAll(RegExp(r'^[^<]+<|>$'), '');

  /// Получить простое имя типа
  String get simpleName {
    final name = toString();
    final match = RegExp(r'^(\w+)').firstMatch(name);
    return match?.group(1) ?? name;
  }

  /// Проверить, является ли подтипом
  bool isSubtypeOf(Type other) {
    return this == other || toString().contains(other.toString());
  }
}

/// Расширения для Object (для проверки типов)
extension ObjectTypeExtensions on Object {
  /// Проверить, является ли определенным типом
  bool isType<T>() => this is T;

  /// Привести к типу безопасно
  T? asType<T>() => this is T ? this as T : null;

  /// Получить тип объекта
  Type get runtimeType => this.runtimeType;
}

