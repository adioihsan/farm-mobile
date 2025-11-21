import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/api_config.dart';
import '../domain/auth_models.dart';

class AuthRepository {
  final http.Client client;

  AuthRepository({required this.client});

  Future<LoginResult> login(String email, String password) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/v1/auth/login').replace(queryParameters: {'withRefreshToken': 'true'});
    final response = await client.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    if (response.statusCode >= 200 && response.statusCode < 300 && body['status'] == 'success') {
      final data = body['data'] as Map<String, dynamic>;
      final accessToken = data['accessToken'] as String?;
      final refreshToken = data['refreshToken'] as String?;
      if (accessToken == null) {
        throw Exception('Access token is missing');
      }
      return LoginResult(accessToken: accessToken, refreshToken: refreshToken);
    } else {
      final message = body['message']?.toString() ?? 'Login failed';
      throw Exception(message);
    }
  }

  Future<String> register(String email, String password) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/v1/auth/register');
    final response = await client.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    if (response.statusCode >= 200 && response.statusCode < 300 && body['status'] == 'success') {
      final data = body['data'] as Map<String, dynamic>?;
      final registeredEmail = data != null ? data['email']?.toString() : null;
      return registeredEmail ?? email;
    } else {
      final message = body['message']?.toString() ?? 'Register failed';
      throw Exception(message);
    }
  }
}
