import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/osint_repository.dart';
import '../../domain/entities/osint_result.dart';

final osintSearchProvider = StateNotifierProvider<OSINTSearchNotifier, OSINTSearchState>((ref) {
  return OSINTSearchNotifier(ref);
});

class OSINTSearchState {
  final bool isSearching;
  final OSINTResult? result;
  final String? error;
  final String? query;
  final String? searchType;

  OSINTSearchState({
    this.isSearching = false,
    this.result,
    this.error,
    this.query,
    this.searchType,
  });

  OSINTSearchState copyWith({
    bool? isSearching,
    OSINTResult? result,
    String? error,
    String? query,
    String? searchType,
  }) {
    return OSINTSearchState(
      isSearching: isSearching ?? this.isSearching,
      result: result ?? this.result,
      error: error,
      query: query ?? this.query,
      searchType: searchType ?? this.searchType,
    );
  }
}

class OSINTSearchNotifier extends StateNotifier<OSINTSearchState> {
  final Ref _ref;

  OSINTSearchNotifier(this._ref) : super(OSINTSearchState());

  Future<void> searchDomain(String domain) async {
    state = state.copyWith(
      isSearching: true,
      error: null,
      query: domain,
      searchType: 'domain',
    );

    try {
      final osintRepo = _ref.read(osintRepositoryProvider);
      final result = await osintRepo.searchDomain(domain);
      
      state = state.copyWith(
        isSearching: false,
        result: result,
      );
    } catch (e) {
      state = state.copyWith(
        isSearching: false,
        error: e.toString(),
      );
    }
  }

  Future<void> searchIP(String ip) async {
    state = state.copyWith(
      isSearching: true,
      error: null,
      query: ip,
      searchType: 'ip',
    );

    try {
      final osintRepo = _ref.read(osintRepositoryProvider);
      final result = await osintRepo.searchIP(ip);
      
      state = state.copyWith(
        isSearching: false,
        result: result,
      );
    } catch (e) {
      state = state.copyWith(
        isSearching: false,
        error: e.toString(),
      );
    }
  }

  Future<void> searchEmail(String email) async {
    state = state.copyWith(
      isSearching: true,
      error: null,
      query: email,
      searchType: 'email',
    );

    try {
      final osintRepo = _ref.read(osintRepositoryProvider);
      final result = await osintRepo.searchEmail(email);
      
      state = state.copyWith(
        isSearching: false,
        result: result,
      );
    } catch (e) {
      state = state.copyWith(
        isSearching: false,
        error: e.toString(),
      );
    }
  }

  void clearResults() {
    state = OSINTSearchState();
  }
}

final osintHistoryProvider = StateProvider<List<OSINTResult>>((ref) {
  return [];
});

