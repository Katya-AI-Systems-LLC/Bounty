import 'dart:async';
import '../utils/result.dart';
import '../cache/cache_manager.dart';

/// Продвинутый сервис поиска
class SearchService {
  final CacheManager _cacheManager;
  final Map<String, List<Map<String, dynamic>>> _searchIndex = {};
  Timer? _indexTimer;

  SearchService({
    required CacheManager cacheManager,
  }) : _cacheManager = cacheManager;

  /// Инициализация сервиса
  Future<void> initialize() async {
    // Загрузить индекс из кэша
    final cachedIndex = await _cacheManager.get<Map<String, List<Map<String, dynamic>>>>('search_index');
    if (cachedIndex != null) {
      _searchIndex.addAll(cachedIndex);
    }

    // Настроить периодическое обновление индекса
    _indexTimer = Timer.periodic(const Duration(minutes: 10), (_) {
      rebuildIndex();
    });
  }

  /// Индексировать документ
  Future<void> indexDocument({
    required String id,
    required String type,
    required Map<String, dynamic> data,
    List<String>? searchableFields,
  }) async {
    final document = {
      'id': id,
      'type': type,
      'data': data,
      'indexed_at': DateTime.now().toIso8601String(),
    };

    // Извлечь поисковые термины
    final terms = _extractTerms(data, searchableFields);
    
    // Добавить в индекс
    for (final term in terms) {
      if (!_searchIndex.containsKey(term)) {
        _searchIndex[term] = [];
      }
      _searchIndex[term]!.add(document);
    }

    // Сохранить индекс
    await _saveIndex();
  }

  /// Удалить документ из индекса
  Future<void> removeDocument(String id) async {
    for (final term in _searchIndex.keys) {
      _searchIndex[term]!.removeWhere((doc) => doc['id'] == id);
      if (_searchIndex[term]!.isEmpty) {
        _searchIndex.remove(term);
      }
    }
    await _saveIndex();
  }

  /// Поиск документов
  Future<Result<List<Map<String, dynamic>>>> search({
    required String query,
    String? type,
    int? limit,
    Map<String, dynamic>? filters,
  }) async {
    try {
      final terms = _tokenizeQuery(query);
      final results = <Map<String, dynamic>>{};

      for (final term in terms) {
        final documents = _searchIndex[term.toLowerCase()] ?? [];
        for (final doc in documents) {
          // Применить фильтры
          if (type != null && doc['type'] != type) continue;
          if (filters != null && !_matchesFilters(doc, filters)) continue;

          results.add(doc);
        }
      }

      // Сортировать по релевантности
      final sortedResults = _rankResults(results.toList(), terms);

      // Применить лимит
      final limitedResults = limit != null
          ? sortedResults.take(limit).toList()
          : sortedResults;

      return success(limitedResults);
    } catch (e) {
      return failure('Search failed: ${e.toString()}');
    }
  }

  /// Полнотекстовый поиск
  Future<Result<List<Map<String, dynamic>>>> fullTextSearch({
    required String query,
    String? type,
    int? limit,
  }) async {
    try {
      final terms = _tokenizeQuery(query);
      final results = <Map<String, dynamic>>{};

      // Поиск по всем документам
      for (final documents in _searchIndex.values) {
        for (final doc in documents) {
          if (type != null && doc['type'] != type) continue;

          // Проверить, содержит ли документ все термины
          final docText = _getDocumentText(doc);
          final containsAllTerms = terms.every((term) =>
              docText.toLowerCase().contains(term.toLowerCase()));

          if (containsAllTerms) {
            results.add(doc);
          }
        }
      }

      // Сортировать по релевантности
      final sortedResults = _rankResults(results.toList(), terms);

      // Применить лимит
      final limitedResults = limit != null
          ? sortedResults.take(limit).toList()
          : sortedResults;

      return success(limitedResults);
    } catch (e) {
      return failure('Full text search failed: ${e.toString()}');
    }
  }

  /// Поиск с автодополнением
  Future<Result<List<String>>> autocomplete({
    required String query,
    int limit = 10,
  }) async {
    try {
      final terms = _tokenizeQuery(query);
      if (terms.isEmpty) {
        return success([]);
      }

      final prefix = terms.last.toLowerCase();
      final suggestions = <String>{};

      for (final term in _searchIndex.keys) {
        if (term.startsWith(prefix)) {
          suggestions.add(term);
        }
      }

      final sortedSuggestions = suggestions.toList()..sort();
      final limitedSuggestions = sortedSuggestions.take(limit).toList();

      return success(limitedSuggestions);
    } catch (e) {
      return failure('Autocomplete failed: ${e.toString()}');
    }
  }

  /// Перестроить индекс
  Future<void> rebuildIndex() async {
    // Здесь должна быть логика перестроения индекса
    // из всех документов в системе
    await _saveIndex();
  }

  /// Извлечь термины из документа
  List<String> _extractTerms(
    Map<String, dynamic> data,
    List<String>? searchableFields,
  ) {
    final terms = <String>{};
    final fields = searchableFields ?? data.keys.toList();

    for (final field in fields) {
      final value = data[field];
      if (value == null) continue;

      final text = value.toString();
      final fieldTerms = _tokenizeText(text);
      terms.addAll(fieldTerms);
    }

    return terms.toList();
  }

  /// Токенизировать текст
  List<String> _tokenizeText(String text) {
    return text
        .toLowerCase()
        .split(RegExp(r'[^\w]+'))
        .where((word) => word.isNotEmpty && word.length > 2)
        .toList();
  }

  /// Токенизировать запрос
  List<String> _tokenizeQuery(String query) {
    return _tokenizeText(query);
  }

  /// Получить текст документа для поиска
  String _getDocumentText(Map<String, dynamic> doc) {
    final data = doc['data'] as Map<String, dynamic>;
    return data.values
        .where((v) => v is String)
        .map((v) => v.toString())
        .join(' ');
  }

  /// Проверить соответствие фильтрам
  bool _matchesFilters(Map<String, dynamic> doc, Map<String, dynamic> filters) {
    final data = doc['data'] as Map<String, dynamic>;
    
    for (final entry in filters.entries) {
      final value = data[entry.key];
      if (value != entry.value) {
        return false;
      }
    }
    
    return true;
  }

  /// Ранжировать результаты
  List<Map<String, dynamic>> _rankResults(
    List<Map<String, dynamic>> results,
    List<String> terms,
  ) {
    // Простое ранжирование по количеству совпадений
    results.sort((a, b) {
      final aScore = _calculateScore(a, terms);
      final bScore = _calculateScore(b, terms);
      return bScore.compareTo(aScore);
    });
    return results;
  }

  /// Вычислить оценку релевантности
  int _calculateScore(Map<String, dynamic> doc, List<String> terms) {
    final docText = _getDocumentText(doc).toLowerCase();
    int score = 0;

    for (final term in terms) {
      final count = term.allMatches(docText).length;
      score += count;
    }

    return score;
  }

  /// Сохранить индекс
  Future<void> _saveIndex() async {
    await _cacheManager.set('search_index', _searchIndex);
  }

  /// Очистка ресурсов
  void dispose() {
    _indexTimer?.cancel();
  }
}

