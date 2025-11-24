import '../datasources/hackerone_api.dart';
import '../datasources/bugcrowd_api.dart';
import '../../domain/repositories/program_repository.dart';
import '../../domain/entities/program.dart';

class ProgramRepositoryImpl implements ProgramRepository {
  final HackerOneApi _hackerOneApi;
  final BugcrowdApi _bugcrowdApi;

  ProgramRepositoryImpl(this._hackerOneApi, this._bugcrowdApi);

  @override
  Future<List<Program>> getAllPrograms() async {
    try {
      final hackerOnePrograms = await _hackerOneApi.getPrograms();
      final bugcrowdPrograms = await _bugcrowdApi.getPrograms();

      final programs = <Program>[];

      // Convert HackerOne programs
      for (final p in hackerOnePrograms.data) {
        programs.add(Program(
          id: p.id,
          name: p.attributes.name,
          platform: 'HackerOne',
          type: p.attributes.submissionState ?? 'Unknown',
          offersBounties: p.attributes.offersBounties == 'true',
          currency: p.attributes.currency,
        ));
      }

      // Convert Bugcrowd programs
      for (final p in bugcrowdPrograms.data) {
        programs.add(Program(
          id: p.id,
          name: p.attributes.name,
          platform: 'Bugcrowd',
          type: p.attributes.submissionState ?? 'Unknown',
          offersBounties: p.attributes.offersBounties ?? false,
          currency: p.attributes.currency,
        ));
      }

      return programs;
    } catch (e) {
      throw Exception('Failed to fetch programs: $e');
    }
  }

  @override
  Future<Program?> getProgramById(String id) async {
    try {
      // Try HackerOne first
      try {
        final response = await _hackerOneApi.getProgram(id);
        final p = response.data;
        return Program(
          id: p.id,
          name: p.attributes.name,
          platform: 'HackerOne',
          type: p.attributes.submissionState ?? 'Unknown',
          offersBounties: p.attributes.offersBounties == 'true',
          currency: p.attributes.currency,
        );
      } catch (_) {
        // Try Bugcrowd
        final response = await _bugcrowdApi.getProgram(id);
        final p = response.data;
        return Program(
          id: p.id,
          name: p.attributes.name,
          platform: 'Bugcrowd',
          type: p.attributes.submissionState ?? 'Unknown',
          offersBounties: p.attributes.offersBounties ?? false,
          currency: p.attributes.currency,
        );
      }
    } catch (e) {
      throw Exception('Failed to fetch program: $e');
    }
  }
}

