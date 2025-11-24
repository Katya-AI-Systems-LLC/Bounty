import 'dart:io';

/// Утилиты для работы с URL
class UrlUtils {
  /// Извлечь домен из URL
  static String? extractDomain(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.host;
    } catch (e) {
      return null;
    }
  }

  /// Извлечь путь из URL
  static String? extractPath(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.path;
    } catch (e) {
      return null;
    }
  }

  /// Извлечь параметры запроса из URL
  static Map<String, String> extractQueryParameters(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.queryParameters;
    } catch (e) {
      return {};
    }
  }

  /// Добавить параметры запроса к URL
  static String addQueryParameters(String url, Map<String, String> parameters) {
    try {
      final uri = Uri.parse(url);
      final newUri = uri.replace(queryParameters: {
        ...uri.queryParameters,
        ...parameters,
      });
      return newUri.toString();
    } catch (e) {
      return url;
    }
  }

  /// Удалить параметры запроса из URL
  static String removeQueryParameters(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.replace(queryParameters: {}).toString();
    } catch (e) {
      return url;
    }
  }

  /// Проверить, является ли URL валидным
  static bool isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }

  /// Нормализовать URL (добавить https:// если нет схемы)
  static String normalizeUrl(String url) {
    if (url.isEmpty) return url;
    
    url = url.trim();
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      return 'https://$url';
    }
    return url;
  }

  /// Получить базовый URL (без пути и параметров)
  static String? getBaseUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return '${uri.scheme}://${uri.host}${uri.port != 80 && uri.port != 443 ? ':${uri.port}' : ''}';
    } catch (e) {
      return null;
    }
  }

  /// Извлечь поддомен из URL
  static String? extractSubdomain(String url) {
    try {
      final domain = extractDomain(url);
      if (domain == null) return null;

      final parts = domain.split('.');
      if (parts.length > 2) {
        return parts[0];
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Проверить, является ли URL безопасным (HTTPS)
  static bool isSecureUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.scheme == 'https';
    } catch (e) {
      return false;
    }
  }

  /// Кодировать URL
  static String encodeUrl(String url) {
    return Uri.encodeComponent(url);
  }

  /// Декодировать URL
  static String decodeUrl(String url) {
    return Uri.decodeComponent(url);
  }

  /// Получить путь файла из URL
  static String? getFilePathFromUrl(String url) {
    try {
      final uri = Uri.parse(url);
      final pathSegments = uri.pathSegments;
      if (pathSegments.isNotEmpty) {
        return pathSegments.last;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Извлечь все URL из текста
  static List<String> extractUrlsFromText(String text) {
    final urlRegex = RegExp(
      r'https?://[^\s]+',
      caseSensitive: false,
    );
    return urlRegex.allMatches(text).map((m) => m.group(0)!).toList();
  }
}

