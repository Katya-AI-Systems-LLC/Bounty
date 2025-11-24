class Report {
  final String id;
  final String title;
  final String programId;
  final String programName;
  final String severity;
  final String status;
  final String description;
  final String stepsToReproduce;
  final String? proofOfConcept;
  final String impact;
  final String? recommendations;
  final String? bounty;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? triagedAt;
  final DateTime? resolvedAt;

  Report({
    required this.id,
    required this.title,
    required this.programId,
    required this.programName,
    required this.severity,
    required this.status,
    required this.description,
    required this.stepsToReproduce,
    this.proofOfConcept,
    required this.impact,
    this.recommendations,
    this.bounty,
    required this.createdAt,
    this.updatedAt,
    this.triagedAt,
    this.resolvedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'programId': programId,
      'programName': programName,
      'severity': severity,
      'status': status,
      'description': description,
      'stepsToReproduce': stepsToReproduce,
      'proofOfConcept': proofOfConcept,
      'impact': impact,
      'recommendations': recommendations,
      'bounty': bounty,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'triagedAt': triagedAt?.toIso8601String(),
      'resolvedAt': resolvedAt?.toIso8601String(),
    };
  }

  factory Report.fromMap(Map<String, dynamic> map) {
    return Report(
      id: map['id'] as String,
      title: map['title'] as String,
      programId: map['programId'] as String,
      programName: map['programName'] as String,
      severity: map['severity'] as String,
      status: map['status'] as String,
      description: map['description'] as String,
      stepsToReproduce: map['stepsToReproduce'] as String,
      proofOfConcept: map['proofOfConcept'] as String?,
      impact: map['impact'] as String,
      recommendations: map['recommendations'] as String?,
      bounty: map['bounty'] as String?,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: map['updatedAt'] != null
          ? DateTime.parse(map['updatedAt'] as String)
          : null,
      triagedAt: map['triagedAt'] != null
          ? DateTime.parse(map['triagedAt'] as String)
          : null,
      resolvedAt: map['resolvedAt'] != null
          ? DateTime.parse(map['resolvedAt'] as String)
          : null,
    );
  }

  Report copyWith({
    String? id,
    String? title,
    String? programId,
    String? programName,
    String? severity,
    String? status,
    String? description,
    String? stepsToReproduce,
    String? proofOfConcept,
    String? impact,
    String? recommendations,
    String? bounty,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? triagedAt,
    DateTime? resolvedAt,
  }) {
    return Report(
      id: id ?? this.id,
      title: title ?? this.title,
      programId: programId ?? this.programId,
      programName: programName ?? this.programName,
      severity: severity ?? this.severity,
      status: status ?? this.status,
      description: description ?? this.description,
      stepsToReproduce: stepsToReproduce ?? this.stepsToReproduce,
      proofOfConcept: proofOfConcept ?? this.proofOfConcept,
      impact: impact ?? this.impact,
      recommendations: recommendations ?? this.recommendations,
      bounty: bounty ?? this.bounty,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      triagedAt: triagedAt ?? this.triagedAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
    );
  }
}

