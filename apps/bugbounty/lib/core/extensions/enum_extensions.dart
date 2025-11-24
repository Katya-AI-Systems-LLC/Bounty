/// Расширения для Enum
extension EnumExtensions on Enum {
  /// Получить имя enum
  String get name => this.name;

  /// Получить индекс
  int get index => this.index;

  /// Получить строковое представление
  String get stringValue => toString().split('.').last;

  /// Получить полное имя
  String get fullName => toString();
}

/// Расширения для создания Enum из строки
extension EnumCreators on String {
  /// Создать enum из строки
  T? toEnum<T extends Enum>(List<T> values) {
    try {
      return values.firstWhere(
        (e) => e.name == this || e.toString().split('.').last == this,
      );
    } catch (e) {
      return null;
    }
  }
}

