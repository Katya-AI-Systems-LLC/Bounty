/// Помощник для преобразования данных
class TransformHelper {
  /// Преобразовать список в Map по ключу
  static Map<K, T> listToMap<K, T>(
    List<T> list,
    K Function(T) keySelector,
  ) {
    return {for (final item in list) keySelector(item): item};
  }

  /// Преобразовать список в Map с группировкой
  static Map<K, List<T>> groupBy<K, T>(
    List<T> list,
    K Function(T) keySelector,
  ) {
    final map = <K, List<T>>{};
    for (final item in list) {
      final key = keySelector(item);
      map.putIfAbsent(key, () => []).add(item);
    }
    return map;
  }

  /// Преобразовать Map в список
  static List<T> mapToList<T>(Map<dynamic, T> map) {
    return map.values.toList();
  }

  /// Преобразовать список в список другого типа
  static List<R> mapList<T, R>(List<T> list, R Function(T) mapper) {
    return list.map(mapper).toList();
  }

  /// Фильтровать и преобразовать список
  static List<R> filterMap<T, R>(
    List<T> list,
    bool Function(T) filter,
    R Function(T) mapper,
  ) {
    return list.where(filter).map(mapper).toList();
  }

  /// Разделить список на части
  static List<List<T>> partition<T>(List<T> list, int size) {
    final result = <List<T>>[];
    for (int i = 0; i < list.length; i += size) {
      result.add(list.sublist(
        i,
        i + size > list.length ? list.length : i + size,
      ));
    }
    return result;
  }

  /// Транспонировать матрицу
  static List<List<T>> transpose<T>(List<List<T>> matrix) {
    if (matrix.isEmpty) return [];
    
    final rows = matrix.length;
    final cols = matrix[0].length;
    final result = List.generate(cols, (_) => <T>[]);

    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        if (j < matrix[i].length) {
          result[j].add(matrix[i][j]);
        }
      }
    }

    return result;
  }
}

