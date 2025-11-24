import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../features/reports/domain/repositories/report_repository.dart';
import '../../../../features/reports/domain/entities/report.dart';
import '../../../../features/programs/domain/repositories/program_repository.dart';
import '../../../../features/programs/domain/entities/program.dart';

final dashboardStatsProvider = FutureProvider<DashboardStats>((ref) async {
  final reportRepo = ref.watch(reportRepositoryProvider);
  final programRepo = ref.watch(programRepositoryProvider);

  final reports = await reportRepo.getAllReports();
  final programs = await programRepo.getAllPrograms();

  final totalReports = reports.length;
  final activePrograms = programs.length;
  
  // Calculate total bounty
  final totalBounty = reports
      .where((r) => r.bounty != null)
      .fold<double>(0, (sum, r) {
    final bountyStr = r.bounty!.replaceAll('\$', '').replaceAll(',', '');
    return sum + (double.tryParse(bountyStr) ?? 0);
  });

  // This month reports
  final now = DateTime.now();
  final thisMonthReports = reports.where((r) {
    return r.createdAt.year == now.year && r.createdAt.month == now.month;
  }).length;

  // Severity breakdown
  final severityBreakdown = <String, int>{};
  for (final report in reports) {
    severityBreakdown[report.severity] = 
        (severityBreakdown[report.severity] ?? 0) + 1;
  }

  return DashboardStats(
    totalReports: totalReports,
    activePrograms: activePrograms,
    totalBounty: totalBounty,
    thisMonthReports: thisMonthReports,
    severityBreakdown: severityBreakdown,
  );
});

class DashboardStats {
  final int totalReports;
  final int activePrograms;
  final double totalBounty;
  final int thisMonthReports;
  final Map<String, int> severityBreakdown;

  DashboardStats({
    required this.totalReports,
    required this.activePrograms,
    required this.totalBounty,
    required this.thisMonthReports,
    required this.severityBreakdown,
  });
}

final recentReportsProvider = FutureProvider<List<ReportSummary>>((ref) async {
  final reportRepo = ref.watch(reportRepositoryProvider);
  final reports = await reportRepo.getAllReports();
  
  // Sort by creation date, get latest 5
  reports.sort((a, b) => b.createdAt.compareTo(a.createdAt));
  
  return reports.take(5).map((r) => ReportSummary(
    id: r.id,
    title: r.title,
    program: r.programName,
    severity: r.severity,
    status: r.status,
    bounty: r.bounty,
    date: r.createdAt,
  )).toList();
});

class ReportSummary {
  final String id;
  final String title;
  final String program;
  final String severity;
  final String status;
  final String? bounty;
  final DateTime date;

  ReportSummary({
    required this.id,
    required this.title,
    required this.program,
    required this.severity,
    required this.status,
    this.bounty,
    required this.date,
  });
}

final activeProgramsProvider = FutureProvider<List<ProgramSummary>>((ref) async {
  final programRepo = ref.watch(programRepositoryProvider);
  final programs = await programRepo.getAllPrograms();
  
  return programs.take(5).map((p) => ProgramSummary(
    id: p.id,
    name: p.name,
    type: p.type,
    bounty: p.offersBounties ? 'High' : 'Low',
    reports: 0, // TODO: Get actual report count
  )).toList();
});

class ProgramSummary {
  final String id;
  final String name;
  final String type;
  final String bounty;
  final int reports;

  ProgramSummary({
    required this.id,
    required this.name,
    required this.type,
    required this.bounty,
    required this.reports,
  });
}

