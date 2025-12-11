import 'package:driver_app/features/home/data/driver_repository.dart';
import 'package:driver_app/core/network/signalr_service.dart';
import 'package:driver_app/features/auth/presentation/auth_controller.dart'; 
import 'package:google_maps_flutter/google_maps_flutter.dart'; 

final driverHomeControllerProvider = StateNotifierProvider<DriverHomeController, AsyncValue<DriverHomeState>>((ref) {
  return DriverHomeController(
    ref.read(driverRepositoryProvider),
    ref.read(signalRServiceProvider),
    ref
  );
});

class DriverHomeState {
  final bool isOnline;
  final dynamic incomingRide; // Should be a model in real app

  DriverHomeState({this.isOnline = false, this.incomingRide});

  DriverHomeState copyWith({bool? isOnline, dynamic incomingRide}) {
    return DriverHomeState(
      isOnline: isOnline ?? this.isOnline,
      incomingRide: incomingRide // Nullable handling tricky here, assuming replace
    );
  }
}

class DriverHomeController extends StateNotifier<AsyncValue<DriverHomeState>> {
  final DriverRepository _repository;
  final SignalRService _signalR;
  final Ref _ref;

  DriverHomeController(this._repository, this._signalR, this._ref) : super(AsyncValue.data(DriverHomeState()));

  Future<void> toggleStatus(bool isOnline) async {
    // Optimistic update
    final oldState = state.value!;
    const startLoc = LatLng(37.7749, -122.4194); // SF
    state = AsyncValue.data(DriverHomeState(isOnline: isOnline, incomingRide: oldState.incomingRide));

    try {
      // Init SignalR if going online
      if (isOnline) {
        final authState = _ref.read(authControllerProvider);
        if (authState.value != null) {
           await _signalR.init(authState.value!.token);
           
           _signalR.on("RideRequested", (args) {
             print("Ride Request Received: $args");
             if (args != null && args.isNotEmpty) {
               state = AsyncValue.data(state.value!.copyWith(incomingRide: args[0]));
             }
           });
        }
      }

      await _repository.updateStatus(isOnline, startLoc.latitude, startLoc.longitude);
    } catch (e, st) {
      state = AsyncValue.error(e, st); 
    }
  }

  void acceptRide(String rideId) {
     // Mock API call to accept
     print("Accepting Ride: $rideId");
     // Move to 'Picking Up' state (simulated by non-null ride + status)
     // In real app, we'd have a RideStatus enum. For now, using incomingRide map to track status.
     final currentRide = state.value!.incomingRide as Map<String, dynamic>;
     final updatedRide = {...currentRide, 'status': 'picking_up'};
     
     state = AsyncValue.data(state.value!.copyWith(incomingRide: updatedRide));
  }
  
  void rejectRide() {
    state = AsyncValue.data(state.value!.copyWith(incomingRide: null));
  }

  void startRide() {
     final currentRide = state.value!.incomingRide as Map<String, dynamic>;
     final updatedRide = {...currentRide, 'status': 'in_progress'};
     state = AsyncValue.data(state.value!.copyWith(incomingRide: updatedRide));
  }

  void completeRide() {
     // Mock API call to complete
     state = AsyncValue.data(state.value!.copyWith(incomingRide: null)); // Back to idle
  }
}

