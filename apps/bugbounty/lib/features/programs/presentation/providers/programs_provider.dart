import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/program_repository.dart';
import '../../domain/entities/program.dart';

final programsProvider = FutureProvider<List<Program>>((ref) async {
  final programRepo = ref.watch(programRepositoryProvider);
  return await programRepo.getAllPrograms();
});

final programProvider = FutureProvider.family<Program?, String>((ref, programId) async {
  final programRepo = ref.watch(programRepositoryProvider);
  return await programRepo.getProgramById(programId);
});

final filteredProgramsProvider = Provider<AsyncValue<List<Program>>>((ref) {
  final programsAsync = ref.watch(programsProvider);
  final filter = ref.watch(programFilterProvider);

  return programsAsync.when(
    data: (programs) {
      var filtered = programs;

      if (filter.type != null) {
        filtered = filtered.where((p) => p.type == filter.type).toList();
      }

      if (filter.platform != null) {
        filtered = filtered.where((p) => p.platform == filter.platform).toList();
      }

      if (filter.searchQuery != null && filter.searchQuery!.isNotEmpty) {
        final query = filter.searchQuery!.toLowerCase();
        filtered = filtered.where((p) {
          return p.name.toLowerCase().contains(query);
        }).toList();
      }

      return AsyncValue.data(filtered);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stack) => AsyncValue.error(error, stack),
  );
});

final programFilterProvider = StateNotifierProvider<ProgramFilterNotifier, ProgramFilter>((ref) {
  return ProgramFilterNotifier();
});

class ProgramFilter {
  final String? type;
  final String? platform;
  final String? searchQuery;

  ProgramFilter({
    this.type,
    this.platform,
    this.searchQuery,
  });

  ProgramFilter copyWith({
    String? type,
    String? platform,
    String? searchQuery,
  }) {
    return ProgramFilter(
      type: type ?? this.type,
      platform: platform ?? this.platform,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class ProgramFilterNotifier extends StateNotifier<ProgramFilter> {
  ProgramFilterNotifier() : super(ProgramFilter());

  void setType(String? type) {
    state = state.copyWith(type: type);
  }

  void setPlatform(String? platform) {
    state = state.copyWith(platform: platform);
  }

  void setSearchQuery(String? query) {
    state = state.copyWith(searchQuery: query);
  }

  void clearFilters() {
    state = ProgramFilter();
  }
}

