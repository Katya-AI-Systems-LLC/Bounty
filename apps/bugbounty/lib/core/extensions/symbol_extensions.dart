/// Расширения для Symbol
extension SymbolExtensions on Symbol {
  /// Получить имя символа
  String get name => toString().replaceAll(RegExp(r'^Symbol\("|"\)$'), '');

  /// Получить простое имя
  String get simpleName {
    final name = this.name;
    return name.split('.').last;
  }
}

/// Расширения для создания Symbol
extension SymbolCreators on String {
  /// Создать Symbol из строки
  Symbol toSymbol() => Symbol(this);

  /// Создать Symbol для приватного члена
  Symbol toPrivateSymbol() => Symbol('_$this');
}

