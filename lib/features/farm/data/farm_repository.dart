import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/api_config.dart';
import '../domain/farm.dart';

class FarmRepository {
  final http.Client client;

  FarmRepository({required this.client});

  Future<List<Farm>> getFarms(String accessToken) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/v1/farm');
    final response = await client.get(
      uri,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
    );
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    if (response.statusCode >= 200 && response.statusCode < 300 && body['status'] == 'success') {
      final data = body['data'];
      if (data is List) {
        return data.map((e) => Farm.fromJson(e as Map<String, dynamic>)).toList();
      } else {
        throw Exception('Unexpected data format');
      }
    } else {
      final message = body['message']?.toString() ?? 'Failed to load farms';
      throw Exception(message);
    }
  }
}
