import 'dart:convert';

import 'package:http/http.dart' as http;

import 'env.dart';
import 'supabase_client.dart';

class ApiException implements Exception {
  ApiException(this.message, {this.status});
  final String message;
  final int? status;

  @override
  String toString() => message;
}

class ApiClient {
  Future<Map<String, dynamic>> post(
    String path,
    Map<String, dynamic> body,
  ) async {
    final token = supabase.auth.currentSession?.accessToken;
    if (token == null) {
      throw ApiException('No hay una sesión activa', status: 401);
    }

    final http.Response res;
    try {
      res = await http.post(
        Uri.parse('${Env.apiBaseUrl}$path'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(body),
      );
    } catch (_) {
      throw ApiException('No se pudo conectar con el servidor');
    }

    final decoded = res.body.isEmpty ? null : jsonDecode(utf8.decode(res.bodyBytes));

    if (res.statusCode >= 200 && res.statusCode < 300) {
      return (decoded as Map<String, dynamic>?) ?? {};
    }

    final message = decoded is Map && decoded['message'] is String
        ? decoded['message'] as String
        : 'Error del servidor (${res.statusCode})';
    throw ApiException(message, status: res.statusCode);
  }
}