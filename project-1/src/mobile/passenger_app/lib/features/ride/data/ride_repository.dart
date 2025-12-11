import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:passenger_app/core/network/dio_provider.dart';
import 'package:passenger_app/features/ride/data/ride_models.dart';

final rideRepositoryProvider = Provider<RideRepository>((ref) {
  return RideRepository(ref.read(dioProvider));
});

class RideRepository {
  final Dio _dio;

  RideRepository(this._dio);

  Future<RideDto> requestRide(CreateRideRequest request) async {
    try {
      final response = await _dio.post('/rides/request', data: request.toJson());
      return RideDto.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to request ride: $e');
    }
  }
}
