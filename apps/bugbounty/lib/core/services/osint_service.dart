import 'dart:async';
import 'package:dio/dio.dart';
import '../utils/result.dart';
import '../cache/cache_manager.dart';
import '../network/network_info.dart';
import '../../features/advanced_osint/presentation/models/osint_result.dart';

/// Продвинутый сервис для OSINT (Open Source Intelligence)
class OSINTService {
  final Dio _dio;
  final CacheManager _cacheManager;
  final NetworkInfo _networkInfo;

  OSINTService({
    required Dio dio,
    required CacheManager cacheManager,
    required NetworkInfo networkInfo,
  })  : _dio = dio,
        _cacheManager = cacheManager,
        _networkInfo = networkInfo;

  /// Поиск поддоменов
  Future<Result<List<String>>> findSubdomains({
    required String domain,
    bool useCache = true,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    final cacheKey = 'osint_subdomains_$domain';
    if (useCache) {
      final cached = await _cacheManager.get<List<String>>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.get(
        '/osint/subdomains',
        queryParameters: {'domain': domain},
      );

      final subdomains = (response.data['subdomains'] as List)
          .map((e) => e.toString())
          .toList();

      if (useCache) {
        await _cacheManager.set(
          cacheKey,
          subdomains,
          duration: const Duration(hours: 24),
        );
      }

      return success(subdomains);
    } catch (e) {
      return failure('Failed to find subdomains: ${e.toString()}');
    }
  }

  /// Поиск DNS записей
  Future<Result<Map<String, dynamic>>> findDnsRecords({
    required String domain,
    List<String>? recordTypes,
    bool useCache = true,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    final cacheKey = 'osint_dns_$domain';
    if (useCache) {
      final cached = await _cacheManager.get<Map<String, dynamic>>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.get(
        '/osint/dns',
        queryParameters: {
          'domain': domain,
          if (recordTypes != null) 'types': recordTypes.join(','),
        },
      );

      final records = Map<String, dynamic>.from(response.data);

      if (useCache) {
        await _cacheManager.set(
          cacheKey,
          records,
          duration: const Duration(hours: 12),
        );
      }

      return success(records);
    } catch (e) {
      return failure('Failed to find DNS records: ${e.toString()}');
    }
  }

  /// Поиск открытых портов
  Future<Result<List<int>>> findOpenPorts({
    required String host,
    List<int>? ports,
    bool useCache = true,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    final cacheKey = 'osint_ports_$host';
    if (useCache) {
      final cached = await _cacheManager.get<List<int>>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.get(
        '/osint/ports',
        queryParameters: {
          'host': host,
          if (ports != null) 'ports': ports.join(','),
        },
      );

      final openPorts = (response.data['open_ports'] as List)
          .map((e) => e as int)
          .toList();

      if (useCache) {
        await _cacheManager.set(
          cacheKey,
          openPorts,
          duration: const Duration(hours: 6),
        );
      }

      return success(openPorts);
    } catch (e) {
      return failure('Failed to find open ports: ${e.toString()}');
    }
  }

  /// Поиск утечек данных
  Future<Result<List<Map<String, dynamic>>>> findDataBreaches({
    required String email,
    bool useCache = true,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    final cacheKey = 'osint_breaches_$email';
    if (useCache) {
      final cached = await _cacheManager.get<List<Map<String, dynamic>>>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.get(
        '/osint/breaches',
        queryParameters: {'email': email},
      );

      final breaches = (response.data['breaches'] as List)
          .map((e) => Map<String, dynamic>.from(e))
          .toList();

      if (useCache) {
        await _cacheManager.set(
          cacheKey,
          breaches,
          duration: const Duration(days: 7),
        );
      }

      return success(breaches);
    } catch (e) {
      return failure('Failed to find data breaches: ${e.toString()}');
    }
  }

  /// Поиск информации о домене
  Future<Result<Map<String, dynamic>>> getDomainInfo({
    required String domain,
    bool useCache = true,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    final cacheKey = 'osint_domain_info_$domain';
    if (useCache) {
      final cached = await _cacheManager.get<Map<String, dynamic>>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.get(
        '/osint/domain-info',
        queryParameters: {'domain': domain},
      );

      final info = Map<String, dynamic>.from(response.data);

      if (useCache) {
        await _cacheManager.set(
          cacheKey,
          info,
          duration: const Duration(hours: 24),
        );
      }

      return success(info);
    } catch (e) {
      return failure('Failed to get domain info: ${e.toString()}');
    }
  }

  /// Поиск SSL сертификатов
  Future<Result<Map<String, dynamic>>> getSslInfo({
    required String domain,
    bool useCache = true,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    final cacheKey = 'osint_ssl_$domain';
    if (useCache) {
      final cached = await _cacheManager.get<Map<String, dynamic>>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.get(
        '/osint/ssl',
        queryParameters: {'domain': domain},
      );

      final sslInfo = Map<String, dynamic>.from(response.data);

      if (useCache) {
        await _cacheManager.set(
          cacheKey,
          sslInfo,
          duration: const Duration(hours: 12),
        );
      }

      return success(sslInfo);
    } catch (e) {
      return failure('Failed to get SSL info: ${e.toString()}');
    }
  }

  /// Поиск в социальных сетях
  Future<Result<List<Map<String, dynamic>>>> searchSocialMedia({
    required String query,
    List<String>? platforms,
    bool useCache = true,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    final cacheKey = 'osint_social_${query.hashCode}';
    if (useCache) {
      final cached = await _cacheManager.get<List<Map<String, dynamic>>>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.get(
        '/osint/social',
        queryParameters: {
          'query': query,
          if (platforms != null) 'platforms': platforms.join(','),
        },
      );

      final results = (response.data['results'] as List)
          .map((e) => Map<String, dynamic>.from(e))
          .toList();

      if (useCache) {
        await _cacheManager.set(
          cacheKey,
          results,
          duration: const Duration(hours: 6),
        );
      }

      return success(results);
    } catch (e) {
      return failure('Failed to search social media: ${e.toString()}');
    }
  }

  /// Анализ веб-технологий
  Future<Result<List<Map<String, dynamic>>>> analyzeTechnologies({
    required String url,
    bool useCache = true,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    final cacheKey = 'osint_tech_${url.hashCode}';
    if (useCache) {
      final cached = await _cacheManager.get<List<Map<String, dynamic>>>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.get(
        '/osint/technologies',
        queryParameters: {'url': url},
      );

      final technologies = (response.data['technologies'] as List)
          .map((e) => Map<String, dynamic>.from(e))
          .toList();

      if (useCache) {
        await _cacheManager.set(
          cacheKey,
          technologies,
          duration: const Duration(hours: 24),
        );
      }

      return success(technologies);
    } catch (e) {
      return failure('Failed to analyze technologies: ${e.toString()}');
    }
  }

  /// Comprehensive search across all OSINT sources
  Future<List<OSINTResult>> comprehensiveSearch(String query) async {
    final results = <OSINTResult>[];

    // Try to identify query type
    if (_isDomain(query)) {
      final subdomainsResult = await findSubdomains(domain: query);
      if (subdomainsResult.isSuccess) {
        final subdomains = subdomainsResult.value ?? [];
        for (final subdomain in subdomains) {
          results.add(OSINTResult(
            id: subdomain,
            type: OSINTResultType.subdomain,
            title: subdomain,
            description: 'Subdomain of $query',
            data: {'domain': query, 'subdomain': subdomain},
            timestamp: DateTime.now(),
            source: 'OSINT Service',
          ));
        }
      }
    }

    if (_isEmail(query)) {
      final breaches = await checkDataBreaches(email: query);
      for (final breach in breaches) {
        results.add(OSINTResult(
          id: breach,
          type: OSINTResultType.dataBreach,
          title: breach,
          description: 'Data breach found for $query',
          data: {'email': query, 'breach': breach},
          timestamp: DateTime.now(),
          source: 'OSINT Service',
        ));
      }
    }

    return results;
  }

  /// Enumerate subdomains (alias for findSubdomains)
  Future<List<String>> enumerateSubdomains(String domain) async {
    final result = await findSubdomains(domain: domain);
    return result.value ?? [];
  }

  /// Scan ports
  Future<List<int>> scanPorts(String target) async {
    if (!await _networkInfo.isConnected) {
      return [];
    }

    try {
      final response = await _dio.get(
        '/osint/ports',
        queryParameters: {'target': target},
      );

      return (response.data['ports'] as List)
          .map((e) => int.tryParse(e.toString()) ?? 0)
          .where((port) => port > 0)
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Check data breaches (alias for existing method)
  Future<List<String>> checkDataBreaches({required String email}) async {
    final result = await findDataBreaches(email: email);
    if (result.isSuccess && result.value != null) {
      return result.value!.map((e) => e['name']?.toString() ?? '').where((e) => e.isNotEmpty).toList();
    }
    return [];
  }

  bool _isDomain(String query) {
    return RegExp(r'^[a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(\.[a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$')
        .hasMatch(query);
  }

  bool _isEmail(String query) {
    return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(query);
  }
}

