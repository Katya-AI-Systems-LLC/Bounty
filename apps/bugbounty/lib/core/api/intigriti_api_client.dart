import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../config/app_config.dart';
import '../utils/result.dart';

part 'intigriti_api_client.g.dart';

@RestApi()
abstract class IntigritiApiClient {
  factory IntigritiApiClient(Dio dio, {String baseUrl}) = _IntigritiApiClient;

  /// Получить информацию о пользователе
  @GET('/user')
  Future<Map<String, dynamic>> getUser();

  /// Получить список программ
  @GET('/programs')
  Future<List<Map<String, dynamic>>> getPrograms({
    @Query('page') int? page,
    @Query('limit') int? limit,
  });

  /// Получить детали программы
  @GET('/programs/{id}')
  Future<Map<String, dynamic>> getProgram(@Path('id') String id);

  /// Получить отчеты
  @GET('/submissions')
  Future<List<Map<String, dynamic>>> getSubmissions({
    @Query('page') int? page,
    @Query('limit') int? limit,
    @Query('status') String? status,
  });

  /// Получить детали отчета
  @GET('/submissions/{id}')
  Future<Map<String, dynamic>> getSubmission(@Path('id') String id);

  /// Создать новый отчет
  @POST('/submissions')
  Future<Map<String, dynamic>> createSubmission(@Body() Map<String, dynamic> data);

  /// Обновить отчет
  @PUT('/submissions/{id}')
  Future<Map<String, dynamic>> updateSubmission(
    @Path('id') String id,
    @Body() Map<String, dynamic> data,
  );
}

/// Сервис для работы с Intigriti API
class IntigritiService {
  final IntigritiApiClient _apiClient;
  final Dio _dio;

  IntigritiService({
    required Dio dio,
    String? baseUrl,
  })  : _dio = dio,
        _apiClient = IntigritiApiClient(
          dio,
          baseUrl: baseUrl ?? AppConfig.intigritiApiBase,
        );

  /// Получить информацию о пользователе
  Future<Result<Map<String, dynamic>>> getUser() async {
    try {
      final response = await _apiClient.getUser();
      return success(response);
    } catch (e) {
      return failure('Failed to get user: ${e.toString()}');
    }
  }

  /// Получить список программ
  Future<Result<List<Map<String, dynamic>>>> getPrograms({
    int? page,
    int? limit,
  }) async {
    try {
      final response = await _apiClient.getPrograms(
        page: page,
        limit: limit,
      );
      return success(response);
    } catch (e) {
      return failure('Failed to get programs: ${e.toString()}');
    }
  }

  /// Получить детали программы
  Future<Result<Map<String, dynamic>>> getProgram(String id) async {
    try {
      final response = await _apiClient.getProgram(id);
      return success(response);
    } catch (e) {
      return failure('Failed to get program: ${e.toString()}');
    }
  }

  /// Получить отчеты
  Future<Result<List<Map<String, dynamic>>>> getSubmissions({
    int? page,
    int? limit,
    String? status,
  }) async {
    try {
      final response = await _apiClient.getSubmissions(
        page: page,
        limit: limit,
        status: status,
      );
      return success(response);
    } catch (e) {
      return failure('Failed to get submissions: ${e.toString()}');
    }
  }

  /// Получить детали отчета
  Future<Result<Map<String, dynamic>>> getSubmission(String id) async {
    try {
      final response = await _apiClient.getSubmission(id);
      return success(response);
    } catch (e) {
      return failure('Failed to get submission: ${e.toString()}');
    }
  }

  /// Создать новый отчет
  Future<Result<Map<String, dynamic>>> createSubmission(
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await _apiClient.createSubmission(data);
      return success(response);
    } catch (e) {
      return failure('Failed to create submission: ${e.toString()}');
    }
  }

  /// Обновить отчет
  Future<Result<Map<String, dynamic>>> updateSubmission(
    String id,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await _apiClient.updateSubmission(id, data);
      return success(response);
    } catch (e) {
      return failure('Failed to update submission: ${e.toString()}');
    }
  }
}

