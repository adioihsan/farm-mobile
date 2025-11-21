import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/http_client_provider.dart';
import '../data/auth_repository.dart';
import '../domain/auth_models.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final client = ref.watch(httpClientProvider);
  return AuthRepository(client: client);
});

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthNotifier(repository);
});

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository repository;

  AuthNotifier(this.repository) : super(const AuthState());

  Future<void> login(String email, String password) async {
    final result = await repository.login(email, password);
    state = state.copyWith(
      accessToken: result.accessToken,
      refreshToken: result.refreshToken,
    );
  }

  Future<String> register(String email, String password) async {
    final emailResult = await repository.register(email, password);
    return emailResult;
  }

  void logout() {
    state = const AuthState();
  }
}
