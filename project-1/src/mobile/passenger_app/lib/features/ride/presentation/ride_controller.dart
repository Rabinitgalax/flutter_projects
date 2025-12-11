import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:passenger_app/features/ride/data/ride_models.dart';
import 'package:passenger_app/features/ride/data/ride_repository.dart';

final rideControllerProvider = StateNotifierProvider<RideController, AsyncValue<RideDto?>>((ref) {
  return RideController(ref.read(rideRepositoryProvider));
});

class RideController extends StateNotifier<AsyncValue<RideDto?>> {
  final RideRepository _repository;

  RideController(this._repository) : super(const AsyncValue.data(null));

  Future<void> requestRide(CreateRideRequest request) async {
    state = const AsyncValue.loading();
    try {
      final ride = await _repository.requestRide(request);
      state = AsyncValue.data(ride);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
