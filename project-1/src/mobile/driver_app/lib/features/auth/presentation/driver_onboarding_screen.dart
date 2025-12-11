import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:driver_app/features/auth/presentation/auth_controller.dart';
import 'package:driver_app/features/auth/data/auth_models.dart';

class DriverOnboardingScreen extends HookConsumerWidget {
  const DriverOnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final licenseController = useTextEditingController(text: 'LIC-12345');
    final plateController = useTextEditingController(text: 'ABC-123');
    final makeController = useTextEditingController(text: 'Toyota');
    final modelController = useTextEditingController(text: 'Camry');
    
    // NOTE: This screen assumes User is already logged in (as a regular user) and upgrading to Driver, 
    // OR we register a user first. For MVP simplicity, let's assume we just fill details and simulating the call.
    // In real flow, we'd probably have "Register User" -> "Onboard Driver".
    
    return Scaffold(
      appBar: AppBar(title: const Text('Driver Onboarding')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Vehicle Details"),
            TextField(controller: licenseController, decoration: const InputDecoration(labelText: 'License Number')),
            TextField(controller: plateController, decoration: const InputDecoration(labelText: 'Plate Number')),
            TextField(controller: makeController, decoration: const InputDecoration(labelText: 'Make')),
            TextField(controller: modelController, decoration: const InputDecoration(labelText: 'Model')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                 final req = OnboardDriverRequest(
                   userId: "current-user-id", // Should get from state
                   startWorkTime: "09:00",
                   endWorkTime: "17:00",
                   licenseNumber: licenseController.text,
                   vehicleMake: makeController.text,
                   vehicleModel: modelController.text,
                   vehiclePlateNumber: plateController.text
                 );
                 ref.read(authControllerProvider.notifier).onboardDriver(req);
              },
              child: const Text("Submit Application"),
            )
          ],
        ),
      ),
    );
  }
}
