import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/report_repository.dart';
import '../../domain/entities/report.dart';

final reportsProvider = FutureProvider<List<Report>>((ref) async {
  final reportRepo = ref.watch(reportRepositoryProvider);
  return await reportRepo.getAllReports();
});

final reportProvider = FutureProvider.family<Report?, String>((ref, reportId) async {
  final reportRepo = ref.watch(reportRepositoryProvider);
  return await reportRepo.getReportById(reportId);
});

final reportsByStatusProvider = FutureProvider.family<List<Report>, String>((ref, status) async {
  final reportRepo = ref.watch(reportRepositoryProvider);
  return await reportRepo.getReportsByStatus(status);
});

final reportsBySeverityProvider = FutureProvider.family<List<Report>, String>((ref, severity) async {
  final reportRepo = ref.watch(reportRepositoryProvider);
  return await reportRepo.getReportsBySeverity(severity);
});

final filteredReportsProvider = Provider<AsyncValue<List<Report>>>((ref) {
  final reportsAsync = ref.watch(reportsProvider);
  final filter = ref.watch(reportFilterProvider);

  return reportsAsync.when(
    data: (reports) {
      var filtered = reports;

      if (filter.status != null) {
        filtered = filtered.where((r) => r.status == filter.status).toList();
      }

      if (filter.severity != null) {
        filtered = filtered.where((r) => r.severity == filter.severity).toList();
      }

      if (filter.programId != null) {
        filtered = filtered.where((r) => r.programId == filter.programId).toList();
      }

      if (filter.searchQuery != null && filter.searchQuery!.isNotEmpty) {
        final query = filter.searchQuery!.toLowerCase();
        filtered = filtered.where((r) {
          return r.title.toLowerCase().contains(query) ||
              r.description.toLowerCase().contains(query);
        }).toList();
      }

      // Sort
      if (filter.sortBy != null) {
        switch (filter.sortBy) {
          case 'date':
            filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
            break;
          case 'severity':
            final severityOrder = {'Critical': 0, 'High': 1, 'Medium': 2, 'Low': 3, 'Info': 4};
            filtered.sort((a, b) {
              final aOrder = severityOrder[a.severity] ?? 99;
              final bOrder = severityOrder[b.severity] ?? 99;
              return aOrder.compareTo(bOrder);
            });
            break;
          case 'bounty':
            filtered.sort((a, b) {
              final aBounty = _parseBounty(a.bounty);
              final bBounty = _parseBounty(b.bounty);
              return bBounty.compareTo(aBounty);
            });
            break;
        }
      }

      return AsyncValue.data(filtered);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stack) => AsyncValue.error(error, stack),
  );
});

double _parseBounty(String? bounty) {
  if (bounty == null || bounty == 'Pending') return 0;
  final cleaned = bounty.replaceAll('\$', '').replaceAll(',', '');
  return double.tryParse(cleaned) ?? 0;
}

final reportFilterProvider = StateNotifierProvider<ReportFilterNotifier, ReportFilter>((ref) {
  return ReportFilterNotifier();
});

class ReportFilter {
  final String? status;
  final String? severity;
  final String? programId;
  final String? searchQuery;
  final String? sortBy;

  ReportFilter({
    this.status,
    this.severity,
    this.programId,
    this.searchQuery,
    this.sortBy,
  });

  ReportFilter copyWith({
    String? status,
    String? severity,
    String? programId,
    String? searchQuery,
    String? sortBy,
  }) {
    return ReportFilter(
      status: status ?? this.status,
      severity: severity ?? this.severity,
      programId: programId ?? this.programId,
      searchQuery: searchQuery ?? this.searchQuery,
      sortBy: sortBy ?? this.sortBy,
    );
  }
}

class ReportFilterNotifier extends StateNotifier<ReportFilter> {
  ReportFilterNotifier() : super(ReportFilter());

  void setStatus(String? status) {
    state = state.copyWith(status: status);
  }

  void setSeverity(String? severity) {
    state = state.copyWith(severity: severity);
  }

  void setProgramId(String? programId) {
    state = state.copyWith(programId: programId);
  }

  void setSearchQuery(String? query) {
    state = state.copyWith(searchQuery: query);
  }

  void setSortBy(String? sortBy) {
    state = state.copyWith(sortBy: sortBy);
  }

  void clearFilters() {
    state = ReportFilter();
  }
}

final createReportProvider = StateNotifierProvider<CreateReportNotifier, CreateReportState>((ref) {
  return CreateReportNotifier(ref);
});

class CreateReportState {
  final bool isSubmitting;
  final String? error;
  final Report? createdReport;

  CreateReportState({
    this.isSubmitting = false,
    this.error,
    this.createdReport,
  });

  CreateReportState copyWith({
    bool? isSubmitting,
    String? error,
    Report? createdReport,
  }) {
    return CreateReportState(
      isSubmitting: isSubmitting ?? this.isSubmitting,
      error: error,
      createdReport: createdReport ?? this.createdReport,
    );
  }
}

class CreateReportNotifier extends StateNotifier<CreateReportState> {
  final Ref _ref;

  CreateReportNotifier(this._ref) : super(CreateReportState());

  Future<void> createReport(Report report) async {
    state = state.copyWith(isSubmitting: true, error: null);

    try {
      final reportRepo = _ref.read(reportRepositoryProvider);
      final created = await reportRepo.createReport(report);
      
      state = state.copyWith(
        isSubmitting: false,
        createdReport: created,
      );
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        error: e.toString(),
      );
    }
  }

  void reset() {
    state = CreateReportState();
  }
}

