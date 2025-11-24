/// Gen AI Service для генеративного AI движка
library gen_ai_service;

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'gen_ai_service.g.dart';

/// Gen AI Service
@riverpod
class GenAIService extends _$GenAIService {
  @override
  Future<GenAIServiceState> build() async {
    return GenAIServiceState();
  }

  /// Инициализировать Gen AI сервис
  Future<void> initialize() async {
    state = const AsyncValue.loading();
    try {
      // Инициализация Gen AI сервиса
      state = AsyncValue.data(GenAIServiceState(initialized: true));
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  /// Генерировать код
  Future<GeneratedCode> generateCode(String prompt) async {
    // Генерация кода
    return GeneratedCode();
  }

  /// Генерировать контент
  Future<GeneratedContent> generateContent(String prompt) async {
    // Генерация контента
    return GeneratedContent();
  }

  /// Генерировать мультимодальный контент
  Future<MultimodalGeneratedContent> generateMultimodal(
    String prompt, {
    List<MediaType>? outputTypes,
  }) async {
    // Генерация мультимодального контента
    return MultimodalGeneratedContent();
  }
}

/// Состояние Gen AI Service
class GenAIServiceState {
  final bool initialized;
  final List<GenAIModel> availableModels;

  const GenAIServiceState({
    this.initialized = false,
    this.availableModels = const [],
  });
}

/// Gen AI модель
class GenAIModel {
  final String id;
  final ModelType type;

  GenAIModel({
    required this.id,
    required this.type,
  });
}

enum ModelType { gpt, claude, gemini, custom }

/// Сгенерированный код
class GeneratedCode {
  final String code;
  final String language;

  GeneratedCode({
    this.code = '',
    this.language = 'dart',
  });
}

/// Сгенерированный контент
class GeneratedContent {
  final String content;
  final ContentType type;

  GeneratedContent({
    this.content = '',
    this.type = ContentType.text,
  });
}

enum ContentType { text, report, documentation, code }

/// Мультимодальный сгенерированный контент
class MultimodalGeneratedContent {
  final Map<MediaType, dynamic> content;
  final DateTime generatedAt;

  MultimodalGeneratedContent({
    this.content = const {},
    DateTime? generatedAt,
  }) : generatedAt = generatedAt ?? DateTime.now();
}

/// Тип медиа
enum MediaType {
  text,
  image,
  audio,
  video,
  code,
  data,
}

