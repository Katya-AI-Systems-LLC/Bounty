import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../config/app_config.dart';
import '../utils/result.dart';

part 'virustotal_api_client.g.dart';

@RestApi()
abstract class VirusTotalApiClient {
  factory VirusTotalApiClient(Dio dio, {String baseUrl}) = _VirusTotalApiClient;

  /// Сканировать URL
  @POST('/urls')
  Future<Map<String, dynamic>> scanUrl(@Body() Map<String, dynamic> data);

  /// Получить отчет о URL
  @GET('/urls/{id}')
  Future<Map<String, dynamic>> getUrlReport(@Path('id') String id);

  /// Сканировать файл
  @POST('/files')
  Future<Map<String, dynamic>> scanFile(@Body() FormData data);

  /// Получить отчет о файле
  @GET('/files/{id}')
  Future<Map<String, dynamic>> getFileReport(@Path('id') String id);

  /// Получить отчет о домене
  @GET('/domains/{domain}')
  Future<Map<String, dynamic>> getDomainReport(@Path('domain') String domain);

  /// Получить отчет об IP адресе
  @GET('/ip_addresses/{ip}')
  Future<Map<String, dynamic>> getIpReport(@Path('ip') String ip);

  /// Получить комментарии
  @GET('/comments/{id}')
  Future<Map<String, dynamic>> getComments(@Path('id') String id);

  /// Добавить комментарий
  @POST('/comments')
  Future<Map<String, dynamic>> addComment(@Body() Map<String, dynamic> data);
}

/// Сервис для работы с VirusTotal API
class VirusTotalService {
  final VirusTotalApiClient _apiClient;
  final Dio _dio;

  VirusTotalService({
    required Dio dio,
    String? baseUrl,
  })  : _dio = dio,
        _apiClient = VirusTotalApiClient(
          dio,
          baseUrl: baseUrl ?? AppConfig.virustotalApiBase,
        );

  /// Сканировать URL
  Future<Result<Map<String, dynamic>>> scanUrl(String url) async {
    try {
      final response = await _apiClient.scanUrl({'url': url});
      return success(response);
    } catch (e) {
      return failure('Failed to scan URL: ${e.toString()}');
    }
  }

  /// Получить отчет о URL
  Future<Result<Map<String, dynamic>>> getUrlReport(String urlId) async {
    try {
      final response = await _apiClient.getUrlReport(urlId);
      return success(response);
    } catch (e) {
      return failure('Failed to get URL report: ${e.toString()}');
    }
  }

  /// Сканировать файл
  Future<Result<Map<String, dynamic>>> scanFile(String filePath) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath),
      });
      final response = await _apiClient.scanFile(formData);
      return success(response);
    } catch (e) {
      return failure('Failed to scan file: ${e.toString()}');
    }
  }

  /// Получить отчет о файле
  Future<Result<Map<String, dynamic>>> getFileReport(String fileId) async {
    try {
      final response = await _apiClient.getFileReport(fileId);
      return success(response);
    } catch (e) {
      return failure('Failed to get file report: ${e.toString()}');
    }
  }

  /// Получить отчет о домене
  Future<Result<Map<String, dynamic>>> getDomainReport(String domain) async {
    try {
      final response = await _apiClient.getDomainReport(domain);
      return success(response);
    } catch (e) {
      return failure('Failed to get domain report: ${e.toString()}');
    }
  }

  /// Получить отчет об IP адресе
  Future<Result<Map<String, dynamic>>> getIpReport(String ip) async {
    try {
      final response = await _apiClient.getIpReport(ip);
      return success(response);
    } catch (e) {
      return failure('Failed to get IP report: ${e.toString()}');
    }
  }

  /// Получить комментарии
  Future<Result<Map<String, dynamic>>> getComments(String resourceId) async {
    try {
      final response = await _apiClient.getComments(resourceId);
      return success(response);
    } catch (e) {
      return failure('Failed to get comments: ${e.toString()}');
    }
  }

  /// Добавить комментарий
  Future<Result<Map<String, dynamic>>> addComment(
    String resourceId,
    String comment,
  ) async {
    try {
      final response = await _apiClient.addComment({
        'resource': resourceId,
        'comment': comment,
      });
      return success(response);
    } catch (e) {
      return failure('Failed to add comment: ${e.toString()}');
    }
  }
}

