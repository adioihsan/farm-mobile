import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/http_client_provider.dart';
import '../../auth/providers/auth_providers.dart';
import '../data/farm_repository.dart';
import '../domain/farm.dart';

final farmRepositoryProvider = Provider<FarmRepository>((ref) {
  final client = ref.watch(httpClientProvider);
  return FarmRepository(client: client);
});

final farmListProvider = FutureProvider<List<Farm>>((ref) async {
  final authState = ref.watch(authStateProvider);
  if (!authState.isAuthenticated) {
    throw Exception('User is not authenticated');
  }
  final repository = ref.watch(farmRepositoryProvider);
  return repository.getFarms(authState.accessToken!);
});
