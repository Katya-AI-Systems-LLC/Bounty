/// Dependency Injection для Quantum AI компонентов
library quantum_ai_di;

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../services/quantum_service.dart';
import '../services/ai_driven_service.dart';
import '../services/web3_6_service.dart';
import '../services/gen_ai_service.dart';
import '../services/ai_quantum_revolution_service.dart';
import '../services/quantum_ml_service.dart';
import '../services/multi_agent_service.dart';
import '../services/blockchain_service.dart';

part 'quantum_ai_di.g.dart';

/// Quantum Service Provider
@riverpod
QuantumService quantumService(QuantumServiceRef ref) {
  return QuantumService(ref);
}

/// AI-Driven Service Provider
@riverpod
AIDrivenService aiDrivenService(AIDrivenServiceRef ref) {
  return AIDrivenService(ref);
}

/// Web 3-6 Service Provider
@riverpod
Web36Service web36Service(Web36ServiceRef ref) {
  return Web36Service(ref);
}

/// Gen AI Service Provider
@riverpod
GenAIService genAIService(GenAIServiceRef ref) {
  return GenAIService(ref);
}

/// AI Quantum Revolution Service Provider
@riverpod
AIQuantumRevolutionService aiQuantumRevolutionService(
  AIQuantumRevolutionServiceRef ref,
) {
  return AIQuantumRevolutionService(ref);
}

/// Quantum ML Service Provider
@riverpod
QuantumMLService quantumMLService(QuantumMLServiceRef ref) {
  return QuantumMLService(ref);
}

/// Multi-Agent Service Provider
@riverpod
MultiAgentService multiAgentService(MultiAgentServiceRef ref) {
  return MultiAgentService(ref);
}

/// Blockchain Service Provider
@riverpod
BlockchainService blockchainService(BlockchainServiceRef ref) {
  return BlockchainService(ref);
}

