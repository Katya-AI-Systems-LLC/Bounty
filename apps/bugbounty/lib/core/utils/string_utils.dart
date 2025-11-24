import 'package:crypto/crypto.dart';
import 'dart:convert';

/// Утилиты для работы со строками
class StringUtils {
  /// Обрезать строку до указанной длины
  static String truncate(String text, int maxLength, {String suffix = '...'}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}$suffix';
  }

  /// Обрезать строку по словам
  static String truncateWords(String text, int maxWords, {String suffix = '...'}) {
    final words = text.split(' ');
    if (words.length <= maxWords) return text;
    return '${words.take(maxWords).join(' ')}$suffix';
  }

  /// Капитализировать первую букву
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return '${text[0].toUpperCase()}${text.substring(1)}';
  }

  /// Капитализировать каждое слово
  static String capitalizeWords(String text) {
    return text.split(' ').map((word) => capitalize(word)).join(' ');
  }

  /// Удалить все пробелы
  static String removeWhitespace(String text) {
    return text.replaceAll(RegExp(r'\s+'), '');
  }

  /// Удалить специальные символы
  static String removeSpecialChars(String text) {
    return text.replaceAll(RegExp(r'[^a-zA-Z0-9\s]'), '');
  }

  /// Извлечь email из текста
  static List<String> extractEmails(String text) {
    final emailRegex = RegExp(r'\b[\w\.-]+@[\w\.-]+\.\w+\b');
    return emailRegex.allMatches(text).map((m) => m.group(0)!).toList();
  }

  /// Извлечь URL из текста
  static List<String> extractUrls(String text) {
    final urlRegex = RegExp(
      r'https?://[^\s]+',
      caseSensitive: false,
    );
    return urlRegex.allMatches(text).map((m) => m.group(0)!).toList();
  }

  /// Маскировать email
  static String maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return email;

    final username = parts[0];
    final domain = parts[1];

    if (username.length <= 2) {
      return '${username[0]}*@$domain';
    }

    final masked = '${username[0]}${'*' * (username.length - 2)}${username[username.length - 1]}';
    return '$masked@$domain';
  }

  /// Маскировать телефон
  static String maskPhone(String phone) {
    if (phone.length <= 4) return phone;
    return '${'*' * (phone.length - 4)}${phone.substring(phone.length - 4)}';
  }

  /// Вычислить хеш строки
  static String hash(String text) {
    final bytes = utf8.encode(text);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Проверить, является ли строка пустой или null
  static bool isEmptyOrNull(String? text) {
    return text == null || text.trim().isEmpty;
  }

  /// Проверить, является ли строка не пустой
  static bool isNotEmpty(String? text) {
    return !isEmptyOrNull(text);
  }

  /// Объединить строки с разделителем
  static String join(List<String> strings, {String separator = ', '}) {
    return strings.where((s) => s.isNotEmpty).join(separator);
  }

  /// Разделить строку на части
  static List<String> split(String text, {String delimiter = ','}) {
    return text.split(delimiter).map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
  }

  /// Удалить дубликаты из списка строк
  static List<String> removeDuplicates(List<String> strings) {
    return strings.toSet().toList();
  }

  /// Подсчитать количество слов
  static int wordCount(String text) {
    return text.trim().isEmpty ? 0 : text.trim().split(RegExp(r'\s+')).length;
  }

  /// Подсчитать количество символов (без пробелов)
  static int charCount(String text, {bool includeSpaces = true}) {
    if (includeSpaces) return text.length;
    return text.replaceAll(RegExp(r'\s+'), '').length;
  }
}

