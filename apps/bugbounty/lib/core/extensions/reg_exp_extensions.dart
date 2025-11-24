/// Расширения для RegExp
extension RegExpExtensions on RegExp {
  /// Найти все совпадения в строке
  List<RegExpMatch> findAllMatches(String input) {
    return allMatches(input).toList();
  }

  /// Проверить, есть ли совпадения (обертка для удобства)
  bool hasMatchIn(String input) => hasMatch(input);

  /// Получить первое совпадение (обертка для удобства)
  RegExpMatch? findFirstMatch(String input) => firstMatch(input);

  /// Заменить все совпадения
  String replaceAllMatches(String input, String Function(RegExpMatch match) replacement) {
    return input.replaceAllMapped(this, replacement);
  }

  /// Получить группы из первого совпадения
  List<String>? getGroups(String input) {
    final match = findFirstMatch(input);
    if (match == null) return null;
    return match.groups([for (int i = 1; i <= match.groupCount; i++) i]);
  }
}

/// Расширения для создания RegExp
extension RegExpCreators on String {
  /// Создать RegExp из строки
  RegExp toRegExp({bool caseSensitive = true, bool multiLine = false, bool dotAll = false, bool unicode = false}) {
    return RegExp(
      this,
      caseSensitive: caseSensitive,
      multiLine: multiLine,
      dotAll: dotAll,
      unicode: unicode,
    );
  }

  /// Проверить, соответствует ли регулярному выражению
  bool matches(RegExp regex) => regex.hasMatch(this);

  /// Найти все совпадения
  List<RegExpMatch> findAllMatches(RegExp regex) => regex.allMatches(this).toList();
}

