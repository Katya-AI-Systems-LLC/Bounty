import 'dart:math' as math;

/// Расширенные утилиты для работы с числами
class NumberUtilsAdvanced {
  /// Округлить до N знаков после запятой
  static double roundTo(double value, int decimals) {
    final factor = math.pow(10, decimals);
    return (value * factor).round() / factor;
  }

  /// Округлить вверх
  static int ceil(double value) {
    return value.ceil();
  }

  /// Округлить вниз
  static int floor(double value) {
    return value.floor();
  }

  /// Округлить до ближайшего
  static int round(double value) {
    return value.round();
  }

  /// Ограничить значение диапазоном
  static T clamp<T extends num>(T value, T min, T max) {
    if (value < min) return min;
    if (value > max) return max;
    return value;
  }

  /// Проверить, находится ли значение в диапазоне
  static bool inRange(num value, num min, num max) {
    return value >= min && value <= max;
  }

  /// Получить процент от числа
  static double percentage(num value, num total) {
    if (total == 0) return 0;
    return (value / total) * 100;
  }

  /// Получить значение от процента
  static double fromPercentage(double percentage, num total) {
    return (percentage / 100) * total;
  }

  /// Преобразовать в проценты
  static double toPercentage(double value) {
    return value * 100;
  }

  /// Преобразовать из процентов
  static double fromPercent(double percent) {
    return percent / 100;
  }

  /// Форматировать число с разделителями
  static String formatWithSeparator(num value, {String separator = ','}) {
    final parts = value.toString().split('.');
    final integerPart = parts[0];
    final decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    final regex = RegExp(r'(\d)(?=(\d{3})+(?!\d))');
    final formatted = integerPart.replaceAllMapped(
      regex,
      (match) => '${match.group(1)}$separator',
    );

    return formatted + decimalPart;
  }

  /// Преобразовать байты в читаемый формат
  static String formatBytes(int bytes, {int decimals = 2}) {
    if (bytes <= 0) return '0 B';

    const k = 1024;
    const sizes = ['B', 'KB', 'MB', 'GB', 'TB', 'PB'];
    final i = (math.log(bytes) / math.log(k)).floor();

    return '${roundTo(bytes / math.pow(k, i), decimals)} ${sizes[i]}';
  }

  /// Преобразовать число в римские цифры
  static String toRoman(int number) {
    if (number <= 0 || number > 3999) return number.toString();

    final romanNumerals = {
      1000: 'M',
      900: 'CM',
      500: 'D',
      400: 'CD',
      100: 'C',
      90: 'XC',
      50: 'L',
      40: 'XL',
      10: 'X',
      9: 'IX',
      5: 'V',
      4: 'IV',
      1: 'I',
    };

    final result = StringBuffer();
    var remaining = number;

    for (final entry in romanNumerals.entries) {
      while (remaining >= entry.key) {
        result.write(entry.value);
        remaining -= entry.key;
      }
    }

    return result.toString();
  }

  /// Генерация случайного числа
  static int randomInt(int min, int max) {
    final random = math.Random();
    return min + random.nextInt(max - min + 1);
  }

  /// Генерация случайного числа с плавающей точкой
  static double randomDouble(double min, double max) {
    final random = math.Random();
    return min + random.nextDouble() * (max - min);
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

  /// Получить факториал
  static int factorial(int n) {
    if (n < 0) throw ArgumentError('Factorial is not defined for negative numbers');
    if (n == 0 || n == 1) return 1;

    int result = 1;
    for (int i = 2; i <= n; i++) {
      result *= i;
    }
    return result;
  }

  /// Получить наибольший общий делитель
  static int gcd(int a, int b) {
    while (b != 0) {
      final temp = b;
      b = a % b;
      a = temp;
    }
    return a.abs();
  }

  /// Получить наименьшее общее кратное
  static int lcm(int a, int b) {
    return (a * b).abs() ~/ gcd(a, b);
  }

  /// Преобразовать в двоичную систему
  static String toBinary(int number) {
    return number.toRadixString(2);
  }

  /// Преобразовать из двоичной системы
  static int fromBinary(String binary) {
    return int.parse(binary, radix: 2);
  }

  /// Преобразовать в шестнадцатеричную систему
  static String toHex(int number) {
    return number.toRadixString(16).toUpperCase();
  }

  /// Преобразовать из шестнадцатеричной системы
  static int fromHex(String hex) {
    return int.parse(hex, radix: 16);
  }

  /// Преобразовать в восьмеричную систему
  static String toOctal(int number) {
    return number.toRadixString(8);
  }

  /// Преобразовать из восьмеричной системы
  static int fromOctal(String octal) {
    return int.parse(octal, radix: 8);
  }

  /// Получить сумму цифр числа
  static int sumOfDigits(int number) {
    var sum = 0;
    var n = number.abs();
    while (n > 0) {
      sum += n % 10;
      n ~/= 10;
    }
    return sum;
  }

  /// Получить количество цифр
  static int digitCount(int number) {
    if (number == 0) return 1;
    return (math.log(number.abs()) / math.log(10)).floor() + 1;
  }

  /// Получить обратное число
  static double reciprocal(double number) {
    if (number == 0) throw ArgumentError('Cannot get reciprocal of zero');
    return 1 / number;
  }

  /// Получить абсолютное значение
  static num abs(num number) {
    return number.abs();
  }

  /// Получить знак числа
  static int sign(num number) {
    if (number > 0) return 1;
    if (number < 0) return -1;
    return 0;
  }

  /// Преобразовать градусы в радианы
  static double degreesToRadians(double degrees) {
    return degrees * (math.pi / 180);
  }

  /// Преобразовать радианы в градусы
  static double radiansToDegrees(double radians) {
    return radians * (180 / math.pi);
  }
}

