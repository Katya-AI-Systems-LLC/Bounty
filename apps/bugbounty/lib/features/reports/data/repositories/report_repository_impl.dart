import 'package:hive/hive.dart';
import '../../domain/repositories/report_repository.dart';
import '../../domain/entities/report.dart';

class ReportRepositoryImpl implements ReportRepository {
  late final Box<Map> _box;

  ReportRepositoryImpl() {
    _box = Hive.box<Map>('reports');
  }

  @override
  Future<List<Report>> getAllReports() async {
    final reports = _box.values.toList();
    return reports.map((data) => Report.fromMap(Map<String, dynamic>.from(data))).toList();
  }

  @override
  Future<Report?> getReportById(String id) async {
    final data = _box.get(id);
    if (data == null) return null;
    return Report.fromMap(Map<String, dynamic>.from(data));
  }

  @override
  Future<Report> createReport(Report report) async {
    await _box.put(report.id, report.toMap());
    return report;
  }

  @override
  Future<Report> updateReport(Report report) async {
    await _box.put(report.id, report.toMap());
    return report;
  }

  @override
  Future<void> deleteReport(String id) async {
    await _box.delete(id);
  }

  @override
  Future<List<Report>> getReportsByStatus(String status) async {
    final allReports = await getAllReports();
    return allReports.where((r) => r.status == status).toList();
  }

  @override
  Future<List<Report>> getReportsBySeverity(String severity) async {
    final allReports = await getAllReports();
    return allReports.where((r) => r.severity == severity).toList();
  }
}

