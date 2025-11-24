import 'dart:convert';

/// Расширения для Uri
extension UriExtensions on Uri {
  /// Добавить параметр запроса
  Uri addQueryParameter(String key, String value) {
    final queryParams = Map<String, String>.from(queryParameters);
    queryParams[key] = value;
    return replace(queryParameters: queryParams);
  }

  /// Добавить параметры запроса
  Uri addQueryParameters(Map<String, String> parameters) {
    final queryParams = Map<String, String>.from(queryParameters);
    queryParams.addAll(parameters);
    return replace(queryParameters: queryParams);
  }

  /// Удалить параметр запроса
  Uri removeQueryParameter(String key) {
    final queryParams = Map<String, String>.from(queryParameters);
    queryParams.remove(key);
    return replace(queryParameters: queryParams);
  }

  /// Очистить параметры запроса
  Uri clearQueryParameters() {
    return replace(queryParameters: {});
  }

  /// Проверить, является ли HTTPS
  bool get isHttps => scheme == 'https';

  /// Проверить, является ли HTTP
  bool get isHttp => scheme == 'http';

  /// Получить домен
  String get domain => host;

  /// Получить путь без параметров
  String get pathWithoutQuery => path;

  /// Получить полный путь с параметрами
  String get fullPath => '$path${query.isEmpty ? '' : '?$query'}';

  /// Декодировать параметры запроса
  Map<String, dynamic> get decodedQueryParameters {
    final decoded = <String, dynamic>{};
    for (final entry in queryParameters.entries) {
      try {
        decoded[entry.key] = Uri.decodeComponent(entry.value);
      } catch (e) {
        decoded[entry.key] = entry.value;
      }
    }
    return decoded;
  }

  /// Проверить, является ли локальным
  bool get isLocal => host == 'localhost' || host == '127.0.0.1' || host.isEmpty;
}

