import '../entities/osint_result.dart';

abstract class OSINTRepository {
  Future<OSINTResult> searchDomain(String domain);
  Future<OSINTResult> searchIP(String ip);
  Future<OSINTResult> searchEmail(String email);
}

