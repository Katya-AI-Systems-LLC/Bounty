import 'dart:math';

/// A/B тестирование
class ABTesting {
  final Random _random = Random();

  /// Получить вариант для пользователя
  String getVariant({
    required String userId,
    required List<String> variants,
    int seed = 0,
  }) {
    final hash = _hashCode(userId + seed.toString());
    final index = hash.abs() % variants.length;
    return variants[index];
  }

  /// Получить случайный вариант
  String getRandomVariant(List<String> variants) {
    return variants[_random.nextInt(variants.length)];
  }

  int _hashCode(String str) {
    int hash = 0;
    for (int i = 0; i < str.length; i++) {
      hash = ((hash << 5) - hash) + str.codeUnitAt(i);
      hash = hash & hash; // Convert to 32bit integer
    }
    return hash;
  }
}

