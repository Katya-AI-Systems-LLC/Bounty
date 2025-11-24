class Program {
  final String id;
  final String name;
  final String platform;
  final String type;
  final bool offersBounties;
  final String? currency;
  final List<String>? scope;
  final List<String>? outOfScope;

  Program({
    required this.id,
    required this.name,
    required this.platform,
    required this.type,
    required this.offersBounties,
    this.currency,
    this.scope,
    this.outOfScope,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'platform': platform,
      'type': type,
      'offersBounties': offersBounties,
      'currency': currency,
      'scope': scope,
      'outOfScope': outOfScope,
    };
  }

  factory Program.fromMap(Map<String, dynamic> map) {
    return Program(
      id: map['id'] as String,
      name: map['name'] as String,
      platform: map['platform'] as String,
      type: map['type'] as String,
      offersBounties: map['offersBounties'] as bool,
      currency: map['currency'] as String?,
      scope: map['scope'] != null ? List<String>.from(map['scope']) : null,
      outOfScope: map['outOfScope'] != null
          ? List<String>.from(map['outOfScope'])
          : null,
    );
  }
}

