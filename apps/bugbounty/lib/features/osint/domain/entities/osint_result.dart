class OSINTResult {
  final String type;
  final String query;
  final Map<String, dynamic> data;
  final DateTime timestamp;

  OSINTResult({
    required this.type,
    required this.query,
    required this.data,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  OSINTResult copyWith({
    String? type,
    String? query,
    Map<String, dynamic>? data,
    DateTime? timestamp,
  }) {
    return OSINTResult(
      type: type ?? this.type,
      query: query ?? this.query,
      data: data ?? this.data,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}

