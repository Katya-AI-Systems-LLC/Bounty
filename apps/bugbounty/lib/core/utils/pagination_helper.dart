/// Помощник для пагинации
class PaginationHelper {
  /// Вычислить общее количество страниц
  static int calculateTotalPages(int totalItems, int itemsPerPage) {
    if (totalItems == 0) return 0;
    return (totalItems / itemsPerPage).ceil();
  }

  /// Проверить, есть ли следующая страница
  static bool hasNextPage(int currentPage, int totalPages) {
    return currentPage < totalPages;
  }

  /// Проверить, есть ли предыдущая страница
  static bool hasPreviousPage(int currentPage) {
    return currentPage > 1;
  }

  /// Получить диапазон элементов для страницы
  static ({int start, int end}) getPageRange(
    int currentPage,
    int itemsPerPage,
    int totalItems,
  ) {
    final start = (currentPage - 1) * itemsPerPage;
    final end = start + itemsPerPage > totalItems
        ? totalItems
        : start + itemsPerPage;

    return (start: start, end: end);
  }

  /// Получить список номеров страниц для отображения
  static List<int> getPageNumbers({
    required int currentPage,
    required int totalPages,
    int maxVisible = 5,
  }) {
    if (totalPages <= maxVisible) {
      return List.generate(totalPages, (i) => i + 1);
    }

    final half = maxVisible ~/ 2;
    int start = currentPage - half;
    int end = currentPage + half;

    if (start < 1) {
      start = 1;
      end = maxVisible;
    }

    if (end > totalPages) {
      end = totalPages;
      start = totalPages - maxVisible + 1;
    }

    return List.generate(end - start + 1, (i) => start + i);
  }
}

/// Класс для управления пагинацией
class PaginationController {
  int _currentPage = 1;
  int _itemsPerPage = 20;
  int _totalItems = 0;

  int get currentPage => _currentPage;
  int get itemsPerPage => _itemsPerPage;
  int get totalItems => _totalItems;
  int get totalPages => PaginationHelper.calculateTotalPages(_totalItems, _itemsPerPage);
  bool get hasNext => PaginationHelper.hasNextPage(_currentPage, totalPages);
  bool get hasPrevious => PaginationHelper.hasPreviousPage(_currentPage);

  void setTotalItems(int total) {
    _totalItems = total;
    if (_currentPage > totalPages && totalPages > 0) {
      _currentPage = totalPages;
    }
  }

  void setItemsPerPage(int itemsPerPage) {
    _itemsPerPage = itemsPerPage;
    _currentPage = 1;
  }

  void nextPage() {
    if (hasNext) {
      _currentPage++;
    }
  }

  void previousPage() {
    if (hasPrevious) {
      _currentPage--;
    }
  }

  void goToPage(int page) {
    if (page >= 1 && page <= totalPages) {
      _currentPage = page;
    }
  }

  void reset() {
    _currentPage = 1;
  }

  ({int start, int end}) getRange() {
    return PaginationHelper.getPageRange(
      _currentPage,
      _itemsPerPage,
      _totalItems,
    );
  }
}

