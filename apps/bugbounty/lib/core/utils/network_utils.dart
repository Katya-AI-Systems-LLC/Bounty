import 'dart:io';

/// Утилиты для работы с сетью
class NetworkUtils {
  /// Проверка доступности хоста
  static Future<bool> isHostReachable(String host, {int port = 80, Duration timeout = const Duration(seconds: 5)}) async {
    try {
      final socket = await Socket.connect(host, port, timeout: timeout);
      await socket.close();
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Проверка доступности URL
  static Future<bool> isUrlReachable(String url, {Duration timeout = const Duration(seconds: 5)}) async {
    try {
      final uri = Uri.parse(url);
      final socket = await Socket.connect(
        uri.host,
        uri.port > 0 ? uri.port : (uri.scheme == 'https' ? 443 : 80),
        timeout: timeout,
      );
      await socket.close();
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Извлечение домена из URL
  static String? extractDomain(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.host;
    } catch (e) {
      return null;
    }
  }

  /// Извлечение протокола из URL
  static String? extractProtocol(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.scheme;
    } catch (e) {
      return null;
    }
  }

  /// Проверка валидности IP адреса
  static bool isValidIp(String ip) {
    final parts = ip.split('.');
    if (parts.length != 4) return false;

    for (final part in parts) {
      final num = int.tryParse(part);
      if (num == null || num < 0 || num > 255) {
        return false;
      }
    }
    return true;
  }

  /// Проверка валидности IPv6 адреса
  static bool isValidIpv6(String ip) {
    try {
      final address = InternetAddress(ip);
      return address.type == InternetAddressType.IPv6;
    } catch (e) {
      return false;
    }
  }

  /// Преобразование домена в IP
  static Future<String?> domainToIp(String domain) async {
    try {
      final addresses = await InternetAddress.lookup(domain);
      if (addresses.isNotEmpty) {
        return addresses.first.address;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Получение всех IP адресов для домена
  static Future<List<String>> getAllIps(String domain) async {
    try {
      final addresses = await InternetAddress.lookup(domain);
      return addresses.map((addr) => addr.address).toList();
    } catch (e) {
      return [];
    }
  }

  /// Проверка, является ли URL безопасным (HTTPS)
  static bool isSecureUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.scheme == 'https';
    } catch (e) {
      return false;
    }
  }

  /// Нормализация URL
  static String normalizeUrl(String url) {
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      return 'https://$url';
    }
    return url;
  }

  /// Извлечение параметров из URL
  static Map<String, String> extractQueryParams(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.queryParameters;
    } catch (e) {
      return {};
    }
  }

  /// Построение URL с параметрами
  static String buildUrl(String baseUrl, Map<String, String> params) {
    final uri = Uri.parse(baseUrl);
    final newUri = uri.replace(queryParameters: params);
    return newUri.toString();
  }
}

