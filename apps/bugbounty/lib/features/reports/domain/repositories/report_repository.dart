import '../entities/report.dart';

abstract class ReportRepository {
  Future<List<Report>> getAllReports();
  Future<Report?> getReportById(String id);
  Future<Report> createReport(Report report);
  Future<Report> updateReport(Report report);
  Future<void> deleteReport(String id);
  Future<List<Report>> getReportsByStatus(String status);
  Future<List<Report>> getReportsBySeverity(String severity);
}

