import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:driver_app/features/home/presentation/driver_home_controller.dart';

class DriverHomeScreen extends HookConsumerWidget {
  const DriverHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Initial Position (SF)
    final initialPosition = const CameraPosition(
      target: LatLng(37.7749, -122.4194),
      zoom: 14.4746,
    );

    final mapController = useState<GoogleMapController?>(null);
    final homeState = ref.watch(driverHomeControllerProvider);

    // Listen for incoming rides
    ref.listen<AsyncValue<DriverHomeState>>(driverHomeControllerProvider, (previous, next) {
      if (next.hasValue && next.value!.incomingRide != null) {
         final ride = next.value!.incomingRide;
         // Only show dialog if it's a NEW request (no status yet)
         if (ride['status'] == null) {
             showDialog(
               context: context,
               barrierDismissible: false, 
               builder: (ctx) => AlertDialog(
                 title: const Text("New Ride Request!"),
                 content: Text("Pickup: ${ride['pickup']}\nFare: \$${ride['fare']}"),
                 actions: [
                   TextButton(
                     onPressed: () {
                       Navigator.pop(ctx);
                       ref.read(driverHomeControllerProvider.notifier).rejectRide();
                     },
                     child: const Text("Reject"),
                   ),
                   ElevatedButton(
                     onPressed: () {
                       Navigator.pop(ctx);
                       ref.read(driverHomeControllerProvider.notifier).acceptRide(ride['rideId']);
                     },
                     child: const Text("Accept"),
                   )
                 ],
               )
             );
         }
      }
    });

    final currentRide = homeState.value?.incomingRide;
    final rideStatus = currentRide != null ? currentRide['status'] : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Dashboard'),
        actions: [
           Switch(
             value: homeState.value?.isOnline ?? false, 
             onChanged: (val) {
               ref.read(driverHomeControllerProvider.notifier).toggleStatus(val);
             }
           )
        ],
      ),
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
          if (! (homeState.value?.isOnline ?? false))
            Container(
              color: Colors.black54,
              child: const Center(
                child: Text("You are Offline", style: TextStyle(color: Colors.white, fontSize: 24)),
              ),
            ),
          
          // RIDE CONTROLS
          if (rideStatus == 'picking_up')
            Positioned(
                bottom: 20, left: 20, right: 20,
                child: Card(
                    child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                                const Text("Picking Up Passenger", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                Text("At: ${currentRide['pickup']}"),
                                const SizedBox(height: 10),
                                ElevatedButton.icon(
                                    onPressed: () {
                                       // Open Maps Logic here (using url_launcher in real app)
                                       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Opening Google Maps...")));
                                    },
                                    icon: const Icon(Icons.navigation),
                                    label: const Text("Navigate to Pickup")
                                ),
                                const SizedBox(height: 10),
                                ElevatedButton(
                                    onPressed: () => ref.read(driverHomeControllerProvider.notifier).startRide(),
                                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                                    child: const Text("Start Ride")
                                )
                            ]
                        )
                    )
                )
            ),
            
           if (rideStatus == 'in_progress')
            Positioned(
                bottom: 20, left: 20, right: 20,
                child: Card(
                    child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                                const Text("Heading to Destination", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 10),
                                ElevatedButton.icon(
                                    onPressed: () {
                                         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Opening Google Maps...")));
                                    },
                                    icon: const Icon(Icons.navigation),
                                    label: const Text("Navigate to Dropoff")
                                ),
                                const SizedBox(height: 10),
                                ElevatedButton(
                                    onPressed: () => ref.read(driverHomeControllerProvider.notifier).completeRide(),
                                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                                    child: const Text("Complete Ride")
                                )
                            ]
                        )
                    )
                )
            ),
        ],
      ),
    );
  }
}


