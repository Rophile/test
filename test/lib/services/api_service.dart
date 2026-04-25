// lib/services/api_service.dart
// Bertanggung jawab atas semua komunikasi jaringan
// Mengubah respons HTTP mentah menjadi List<Todo>

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';
  static const int _todoLimit = 200;

  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  /// Mengambil 200 data todo dari REST API secara asinkron
  Future<List<Todo>> getTodos() async {
    final uri = Uri.parse('$_baseUrl/todos?_limit=$_todoLimit');

    try {
      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body) as List;
        return jsonList
            .map((json) => Todo.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw ApiException(
          'Gagal memuat data. Status: ${response.statusCode}',
          response.statusCode,
        );
      }
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(
        'Terjadi kesalahan koneksi. Periksa internet Anda.',
        0,
      );
    }
  }

  void dispose() {
    _client.close();
  }
}

class ApiException implements Exception {
  final String message;
  final int statusCode;

  const ApiException(this.message, this.statusCode);

  @override
  String toString() => 'ApiException: $message (status: $statusCode)';
}
