import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../core/config/app_config.dart';

part 'osint_api.g.dart';

@RestApi(baseUrl: 'https://api.example.com/osint')
abstract class OSINTApi {
  factory OSINTApi(Dio dio, {String baseUrl}) = _OSINTApi;

  @GET('/domain/{domain}')
  Future<DomainInfo> getDomainInfo(@Path('domain') String domain);

  @GET('/ip/{ip}')
  Future<IPInfo> getIPInfo(@Path('ip') String ip);

  @GET('/email/{email}')
  Future<EmailInfo> getEmailInfo(@Path('email') String email);

  @GET('/subdomains/{domain}')
  Future<SubdomainsResponse> getSubdomains(@Path('domain') String domain);

  @GET('/dns/{domain}')
  Future<DNSInfo> getDNSInfo(@Path('domain') String domain);

  @GET('/whois/{domain}')
  Future<WhoisInfo> getWhoisInfo(@Path('domain') String domain);

  @GET('/breach/{email}')
  Future<BreachInfo> checkBreach(@Path('email') String email);
}

class DomainInfo {
  final String domain;
  final String? registrar;
  final DateTime? creationDate;
  final DateTime? expirationDate;
  final List<String>? nameServers;
  final String? status;

  DomainInfo({
    required this.domain,
    this.registrar,
    this.creationDate,
    this.expirationDate,
    this.nameServers,
    this.status,
  });
}

class IPInfo {
  final String ip;
  final String? country;
  final String? city;
  final String? isp;
  final double? latitude;
  final double? longitude;
  final String? organization;

  IPInfo({
    required this.ip,
    this.country,
    this.city,
    this.isp,
    this.latitude,
    this.longitude,
    this.organization,
  });
}

class EmailInfo {
  final String email;
  final bool? isValid;
  final bool? isDisposable;
  final String? provider;
  final List<String>? breaches;

  EmailInfo({
    required this.email,
    this.isValid,
    this.isDisposable,
    this.provider,
    this.breaches,
  });
}

class SubdomainsResponse {
  final String domain;
  final List<String> subdomains;
  final int total;

  SubdomainsResponse({
    required this.domain,
    required this.subdomains,
    required this.total,
  });
}

class DNSInfo {
  final String domain;
  final List<DNSRecord> records;

  DNSInfo({
    required this.domain,
    required this.records,
  });
}

class DNSRecord {
  final String type;
  final String name;
  final String value;
  final int? ttl;

  DNSRecord({
    required this.type,
    required this.name,
    required this.value,
    this.ttl,
  });
}

class WhoisInfo {
  final String domain;
  final String? registrar;
  final DateTime? creationDate;
  final DateTime? expirationDate;
  final String? registrant;
  final String? adminContact;
  final String? techContact;

  WhoisInfo({
    required this.domain,
    this.registrar,
    this.creationDate,
    this.expirationDate,
    this.registrant,
    this.adminContact,
    this.techContact,
  });
}

class BreachInfo {
  final String email;
  final List<Breach> breaches;
  final int total;

  BreachInfo({
    required this.email,
    required this.breaches,
    required this.total,
  });
}

class Breach {
  final String name;
  final DateTime breachDate;
  final int? accountsAffected;
  final String? description;

  Breach({
    required this.name,
    required this.breachDate,
    this.accountsAffected,
    this.description,
  });
}

