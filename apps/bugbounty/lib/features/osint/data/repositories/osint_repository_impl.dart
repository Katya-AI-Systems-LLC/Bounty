import '../datasources/osint_api.dart';
import '../../domain/repositories/osint_repository.dart';
import '../../domain/entities/osint_result.dart';

class OSINTRepositoryImpl implements OSINTRepository {
  final OSINTApi _api;

  OSINTRepositoryImpl(this._api);

  @override
  Future<OSINTResult> searchDomain(String domain) async {
    try {
      final domainInfo = await _api.getDomainInfo(domain);
      final subdomains = await _api.getSubdomains(domain);
      final dnsInfo = await _api.getDNSInfo(domain);
      final whoisInfo = await _api.getWhoisInfo(domain);

      return OSINTResult(
        type: 'domain',
        query: domain,
        data: {
          'domain': domainInfo.domain,
          'registrar': domainInfo.registrar,
          'creationDate': domainInfo.creationDate?.toIso8601String(),
          'expirationDate': domainInfo.expirationDate?.toIso8601String(),
          'nameServers': domainInfo.nameServers,
          'subdomains': subdomains.subdomains,
          'dnsRecords': dnsInfo.records.map((r) => {
            'type': r.type,
            'name': r.name,
            'value': r.value,
          }).toList(),
          'whois': {
            'registrar': whoisInfo.registrar,
            'registrant': whoisInfo.registrant,
          },
        },
      );
    } catch (e) {
      throw Exception('Failed to search domain: $e');
    }
  }

  @override
  Future<OSINTResult> searchIP(String ip) async {
    try {
      final ipInfo = await _api.getIPInfo(ip);

      return OSINTResult(
        type: 'ip',
        query: ip,
        data: {
          'ip': ipInfo.ip,
          'country': ipInfo.country,
          'city': ipInfo.city,
          'isp': ipInfo.isp,
          'latitude': ipInfo.latitude,
          'longitude': ipInfo.longitude,
          'organization': ipInfo.organization,
        },
      );
    } catch (e) {
      throw Exception('Failed to search IP: $e');
    }
  }

  @override
  Future<OSINTResult> searchEmail(String email) async {
    try {
      final emailInfo = await _api.getEmailInfo(email);
      final breachInfo = await _api.checkBreach(email);

      return OSINTResult(
        type: 'email',
        query: email,
        data: {
          'email': emailInfo.email,
          'isValid': emailInfo.isValid,
          'isDisposable': emailInfo.isDisposable,
          'provider': emailInfo.provider,
          'breaches': breachInfo.breaches.map((b) => {
            'name': b.name,
            'date': b.breachDate.toIso8601String(),
            'accountsAffected': b.accountsAffected,
          }).toList(),
        },
      );
    } catch (e) {
      throw Exception('Failed to search email: $e');
    }
  }
}

