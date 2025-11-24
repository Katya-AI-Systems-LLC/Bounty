import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'hackerone_api.g.dart';

@RestApi(baseUrl: 'https://api.hackerone.com/v1')
abstract class HackerOneApi {
  factory HackerOneApi(Dio dio, {String baseUrl}) = _HackerOneApi;

  @GET('/hackers/programs')
  Future<ProgramsResponse> getPrograms({
    @Query('page[offset]') int? offset,
    @Query('page[limit]') int? limit,
  });

  @GET('/hackers/programs/{id}')
  Future<ProgramResponse> getProgram(@Path('id') String id);

  @GET('/hackers/reports')
  Future<ReportsResponse> getReports({
    @Query('page[offset]') int? offset,
    @Query('page[limit]') int? limit,
  });

  @GET('/hackers/reports/{id}')
  Future<ReportResponse> getReport(@Path('id') String id);

  @POST('/hackers/reports')
  Future<ReportResponse> createReport(@Body() Map<String, dynamic> data);
}

class ProgramsResponse {
  final List<Program> data;
  final Meta meta;

  ProgramsResponse({required this.data, required this.meta});
}

class ProgramResponse {
  final Program data;

  ProgramResponse({required this.data});
}

class Program {
  final String id;
  final String type;
  final Attributes attributes;

  Program({required this.id, required this.type, required this.attributes});
}

class Attributes {
  final String name;
  final String handle;
  final String? submissionState;
  final String? triageActive;
  final String? state;
  final String? currency;
  final String? offersBounties;

  Attributes({
    required this.name,
    required this.handle,
    this.submissionState,
    this.triageActive,
    this.state,
    this.currency,
    this.offersBounties,
  });
}

class Meta {
  final int total;
  final int limit;
  final int offset;

  Meta({
    required this.total,
    required this.limit,
    required this.offset,
  });
}

class ReportsResponse {
  final List<Report> data;
  final Meta meta;

  ReportsResponse({required this.data, required this.meta});
}

class ReportResponse {
  final Report data;

  ReportResponse({required this.data});
}

class Report {
  final String id;
  final String type;
  final ReportAttributes attributes;

  Report({required this.id, required this.type, required this.attributes});
}

class ReportAttributes {
  final String title;
  final String state;
  final String severity;
  final String? weakness;
  final String createdAt;
  final String? triagedAt;
  final String? closedAt;

  ReportAttributes({
    required this.title,
    required this.state,
    required this.severity,
    this.weakness,
    required this.createdAt,
    this.triagedAt,
    this.closedAt,
  });
}

