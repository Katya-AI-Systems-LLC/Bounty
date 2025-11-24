import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthState {
  final bool isAuthenticated;
  final String? userId;
  final String? username;
  final String? email;

  AuthState({
    this.isAuthenticated = false,
    this.userId,
    this.username,
    this.email,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    String? userId,
    String? username,
    String? email,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      email: email ?? this.email,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  AuthNotifier() : super(AuthState()) {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    final token = await _storage.read(key: 'auth_token');
    final userId = await _storage.read(key: 'user_id');
    final username = await _storage.read(key: 'username');
    final email = await _storage.read(key: 'email');

    if (token != null) {
      state = AuthState(
        isAuthenticated: true,
        userId: userId,
        username: username,
        email: email,
      );
    }
  }

  Future<void> login(String username, String password) async {
    // TODO: Implement actual login logic
    await _storage.write(key: 'auth_token', value: 'dummy_token');
    await _storage.write(key: 'user_id', value: 'user_123');
    await _storage.write(key: 'username', value: username);
    await _storage.write(key: 'email', value: '$username@example.com');

    state = AuthState(
      isAuthenticated: true,
      userId: 'user_123',
      username: username,
      email: '$username@example.com',
    );
  }

  Future<void> logout() async {
    await _storage.deleteAll();
    state = AuthState();
  }
}

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

