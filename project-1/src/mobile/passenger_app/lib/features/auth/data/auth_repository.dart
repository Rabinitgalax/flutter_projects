import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:passenger_app/core/network/dio_provider.dart';
import 'package:passenger_app/features/auth/data/auth_models.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.read(dioProvider));
});

class AuthRepository {
  final Dio _dio;

  AuthRepository(this._dio);

  Future<AuthResponse> login(String email, String password) async {
    try {
      final response = await _dio.post('/auth/login', data: {
        'email': email,
        'password': password,
      });
      return AuthResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Login Failed: $e');
    }
  }

  Future<AuthResponse> register(String name, String email, String password, String phone) async {
      try {
      final response = await _dio.post('/auth/register', data: {
        'name': name,
        'email': email,
        'password': password, 
        'phoneNumber': phone
      });
      return AuthResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Register Failed: $e');
    }
  }
}
