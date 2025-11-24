import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'bugcrowd_api.g.dart';

@RestApi(baseUrl: 'https://api.bugcrowd.com')
abstract class BugcrowdApi {
  factory BugcrowdApi(Dio dio, {String baseUrl}) = _BugcrowdApi;

  @GET('/programs')
  Future<ProgramsResponse> getPrograms({
    @Query('filter[search]') String? search,
    @Query('page[offset]') int? offset,
    @Query('page[limit]') int? limit,
  });

  @GET('/programs/{id}')
  Future<ProgramResponse> getProgram(@Path('id') String id);

  @GET('/submissions')
  Future<SubmissionsResponse> getSubmissions({
    @Query('filter[program]') String? programId,
    @Query('page[offset]') int? offset,
    @Query('page[limit]') int? limit,
  });

  @GET('/submissions/{id}')
  Future<SubmissionResponse> getSubmission(@Path('id') String id);

  @POST('/submissions')
  Future<SubmissionResponse> createSubmission(@Body() Map<String, dynamic> data);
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
  final ProgramAttributes attributes;

  Program({required this.id, required this.type, required this.attributes});
}

class ProgramAttributes {
  final String name;
  final String code;
  final String? submissionState;
  final String? triage;
  final String? currency;
  final bool? offersBounties;

  ProgramAttributes({
    required this.name,
    required this.code,
    this.submissionState,
    this.triage,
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

class SubmissionsResponse {
  final List<Submission> data;
  final Meta meta;

  SubmissionsResponse({required this.data, required this.meta});
}

class SubmissionResponse {
  final Submission data;

  SubmissionResponse({required this.data});
}

class Submission {
  final String id;
  final String type;
  final SubmissionAttributes attributes;

  Submission({required this.id, required this.type, required this.attributes});
}

class SubmissionAttributes {
  final String title;
  final String state;
  final String? severity;
  final String? weakness;
  final String submittedAt;
  final String? triagedAt;
  final String? closedAt;

  SubmissionAttributes({
    required this.title,
    required this.state,
    this.severity,
    this.weakness,
    required this.submittedAt,
    this.triagedAt,
    this.closedAt,
  });
}

