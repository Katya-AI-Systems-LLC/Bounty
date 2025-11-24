import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../config/app_config.dart';
import '../utils/result.dart';

part 'shodan_api_client.g.dart';

@RestApi()
abstract class ShodanApiClient {
  factory ShodanApiClient(Dio dio, {String baseUrl}) = _ShodanApiClient;

  /// Получить информацию об аккаунте
  @GET('/api-info')
  Future<Map<String, dynamic>> getAccountInfo();

  /// Поиск хостов
  @GET('/shodan/host/search')
  Future<Map<String, dynamic>> searchHosts({
    @Query('query') required String query,
    @Query('page') int? page,
  });

  /// Получить информацию о хосте
  @GET('/shodan/host/{ip}')
  Future<Map<String, dynamic>> getHostInfo(@Path('ip') String ip);

  /// Поиск сервисов
  @GET('/shodan/host/count')
  Future<Map<String, dynamic>> countHosts({
    @Query('query') required String query,
  });

  /// Получить информацию о портах
  @GET('/shodan/ports')
  Future<List<int>> getPorts();

  /// Поиск по протоколу
  @GET('/shodan/protocols')
  Future<Map<String, dynamic>> getProtocols();
}

/// Сервис для работы с Shodan API
class ShodanService {
  final ShodanApiClient _apiClient;
  final Dio _dio;

  ShodanService({
    required Dio dio,
    String? baseUrl,
  })  : _dio = dio,
        _apiClient = ShodanApiClient(
          dio,
          baseUrl: baseUrl ?? AppConfig.shodanApiBase,
        );

  /// Получить информацию об аккаунте
  Future<Result<Map<String, dynamic>>> getAccountInfo() async {
    try {
      final response = await _apiClient.getAccountInfo();
      return success(response);
    } catch (e) {
      return failure('Failed to get account info: ${e.toString()}');
    }
  }

  /// Поиск хостов
  Future<Result<Map<String, dynamic>>> searchHosts({
    required String query,
    int? page,
  }) async {
    try {
      final response = await _apiClient.searchHosts(
        query: query,
        page: page,
      );
      return success(response);
    } catch (e) {
      return failure('Failed to search hosts: ${e.toString()}');
    }
  }

  /// Получить информацию о хосте
  Future<Result<Map<String, dynamic>>> getHostInfo(String ip) async {
    try {
      final response = await _apiClient.getHostInfo(ip);
      return success(response);
    } catch (e) {
      return failure('Failed to get host info: ${e.toString()}');
    }
  }

  /// Подсчет хостов
  Future<Result<Map<String, dynamic>>> countHosts(String query) async {
    try {
      final response = await _apiClient.countHosts(query: query);
      return success(response);
    } catch (e) {
      return failure('Failed to count hosts: ${e.toString()}');
    }
  }

  /// Получить список портов
  Future<Result<List<int>>> getPorts() async {
    try {
      final response = await _apiClient.getPorts();
      return success(response);
    } catch (e) {
      return failure('Failed to get ports: ${e.toString()}');
    }
  }

  /// Получить протоколы
  Future<Result<Map<String, dynamic>>> getProtocols() async {
    try {
      final response = await _apiClient.getProtocols();
      return success(response);
    } catch (e) {
      return failure('Failed to get protocols: ${e.toString()}');
    }
  }
}

