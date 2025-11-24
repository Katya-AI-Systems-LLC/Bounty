import 'dart:async';
import 'package:dio/dio.dart';
import '../error/failures.dart';
import '../utils/result.dart';
import '../cache/cache_manager.dart';
import '../network/network_info.dart';

/// Продвинутый сервис для работы с AI
class AIService {
  final Dio _dio;
  final CacheManager _cacheManager;
  final NetworkInfo _networkInfo;

  AIService({
    required Dio dio,
    required CacheManager cacheManager,
    required NetworkInfo networkInfo,
  })  : _dio = dio,
        _cacheManager = cacheManager,
        _networkInfo = networkInfo;

  /// Генерация текста с помощью AI
  Future<Result<String>> generateText({
    required String prompt,
    int maxTokens = 1000,
    double temperature = 0.7,
    String? model,
    Map<String, dynamic>? additionalParams,
    bool useCache = true,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    final cacheKey = 'ai_text_${prompt.hashCode}_$maxTokens';
    if (useCache) {
      final cached = await _cacheManager.get<String>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.post(
        '/ai/generate',
        data: {
          'prompt': prompt,
          'max_tokens': maxTokens,
          'temperature': temperature,
          'model': model ?? 'gpt-4',
          ...?additionalParams,
        },
      );

      final text = response.data['text'] as String;
      
      if (useCache) {
        await _cacheManager.set(cacheKey, text, duration: const Duration(hours: 24));
      }

      return success(text);
    } catch (e) {
      return failure('Failed to generate text: ${e.toString()}');
    }
  }

  /// Анализ текста с помощью AI
  Future<Result<Map<String, dynamic>>> analyzeText({
    required String text,
    List<String>? analysisTypes,
    bool useCache = true,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    final cacheKey = 'ai_analyze_${text.hashCode}';
    if (useCache) {
      final cached = await _cacheManager.get<Map<String, dynamic>>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.post(
        '/ai/analyze',
        data: {
          'text': text,
          'analysis_types': analysisTypes ?? ['sentiment', 'keywords', 'summary'],
        },
      );

      final analysis = Map<String, dynamic>.from(response.data);
      
      if (useCache) {
        await _cacheManager.set(cacheKey, analysis, duration: const Duration(hours: 12));
      }

      return success(analysis);
    } catch (e) {
      return failure('Failed to analyze text: ${e.toString()}');
    }
  }

  /// Генерация изображения с помощью AI
  Future<Result<String>> generateImage({
    required String prompt,
    String? style,
    int width = 512,
    int height = 512,
    bool useCache = true,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    final cacheKey = 'ai_image_${prompt.hashCode}_${width}x$height';
    if (useCache) {
      final cached = await _cacheManager.get<String>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.post(
        '/ai/generate-image',
        data: {
          'prompt': prompt,
          'style': style,
          'width': width,
          'height': height,
        },
      );

      final imageUrl = response.data['image_url'] as String;
      
      if (useCache) {
        await _cacheManager.set(cacheKey, imageUrl, duration: const Duration(days: 7));
      }

      return success(imageUrl);
    } catch (e) {
      return failure('Failed to generate image: ${e.toString()}');
    }
  }

  /// Перевод текста с помощью AI
  Future<Result<String>> translateText({
    required String text,
    required String targetLanguage,
    String? sourceLanguage,
    bool useCache = true,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    final cacheKey = 'ai_translate_${text.hashCode}_$targetLanguage';
    if (useCache) {
      final cached = await _cacheManager.get<String>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.post(
        '/ai/translate',
        data: {
          'text': text,
          'target_language': targetLanguage,
          'source_language': sourceLanguage,
        },
      );

      final translated = response.data['translated_text'] as String;
      
      if (useCache) {
        await _cacheManager.set(cacheKey, translated, duration: const Duration(days: 30));
      }

      return success(translated);
    } catch (e) {
      return failure('Failed to translate text: ${e.toString()}');
    }
  }

  /// Извлечение сущностей из текста
  Future<Result<List<Map<String, dynamic>>>> extractEntities({
    required String text,
    List<String>? entityTypes,
    bool useCache = true,
  }) async {
    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    final cacheKey = 'ai_entities_${text.hashCode}';
    if (useCache) {
      final cached = await _cacheManager.get<List<Map<String, dynamic>>>(cacheKey);
      if (cached != null) {
        return success(cached);
      }
    }

    try {
      final response = await _dio.post(
        '/ai/extract-entities',
        data: {
          'text': text,
          'entity_types': entityTypes ?? ['person', 'organization', 'location'],
        },
      );

      final entities = (response.data['entities'] as List)
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
      
      if (useCache) {
        await _cacheManager.set(cacheKey, entities, duration: const Duration(hours: 12));
      }

      return success(entities);
    } catch (e) {
      return failure('Failed to extract entities: ${e.toString()}');
    }
  }

  /// Потоковая генерация текста
  Stream<Result<String>> streamGenerateText({
    required String prompt,
    int maxTokens = 1000,
    double temperature = 0.7,
  }) async* {
    if (!await _networkInfo.isConnected) {
      yield failure('No internet connection');
      return;
    }

    try {
      final response = await _dio.post(
        '/ai/stream-generate',
        data: {
          'prompt': prompt,
          'max_tokens': maxTokens,
          'temperature': temperature,
        },
        options: Options(
          responseType: ResponseType.stream,
        ),
      );

      final stream = response.data as ResponseBody;
      String buffer = '';

      await for (final chunk in stream.stream) {
        buffer += String.fromCharCodes(chunk);
        final lines = buffer.split('\n');
        buffer = lines.removeLast();

        for (final line in lines) {
          if (line.startsWith('data: ')) {
            final data = line.substring(6);
            if (data == '[DONE]') {
              return;
            }
            try {
              final json = data as Map<String, dynamic>;
              final text = json['text'] as String?;
              if (text != null) {
                yield success(text);
              }
            } catch (e) {
              // Игнорировать ошибки парсинга
            }
          }
        }
      }
    } catch (e) {
      yield failure('Failed to stream generate text: ${e.toString()}');
    }
  }
}

