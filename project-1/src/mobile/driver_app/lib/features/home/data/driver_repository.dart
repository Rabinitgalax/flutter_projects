import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:driver_app/core/network/dio_provider.dart';

final driverRepositoryProvider = Provider<DriverRepository>((ref) {
  return DriverRepository(ref.read(dioProvider));
});

class DriverRepository {
  final Dio _dio;

  DriverRepository(this._dio);

  Future<void> updateStatus(bool isOnline, double lat, double lng) async {
    try {
      // Assuming token is handled by interceptor or we pass it. 
      // For MVP, if DioProvider doesn't have token, we might fail.
      // Ideally AuthController should set default header on Login.
      
      await _dio.post('/drivers/status', data: {
        'isOnline': isOnline,
        'latitude': lat,
        'longitude': lng
      });
    } catch (e) {
      throw Exception('Status Update Failed: $e');
    }
  }
}
