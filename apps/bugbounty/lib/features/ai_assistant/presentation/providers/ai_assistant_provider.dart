import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/services/ai_service.dart';
import '../models/ai_message.dart';

part 'ai_assistant_provider.freezed.dart';

@freezed
class AiAssistantState with _$AiAssistantState {
  const factory AiAssistantState({
    @Default([]) List<AiMessage> messages,
    @Default(false) bool isLoading,
    @Default(false) bool hasError,
    String? errorMessage,
  }) = _AiAssistantState;
}

class AiAssistantNotifier extends StateNotifier<AiAssistantState> {
  final AiService _aiService;

  AiAssistantNotifier(this._aiService) : super(const AiAssistantState());

  Future<void> sendMessage(String message) async {
    // Add user message
    final userMessage = AiMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: message,
      role: AiMessageRole.user,
      timestamp: DateTime.now(),
    );

    state = state.copyWith(
      messages: [...state.messages, userMessage],
      isLoading: true,
      hasError: false,
    );

    try {
      // Get AI response
      final response = await _aiService.generateText(
        prompt: _buildPrompt(message),
        maxTokens: 1000,
      );

      // Add AI message
      final aiMessage = AiMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: response,
        role: AiMessageRole.assistant,
        timestamp: DateTime.now(),
      );

      state = state.copyWith(
        messages: [...state.messages, aiMessage],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      );

      // Add error message
      final errorMessage = AiMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: 'Sorry, I encountered an error: ${e.toString()}',
        role: AiMessageRole.assistant,
        timestamp: DateTime.now(),
        isError: true,
      );

      state = state.copyWith(
        messages: [...state.messages, errorMessage],
      );
    }
  }

  String _buildPrompt(String userMessage) {
    return '''
You are an expert bug bounty hunter and security researcher assistant.
Help the user with:
- Writing vulnerability reports
- Finding security issues
- Understanding bug bounty programs
- Improving security testing techniques
- Explaining security concepts

User question: $userMessage

Provide a helpful, accurate, and professional response.
''';
  }

  Future<void> analyzeReport(String reportContent) async {
    final prompt = '''
Analyze this bug bounty report and provide:
1. Severity assessment
2. Suggested improvements
3. Missing information
4. Best practices recommendations

Report:
$reportContent
''';

    await sendMessage(prompt);
  }

  Future<void> suggestVulnerabilities(String targetUrl) async {
    final prompt = '''
Suggest potential vulnerabilities to test for this target:
$targetUrl

Provide:
1. Common vulnerabilities for this type of application
2. Testing techniques
3. Tools to use
4. OWASP Top 10 considerations
''';

    await sendMessage(prompt);
  }

  Future<void> improveReport(String reportContent) async {
    final prompt = '''
Improve this bug bounty report:
$reportContent

Provide:
1. Enhanced description
2. Better proof of concept
3. Impact assessment
4. Remediation suggestions
''';

    await sendMessage(prompt);
  }

  void clearHistory() {
    state = const AiAssistantState();
  }
}

final aiAssistantProvider =
    StateNotifierProvider<AiAssistantNotifier, AiAssistantState>((ref) {
  final aiService = ref.watch(aiServiceProvider);
  return AiAssistantNotifier(aiService);
});

