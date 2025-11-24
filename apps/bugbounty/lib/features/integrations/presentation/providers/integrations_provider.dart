import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/services/integration_service.dart';
import '../models/integration.dart';

part 'integrations_provider.freezed.dart';

@freezed
class IntegrationsState with _$IntegrationsState {
  const factory IntegrationsState({
    @Default([]) List<Integration> integrations,
    @Default(false) bool isLoading,
    @Default(false) bool hasError,
    String? errorMessage,
  }) = _IntegrationsState;
}

class IntegrationsNotifier extends StateNotifier<IntegrationsState> {
  final IntegrationService _integrationService;

  IntegrationsNotifier(this._integrationService) : super(const IntegrationsState());

  Future<void> loadIntegrations() async {
    state = state.copyWith(isLoading: true, hasError: false);
    try {
      final servicesResult = await _integrationService.getIntegratedServices();
      if (servicesResult.isSuccess) {
        final services = servicesResult.dataOrNull ?? [];
        final integrations = services.map((service) {
          return Integration(
            id: service,
            name: _getServiceName(service),
            type: _getServiceType(service),
            isConnected: true,
            connectedAt: DateTime.now(),
          );
        }).toList();

        state = state.copyWith(
          integrations: integrations,
          isLoading: false,
        );
      } else {
        final errorMsg = servicesResult.fold(
          onSuccess: (_) => 'Unknown error',
          onFailure: (message, _, __) => message,
        );
        state = state.copyWith(
          isLoading: false,
          hasError: true,
          errorMessage: errorMsg,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> connectIntegration({
    required String type,
    required Map<String, String> credentials,
  }) async {
    try {
      Result<Map<String, dynamic>> result;

      switch (type) {
        case 'hackerone':
          result = await _integrationService.integrateHackerOne(
            apiKey: credentials['api_key']!,
            apiSecret: credentials['api_secret']!,
          );
          break;
        case 'bugcrowd':
          result = await _integrationService.integrateBugcrowd(
            apiKey: credentials['api_key']!,
          );
          break;
        case 'intigriti':
          result = await _integrationService.integrateIntigriti(
            apiKey: credentials['api_key']!,
          );
          break;
        case 'shodan':
          result = await _integrationService.integrateShodan(
            apiKey: credentials['api_key']!,
          );
          break;
        case 'virustotal':
          result = await _integrationService.integrateVirusTotal(
            apiKey: credentials['api_key']!,
          );
          break;
        default:
          throw Exception('Unknown integration type: $type');
      }

      if (result.isSuccess) {
        await loadIntegrations();
      } else {
        final errorMsg = result.fold(
          onSuccess: (_) => 'Unknown error',
          onFailure: (message, _, __) => message,
        );
        state = state.copyWith(
          hasError: true,
          errorMessage: errorMsg,
        );
      }
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> disconnectIntegration(String integrationId) async {
    try {
      final result = await _integrationService.disconnectService(integrationId);
      if (result.isSuccess) {
        await loadIntegrations();
      }
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  String _getServiceName(String service) {
    switch (service) {
      case 'hackerone':
        return 'HackerOne';
      case 'bugcrowd':
        return 'Bugcrowd';
      case 'intigriti':
        return 'Intigriti';
      case 'shodan':
        return 'Shodan';
      case 'virustotal':
        return 'VirusTotal';
      default:
        return service;
    }
  }

  IntegrationType _getServiceType(String service) {
    switch (service) {
      case 'hackerone':
      case 'bugcrowd':
      case 'intigriti':
        return IntegrationType.bugBountyPlatform;
      case 'shodan':
      case 'virustotal':
        return IntegrationType.osintTool;
      default:
        return IntegrationType.other;
    }
  }
}

final integrationsProvider =
    StateNotifierProvider<IntegrationsNotifier, IntegrationsState>((ref) {
  final integrationService = ref.watch(integrationServiceProvider);
  return IntegrationsNotifier(integrationService);
});

