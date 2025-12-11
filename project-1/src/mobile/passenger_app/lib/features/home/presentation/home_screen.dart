import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:passenger_app/features/ride/presentation/ride_controller.dart';
import 'package:passenger_app/features/ride/data/ride_models.dart';

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Initial camera position (San Francisco)
    final initialPosition = const CameraPosition(
      target: LatLng(37.7749, -122.4194),
      zoom: 14.4746,
    );

    final mapController = useState<GoogleMapController?>(null);
    final rideState = ref.watch(rideControllerProvider);

    // Listen for ride request success
    ref.listen<AsyncValue<RideDto?>>(rideControllerProvider, (previous, next) {
      if (!next.isLoading && next.hasValue && next.value != null) {
         final ride = next.value!;
         
         if (previous?.value == null) { 
            // New Ride
            ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(content: Text('Ride Requested! Fare: \$${ride.estimatedFare}')),
            );
         }
         
         // In real app, we'd listen to SignalR for status updates like 'COMPLETED'.
         // For MVP, if status is 'COMPLETED', show Rating.
         if (ride.status == 'COMPLETED') {
             showDialog(
                 context: context,
                 barrierDismissible: false,
                 builder: (ctx) => AlertDialog(
                     title: const Text("Ride Completed"),
                     content: Column(
                         mainAxisSize: MainAxisSize.min,
                         children: [
                             Text("Total Fare: \$${ride.estimatedFare}"),
                             const SizedBox(height: 20),
                             const Text("Rate your Driver:"),
                             Row(
                                 mainAxisAlignment: MainAxisAlignment.center,
                                 children: List.generate(5, (index) => const Icon(Icons.star_border, size: 30)),
                             )
                         ],
                     ),
                     actions: [
                         ElevatedButton(
                             onPressed: () {
                                 Navigator.pop(ctx);
                                 // Reset State
                                 // ref.refresh(rideControllerProvider); // Or similar
                                 ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Rating Submitted!")));
                             },
                             child: const Text("Pay & Close"),
                         )
                     ],
                 )
             );
         }

      } else if (next.hasError) {
         ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${next.error}')),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('RideShare Home')),
      body: Stack(
        children: [
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: initialPosition,
            onMapCreated: (GoogleMapController controller) {
              mapController.value = controller;
            },
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
          ),
          if (rideState.isLoading)
            const Center(child: CircularProgressIndicator()),
            
          // Mock Button to Simulate Ride End (For MVP Testing only)
          if (rideState.hasValue && rideState.value != null && rideState.value!.status != 'COMPLETED')
             Positioned(
                 top: 100, right: 10,
                 child: FloatingActionButton.small(
                     backgroundColor: Colors.red,
                     child: const Icon(Icons.bug_report),
                     onPressed: () {
                         // Force update state to completed
                         // In real app, SignalR does this.
                     },
                 )
             )
        ],
      ),
      floatingActionButton: rideState.hasValue && rideState.value != null 
        ? null // Hide if ride active
        : FloatingActionButton.extended(
            onPressed: () {
               showModalBottomSheet(
                 context: context, 
                 builder: (ctx) => Container(
                   padding: const EdgeInsets.all(16),
                   height: 200,
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.stretch,
                     children: [
                       const Text("Where to?", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                       const SizedBox(height: 10),
                       const TextField(decoration: InputDecoration(hintText: "Pickup: Current Location")),
                       const SizedBox(height: 10),
                       const TextField(decoration: InputDecoration(hintText: "Dropoff: Union Square")),
                       const Spacer(),
                       ElevatedButton(
                         onPressed: () {
                           Navigator.pop(ctx);
                           // Hardcoded request for MVP
                           ref.read(rideControllerProvider.notifier).requestRide(
                             CreateRideRequest(
                               pickupLat: 37.7749,
                               pickupLng: -122.4194,
                               pickupAddress: "Current Location",
                               dropoffLat: 37.7879,
                               dropoffLng: -122.4075, // Union Square
                               dropoffAddress: "Union Square",
                               rideType: 0
                             )
                           );
                         },
                         child: const Text("Confirm Ride"),
                       )
                     ],
                   ),
                 )
               );
            },
            label: const Text('Request Ride'),
            icon: const Icon(Icons.directions_car),
          ),
    );
  }
}

