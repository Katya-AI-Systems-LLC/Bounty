import 'dart:math';

/// Утилиты для работы с числами
class NumberUtils {
  /// Форматировать число с разделителями тысяч
  static String formatNumber(num number, {String separator = ','}) {
    final parts = number.toString().split('.');
    final integerPart = parts[0];
    final decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    final buffer = StringBuffer();
    int count = 0;

    for (int i = integerPart.length - 1; i >= 0; i--) {
      if (count == 3) {
        buffer.write(separator);
        count = 0;
      }
      buffer.write(integerPart[i]);
      count++;
    }

    return buffer.toString().split('').reversed.join() + decimalPart;
  }

  /// Форматировать число как валюту
  static String formatCurrency(
    num amount, {
    String symbol = '\$',
    int decimals = 2,
  }) {
    return '$symbol${formatNumber(amount.toStringAsFixed(decimals))}';
  }

  /// Форматировать число как процент
  static String formatPercent(
    num value, {
    int decimals = 1,
  }) {
    return '${value.toStringAsFixed(decimals)}%';
  }

  /// Округлить число до N знаков после запятой
  static double roundToDecimals(double number, int decimals) {
    final multiplier = pow(10, decimals);
    return (number * multiplier).round() / multiplier;
  }

  /// Ограничить число диапазоном
  static num clamp(num value, num min, num max) {
    if (value < min) return min;
    if (value > max) return max;
    return value;
  }

  /// Проверить, находится ли число в диапазоне
  static bool isInRange(num value, num min, num max) {
    return value >= min && value <= max;
  }

  /// Вычислить процент от числа
  static double percentageOf(num part, num total) {
    if (total == 0) return 0;
    return (part / total) * 100;
  }

  /// Вычислить процентное изменение
  static double percentageChange(num oldValue, num newValue) {
    if (oldValue == 0) return 0;
    return ((newValue - oldValue) / oldValue) * 100;
  }

  /// Конвертировать байты в читаемый формат
  static String formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  /// Генерировать случайное число в диапазоне
  static int randomInt(int min, int max) {
    return min + (DateTime.now().millisecondsSinceEpoch % (max - min + 1));
  }

  /// Генерировать случайное число с плавающей точкой
  static double randomDouble(double min, double max) {
    final random = DateTime.now().millisecondsSinceEpoch / 1000000;
    return min + (random % (max - min));
  }

  /// Проверить, является ли число четным
  static bool isEven(int number) {
    return number % 2 == 0;
  }

  /// Проверить, является ли число нечетным
  static bool isOdd(int number) {
    return number % 2 != 0;
  }

  /// Проверить, является ли число простым
  static bool isPrime(int number) {
    if (number < 2) return false;
    if (number == 2) return true;
    if (number % 2 == 0) return false;

    for (int i = 3; i * i <= number; i += 2) {
      if (number % i == 0) return false;
    }
    return true;
  }

  /// Вычислить факториал
  static int factorial(int n) {
    if (n < 0) throw ArgumentError('Factorial is not defined for negative numbers');
    if (n == 0 || n == 1) return 1;
    return n * factorial(n - 1);
  }

  /// Вычислить наибольший общий делитель
  static int gcd(int a, int b) {
    while (b != 0) {
      final temp = b;
      b = a % b;
      a = temp;
    }
    return a.abs();
  }

  /// Вычислить наименьшее общее кратное
  static int lcm(int a, int b) {
    return (a * b) ~/ gcd(a, b);
  }
}

