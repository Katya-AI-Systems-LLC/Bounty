import '../utils/result.dart';

/// Базовый интерфейс репозитория
abstract class Repository<T, ID> {
  /// Получить все элементы
  Future<Result<List<T>>> getAll();

  /// Получить элемент по ID
  Future<Result<T?>> getById(ID id);

  /// Создать элемент
  Future<Result<T>> create(T entity);

  /// Обновить элемент
  Future<Result<T>> update(ID id, T entity);

  /// Удалить элемент
  Future<Result<void>> delete(ID id);

  /// Проверить существование элемента
  Future<Result<bool>> exists(ID id);

  /// Получить количество элементов
  Future<Result<int>> count();
}

/// Репозиторий с поддержкой поиска
abstract class SearchableRepository<T, ID> extends Repository<T, ID> {
  /// Поиск элементов
  Future<Result<List<T>>> search(String query);

  /// Поиск с фильтрами
  Future<Result<List<T>>> searchWithFilters({
    String? query,
    Map<String, dynamic>? filters,
    int? limit,
    int? offset,
  });
}

/// Репозиторий с поддержкой пагинации
abstract class PaginatedRepository<T, ID> extends Repository<T, ID> {
  /// Получить элементы с пагинацией
  Future<Result<PaginatedResult<T>>> getPaginated({
    int page = 1,
    int pageSize = 20,
    String? sortBy,
    bool ascending = true,
  });
}

/// Результат пагинации
class PaginatedResult<T> {
  final List<T> items;
  final int totalCount;
  final int page;
  final int pageSize;
  final int totalPages;

  PaginatedResult({
    required this.items,
    required this.totalCount,
    required this.page,
    required this.pageSize,
  }) : totalPages = (totalCount / pageSize).ceil();

  bool get hasNextPage => page < totalPages;
  bool get hasPreviousPage => page > 1;
}

/// Репозиторий с поддержкой кэширования
abstract class CachedRepository<T, ID> extends Repository<T, ID> {
  /// Инвалидировать кэш
  Future<void> invalidateCache();

  /// Инвалидировать кэш для конкретного элемента
  Future<void> invalidateCacheFor(ID id);
}

