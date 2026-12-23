
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'auth_service.dart';

class ApiService {
  final AuthService _authService = AuthService();

  // Menentukan URL API berdasarkan platform
  String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:3000';
    } else {
      // Alamat localhost PC untuk Android Emulator
      return 'http://10.0.2.2:3000';
    }
  }

  // Fungsi Login
  Future<void> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'username': username,
        'password': password,
      }),
    );

    if (response.statusCode == 200 ||
        response.statusCode == 201) {
      final decoded = json.decode(response.body);

      final String token = decoded['access_token'];

      // Menyimpan token ke Secure Storage
      await _authService.saveToken(token);
    } else {
      throw Exception('Username atau Password salah');
    }
  }

  // Fungsi mengambil data Dashboard Mobile
  Future<List<Map<String, dynamic>>> fetchMobileDashboard() async {

    // 1. Mengambil token dari Secure Storage
    final String? token = await _authService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Token tidak ditemukan. Silakan login kembali.');
    }

    // 2. Mengirim request dengan Bearer Token
    final response = await http.get(
      Uri.parse('$baseUrl/sensor/mobile/dashboard'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    // 3. Memeriksa respons API
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);

      if (decoded is List) {
        return decoded.cast<Map<String, dynamic>>();
      }

      if (decoded is Map<String, dynamic>) {
        return [decoded];
      }

      throw Exception('Format data BFF tidak sesuai');

    } else if (response.statusCode == 401) {

      // Menghapus token jika sesi sudah tidak berlaku
      await _authService.logout();

      throw Exception('Sesi berakhir. Silakan login kembali.');

    } else {
      throw Exception(
        'Gagal memuat data dari BFF NestJS: ${response.statusCode}',
      );
    }
  }
}