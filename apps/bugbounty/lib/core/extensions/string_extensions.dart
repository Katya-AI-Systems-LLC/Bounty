import '../utils/string_utils.dart';
import '../utils/validation_rules.dart';

/// Расширения для String
extension StringExtensions on String {
  /// Капитализировать первую букву
  String get capitalized => StringUtils.capitalize(this);

  /// Капитализировать каждое слово
  String get capitalizedWords => StringUtils.capitalizeWords(this);

  /// Удалить все пробелы
  String get withoutWhitespace => StringUtils.removeWhitespace(this);

  /// Удалить специальные символы
  String get withoutSpecialChars => StringUtils.removeSpecialChars(this);

  /// Обрезать строку
  String truncate(int maxLength, {String suffix = '...'}) {
    return StringUtils.truncate(this, maxLength, suffix: suffix);
  }

  /// Обрезать по словам
  String truncateWords(int maxWords, {String suffix = '...'}) {
    return StringUtils.truncateWords(this, maxWords, suffix: suffix);
  }

  /// Извлечь email адреса
  List<String> get emails => StringUtils.extractEmails(this);

  /// Извлечь URL
  List<String> get urls => StringUtils.extractUrls(this);

  /// Маскировать email
  String get maskedEmail => StringUtils.maskEmail(this);

  /// Маскировать телефон
  String get maskedPhone => StringUtils.maskPhone(this);

  /// Вычислить хеш
  String get hash => StringUtils.hash(this);

  /// Проверить, пуста ли строка
  bool get isEmptyOrNull => StringUtils.isEmptyOrNull(this);

  /// Проверить, не пуста ли строка
  bool get isNotEmptyOrNull => StringUtils.isNotEmpty(this);

  /// Подсчитать слова
  int get wordCount => StringUtils.wordCount(this);

  /// Подсчитать символы без пробелов
  int charCount({bool includeSpaces = true}) {
    return StringUtils.charCount(this, includeSpaces: includeSpaces);
  }

  /// Валидация email
  bool get isValidEmail => ValidationRules.isValidEmail(this);

  /// Валидация URL
  bool get isValidUrl => ValidationRules.isValidUrl(this);

  /// Валидация домена
  bool get isValidDomain => ValidationRules.isValidDomain(this);

  /// Валидация IP адреса
  bool get isValidIpAddress => ValidationRules.isValidIpAddress(this);

  /// Валидация телефона
  bool get isValidPhone => ValidationRules.isValidPhone(this);

  /// Валидация пароля
  bool get isValidPassword => ValidationRules.isValidPassword(this);

  /// Валидация username
  bool get isValidUsername => ValidationRules.isValidUsername(this);
}
