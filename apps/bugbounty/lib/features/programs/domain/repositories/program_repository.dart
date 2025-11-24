import '../entities/program.dart';

abstract class ProgramRepository {
  Future<List<Program>> getAllPrograms();
  Future<Program?> getProgramById(String id);
}

