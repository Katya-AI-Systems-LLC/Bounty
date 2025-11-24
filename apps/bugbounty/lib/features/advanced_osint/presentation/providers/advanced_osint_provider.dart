import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/services/osint_service.dart';
import '../models/osint_result.dart';

part 'advanced_osint_provider.freezed.dart';

@freezed
class AdvancedOSINTState with _$AdvancedOSINTState {
  const factory AdvancedOSINTState({
    @Default([]) List<OSINTResult> results,
    @Default(false) bool isLoading,
    @Default(false) bool hasError,
    String? errorMessage,
    String? currentQuery,
  }) = _AdvancedOSINTState;
}

class AdvancedOSINTNotifier extends StateNotifier<AdvancedOSINTState> {
  final OSINTService _osintService;

  AdvancedOSINTNotifier(this._osintService) : super(const AdvancedOSINTState());

  Future<void> search(String query) async {
    state = state.copyWith(
      isLoading: true,
      hasError: false,
      currentQuery: query,
      results: [],
    );

    try {
      final results = await _osintService.comprehensiveSearch(query);
      state = state.copyWith(
        results: results,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> enumerateSubdomains(String domain) async {
    state = state.copyWith(isLoading: true);
    try {
      final subdomains = await _osintService.enumerateSubdomains(domain);
      // Convert to OSINTResult format
      final results = subdomains
          .map((subdomain) => OSINTResult(
                id: subdomain,
                type: OSINTResultType.subdomain,
                title: subdomain,
                description: 'Subdomain found',
                data: {'domain': subdomain},
                timestamp: DateTime.now(),
              ))
          .toList();
      state = state.copyWith(
        results: [...state.results, ...results],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> scanPorts(String target) async {
    state = state.copyWith(isLoading: true);
    try {
      final ports = await _osintService.scanPorts(target);
      final results = ports
          .map((port) => OSINTResult(
                id: port.toString(),
                type: OSINTResultType.port,
                title: 'Port $port',
                description: 'Open port found',
                data: {'port': port, 'target': target},
                timestamp: DateTime.now(),
              ))
          .toList();
      state = state.copyWith(
        results: [...state.results, ...results],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> checkDataBreaches(String email) async {
    state = state.copyWith(isLoading: true);
    try {
      final breaches = await _osintService.checkDataBreaches(email);
      final results = breaches
          .map((breach) => OSINTResult(
                id: breach,
                type: OSINTResultType.dataBreach,
                title: breach,
                description: 'Data breach found',
                data: {'breach': breach, 'email': email},
                timestamp: DateTime.now(),
              ))
          .toList();
      state = state.copyWith(
        results: [...state.results, ...results],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  void clearResults() {
    state = const AdvancedOSINTState();
  }
}

final advancedOsintProvider =
    StateNotifierProvider<AdvancedOSINTNotifier, AdvancedOSINTState>((ref) {
  final osintService = ref.watch(osintServiceProvider);
  return AdvancedOSINTNotifier(osintService);
});

