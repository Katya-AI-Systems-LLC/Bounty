/// Расширенные утилиты для работы со строками
class StringUtilsAdvanced {
  /// Удалить все пробелы
  static String removeAllSpaces(String input) {
    return input.replaceAll(' ', '');
  }

  /// Удалить все переносы строк
  static String removeAllNewlines(String input) {
    return input.replaceAll(RegExp(r'\n|\r'), '');
  }

  /// Удалить все специальные символы
  static String removeSpecialCharacters(String input) {
    return input.replaceAll(RegExp(r'[^a-zA-Z0-9\s]'), '');
  }

  /// Оставить только буквы и цифры
  static String keepOnlyAlphanumeric(String input) {
    return input.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');
  }

  /// Оставить только цифры
  static String keepOnlyDigits(String input) {
    return input.replaceAll(RegExp(r'[^0-9]'), '');
  }

  /// Оставить только буквы
  static String keepOnlyLetters(String input) {
    return input.replaceAll(RegExp(r'[^a-zA-Z]'), '');
  }

  /// Преобразовать в camelCase
  static String toCamelCase(String input) {
    if (input.isEmpty) return input;

    final words = input.split(RegExp(r'[\s_-]+'));
    if (words.isEmpty) return input;

    final firstWord = words[0].toLowerCase();
    final restWords = words.skip(1).map((word) {
      if (word.isEmpty) return '';
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    });

    return firstWord + restWords.join();
  }

  /// Преобразовать в snake_case
  static String toSnakeCase(String input) {
    return input
        .replaceAllMapped(RegExp(r'[A-Z]'), (match) => '_${match.group(0)!.toLowerCase()}')
        .replaceAll(RegExp(r'[\s_-]+'), '_')
        .replaceAll(RegExp(r'^_|_$'), '')
        .toLowerCase();
  }

  /// Преобразовать в kebab-case
  static String toKebabCase(String input) {
    return input
        .replaceAllMapped(RegExp(r'[A-Z]'), (match) => '-${match.group(0)!.toLowerCase()}')
        .replaceAll(RegExp(r'[\s_]+'), '-')
        .replaceAll(RegExp(r'^-|-$'), '')
        .toLowerCase();
  }

  /// Преобразовать в PascalCase
  static String toPascalCase(String input) {
    final words = input.split(RegExp(r'[\s_-]+'));
    return words.map((word) {
      if (word.isEmpty) return '';
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join();
  }

  /// Преобразовать в Title Case
  static String toTitleCase(String input) {
    return input.split(' ').map((word) {
      if (word.isEmpty) return '';
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }

  /// Извлечь email адреса из текста
  static List<String> extractEmails(String text) {
    final regex = RegExp(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b');
    return regex.allMatches(text).map((match) => match.group(0)!).toList();
  }

  /// Извлечь URL из текста
  static List<String> extractUrls(String text) {
    final regex = RegExp(
      r'https?://[^\s]+|www\.[^\s]+',
      caseSensitive: false,
    );
    return regex.allMatches(text).map((match) => match.group(0)!).toList();
  }

  /// Извлечь IP адреса из текста
  static List<String> extractIps(String text) {
    final regex = RegExp(r'\b(?:\d{1,3}\.){3}\d{1,3}\b');
    return regex.allMatches(text).map((match) => match.group(0)!).toList();
  }

  /// Извлечь хеши из текста
  static List<String> extractHashes(String text) {
    final regex = RegExp(r'\b[a-fA-F0-9]{32,64}\b');
    return regex.allMatches(text).map((match) => match.group(0)!).toList();
  }

  /// Подсчет слов
  static int countWords(String text) {
    if (text.trim().isEmpty) return 0;
    return text.trim().split(RegExp(r'\s+')).length;
  }

  /// Подсчет символов без пробелов
  static int countCharactersWithoutSpaces(String text) {
    return text.replaceAll(' ', '').length;
  }

  /// Подсчет строк
  static int countLines(String text) {
    if (text.isEmpty) return 0;
    return text.split('\n').length;
  }

  /// Обратить строку
  static String reverse(String input) {
    return input.split('').reversed.join();
  }

  /// Проверка, является ли строка палиндромом
  static bool isPalindrome(String input) {
    final cleaned = input.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return cleaned == reverse(cleaned);
  }

  /// Генерация случайной строки
  static String generateRandomString(int length, {bool includeNumbers = true, bool includeLetters = true}) {
    const letters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    const numbers = '0123456789';

    String chars = '';
    if (includeLetters) chars += letters;
    if (includeNumbers) chars += numbers;

    if (chars.isEmpty) return '';

    final random = DateTime.now().millisecondsSinceEpoch;
    final buffer = StringBuffer();

    for (int i = 0; i < length; i++) {
      buffer.write(chars[(random + i) % chars.length]);
    }

    return buffer.toString();
  }

  /// Маскирование строки (скрытие части)
  static String maskString(String input, {int visibleStart = 3, int visibleEnd = 3, String maskChar = '*'}) {
    if (input.length <= visibleStart + visibleEnd) {
      return maskChar * input.length;
    }

    final start = input.substring(0, visibleStart);
    final end = input.substring(input.length - visibleEnd);
    final masked = maskChar * (input.length - visibleStart - visibleEnd);

    return '$start$masked$end';
  }

  /// Удалить дубликаты строк из списка
  static List<String> removeDuplicates(List<String> list) {
    return list.toSet().toList();
  }

  /// Объединить список строк с разделителем
  static String join(List<String> list, {String separator = ', '}) {
    return list.join(separator);
  }

  /// Разделить строку на список
  static List<String> split(String input, {String separator = ','}) {
    return input.split(separator).map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
  }
}

