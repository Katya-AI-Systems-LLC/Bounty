import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../../features/programs/data/datasources/hackerone_api.dart';
import '../../features/programs/data/datasources/bugcrowd_api.dart';
import '../../features/programs/data/repositories/program_repository_impl.dart';
import '../../features/programs/domain/repositories/program_repository.dart';
import '../../features/reports/data/repositories/report_repository_impl.dart';
import '../../features/reports/domain/repositories/report_repository.dart';
import '../../features/osint/data/datasources/osint_api.dart';
import '../../features/osint/data/repositories/osint_repository_impl.dart';
import '../../features/osint/domain/repositories/osint_repository.dart';
import '../cache/cache_manager.dart';
import '../network/network_info.dart';
import '../security/encryption_service.dart';
import '../interceptors/logging_interceptor.dart';
import '../interceptors/auth_interceptor.dart';
import '../interceptors/retry_interceptor.dart';
import '../config/app_config.dart';
import '../services/ai_service.dart';
import '../services/realtime_service.dart';
import '../services/integration_service.dart';
import '../services/backup_service.dart';
import '../services/sync_service_advanced.dart';
import '../security/biometric_auth_service.dart';
import '../security/data_encryption_service.dart';
import '../api/intigriti_api_client.dart';
import '../api/shodan_api_client.dart';
import '../api/virustotal_api_client.dart';
import '../services/notification_service_advanced.dart';
import '../services/cache_service_advanced.dart';
import '../services/blockchain_service.dart';
import '../services/multimodal_ai_service.dart';
import '../services/kanban_service.dart';
import '../services/sprint_service.dart';

// Secure Storage
final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

// Connectivity
final connectivityProvider = Provider<Connectivity>((ref) {
  return Connectivity();
});

// Network Info
final networkInfoProvider = Provider<NetworkInfo>((ref) {
  final connectivity = ref.watch(connectivityProvider);
  return NetworkInfoImpl(connectivity);
});

// Encryption Service
final encryptionServiceProvider = Provider<EncryptionService>((ref) {
  final storage = ref.watch(secureStorageProvider);
  return EncryptionService(storage);
});

// Dio
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio();
  final secureStorage = ref.watch(secureStorageProvider);

  dio.options.baseUrl = AppConfig.hackerOneApiBase;
  dio.options.connectTimeout = const Duration(seconds: 30);
  dio.options.receiveTimeout = const Duration(seconds: 30);

  // Добавить интерцепторы
  dio.interceptors.addAll([
    LoggingInterceptor(),
    AuthInterceptor(secureStorage),
    RetryInterceptor(),
  ]);

  return dio;
});

// Cache Managers
final programsCacheProvider = Provider<CacheManager>((ref) {
  return CacheManager(Hive.box<Map>('programs'));
});

final reportsCacheProvider = Provider<CacheManager>((ref) {
  return CacheManager(Hive.box<Map>('reports'));
});

final osintCacheProvider = Provider<CacheManager>((ref) {
  return CacheManager(Hive.box<Map>('osint_cache'));
});

// Setup dependencies
Future<void> setupDependencies() async {
  // Initialize Hive boxes
  await Hive.openBox<Map>('programs');
  await Hive.openBox<Map>('reports');
  await Hive.openBox<Map>('osint_cache');
  await Hive.openBox<Map>('settings');
  await Hive.openBox<Map>('automation_rules');
  await Hive.openBox<Map>('team_members');
  await Hive.openBox<Map>('shared_reports');
  await Hive.openBox<Map>('collaboration_messages');
  await Hive.openBox<Map>('sync_queue_cache');
}

// Repositories
final programRepositoryProvider = Provider<ProgramRepository>((ref) {
  final dio = ref.watch(dioProvider);
  final hackerOneApi = HackerOneApi(dio);
  final bugcrowdApi = BugcrowdApi(dio);
  return ProgramRepositoryImpl(hackerOneApi, bugcrowdApi);
});

final reportRepositoryProvider = Provider<ReportRepository>((ref) {
  return ReportRepositoryImpl();
});

final osintRepositoryProvider = Provider<OSINTRepository>((ref) {
  final dio = ref.watch(dioProvider);
  final osintApi = OSINTApi(dio);
  return OSINTRepositoryImpl(osintApi);
});

// AI Service
final aiServiceProvider = Provider<AIService>((ref) {
  final dio = ref.watch(dioProvider);
  final cacheManager = ref.watch(programsCacheProvider);
  final networkInfo = ref.watch(networkInfoProvider);
  return AIService(
    dio: dio,
    cacheManager: cacheManager,
    networkInfo: networkInfo,
  );
});

// OSINT Service
final osintServiceProvider = Provider<OSINTService>((ref) {
  final dio = ref.watch(dioProvider);
  final cacheManager = ref.watch(osintCacheProvider);
  final networkInfo = ref.watch(networkInfoProvider);
  return OSINTService(
    dio: dio,
    cacheManager: cacheManager,
    networkInfo: networkInfo,
  );
});

// Integration Service
final integrationServiceProvider = Provider<IntegrationService>((ref) {
  final dio = ref.watch(dioProvider);
  final networkInfo = ref.watch(networkInfoProvider);
  return IntegrationService(
    dio: dio,
    networkInfo: networkInfo,
  );
});

// Backup Service
final backupServiceProvider = Provider<BackupService>((ref) {
  final encryptionService = ref.watch(dataEncryptionServiceProvider);
  return BackupService(encryptionService: encryptionService);
});

// Sync Service Advanced
final syncServiceAdvancedProvider = Provider<SyncServiceAdvanced>((ref) {
  final networkInfo = ref.watch(networkInfoProvider);
  final syncQueueCache = ref.watch(syncQueueCacheProvider);
  final connectivity = ref.watch(connectivityProvider);
  return SyncServiceAdvanced(
    networkInfo: networkInfo,
    syncQueueCache: syncQueueCache,
    connectivity: connectivity,
  );
});

// Biometric Auth Service
final biometricAuthServiceProvider = Provider<BiometricAuthService>((ref) {
  return BiometricAuthService();
});

// Data Encryption Service
final dataEncryptionServiceProvider = Provider<DataEncryptionService>((ref) {
  return DataEncryptionService();
});

// Cache for Sync Queue
final syncQueueCacheProvider = Provider<CacheManager>((ref) {
  return CacheManager(Hive.box<Map>('sync_queue_cache'));
});

// Intigriti API Service
final intigritiServiceProvider = Provider<IntigritiService>((ref) {
  final dio = ref.watch(dioProvider);
  return IntigritiService(dio: dio);
});

// Shodan API Service
final shodanServiceProvider = Provider<ShodanService>((ref) {
  final dio = ref.watch(dioProvider);
  return ShodanService(dio: dio);
});

// VirusTotal API Service
final virustotalServiceProvider = Provider<VirusTotalService>((ref) {
  final dio = ref.watch(dioProvider);
  return VirusTotalService(dio: dio);
});

// Notification Service Advanced
final notificationServiceAdvancedProvider = Provider<NotificationServiceAdvanced>((ref) {
  return NotificationServiceAdvanced();
});

// Cache Service Advanced
final cacheServiceAdvancedProvider = Provider<CacheServiceAdvanced>((ref) {
  return CacheServiceAdvanced();
});

// Blockchain Service
final blockchainServiceProvider = Provider<BlockchainService>((ref) {
  return BlockchainService();
});

// Multimodal AI Service
final multimodalAIServiceProvider = Provider<MultimodalAIService>((ref) {
  return MultimodalAIService();
});

// Kanban Service
final kanbanServiceProvider = Provider<KanbanService>((ref) {
  return KanbanService();
});

// Sprint Service
final sprintServiceProvider = Provider<SprintService>((ref) {
  return SprintService();
});
