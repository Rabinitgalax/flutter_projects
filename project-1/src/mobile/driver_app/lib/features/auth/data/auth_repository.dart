import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:driver_app/core/network/dio_provider.dart';
import 'package:driver_app/features/auth/data/auth_models.dart';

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

  Future<void> onboardDriver(OnboardDriverRequest request, String token) async {
    try {
      // Create Dio instance with Token since onboard requires auth
      // In a real app, use an interceptor. Here passing manually or assuming headers added.
      // Ideally reusing _dio but adding header for this request.
      
      await _dio.post('/drivers/onboard', 
        data: request.toJson(),
        options: Options(headers: {'Authorization': 'Bearer $token'})
      );
    } catch (e) {
      throw Exception('Onboarding Failed: $e');
    }
  }
}
