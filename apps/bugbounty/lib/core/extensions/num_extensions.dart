import '../utils/number_utils.dart';
import '../utils/format_helper.dart';

/// Расширения для num
extension NumExtensions on num {
  /// Ограничить диапазоном
  num clampRange(num min, num max) => NumberUtils.clamp(this, min, max);

  /// Проверить, находится ли в диапазоне
  bool isInRange(num min, num max) => NumberUtils.isInRange(this, min, max);

  /// Округлить до N знаков
  double roundToDecimals(int decimals) => NumberUtils.roundToDecimals(toDouble(), decimals);

  /// Вычислить процент от числа
  double percentageOf(num total) => NumberUtils.percentageOf(this, total);

  /// Вычислить процентное изменение
  double percentageChange(num newValue) => NumberUtils.percentageChange(this, newValue);

  /// Форматировать число
  String formatNumber({String locale = 'en_US'}) => FormatHelper.formatNumber(this, locale: locale);

  /// Форматировать как валюту
  String formatCurrency({
    String symbol = '\$',
    String locale = 'en_US',
    int decimals = 2,
  }) => FormatHelper.formatCurrency(
        this,
        symbol: symbol,
        locale: locale,
        decimals: decimals,
      );

  /// Форматировать как процент
  String formatPercent({
    String locale = 'en_US',
    int decimals = 1,
  }) => FormatHelper.formatPercent(
        this,
        locale: locale,
        decimals: decimals,
      );

  /// Проверить, является ли четным
  bool get isEven => NumberUtils.isEven(toInt());

  /// Проверить, является ли нечетным
  bool get isOdd => NumberUtils.isOdd(toInt());

  /// Проверить, является ли простым
  bool get isPrime => NumberUtils.isPrime(toInt());
}

/// Расширения для int
extension IntExtensions on int {
  /// Вычислить факториал
  int get factorial => NumberUtils.factorial(this);

  /// Вычислить НОД
  int gcd(int other) => NumberUtils.gcd(this, other);

  /// Вычислить НОК
  int lcm(int other) => NumberUtils.lcm(this, other);

  /// Форматировать байты
  String get formattedBytes => NumberUtils.formatBytes(this);
}
