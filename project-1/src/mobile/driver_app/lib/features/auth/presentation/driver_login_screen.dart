import 'package:driver_app/features/auth/presentation/auth_controller.dart';
import 'package:driver_app/features/auth/data/auth_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';

class DriverLoginScreen extends HookConsumerWidget {
  const DriverLoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = useTextEditingController(text: 'driver@example.com');
    final passwordController = useTextEditingController(text: 'Password123!');
    final state = ref.watch(authControllerProvider);

    ref.listen<AsyncValue<AuthResponse?>>(authControllerProvider, (previous, next) {
      if (next.hasError) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(next.error.toString())));
      } else if (!next.isLoading && next.hasValue && next.value != null) {
        // Success -> Go to Home
        context.go('/home');
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Driver Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
            const SizedBox(height: 10),
            TextField(controller: passwordController, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
            const SizedBox(height: 20),
            if (state.isLoading)
              const CircularProgressIndicator()
            else
              Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      ref.read(authControllerProvider.notifier).login(emailController.text, passwordController.text);
                    },
                    child: const Text('Login'),
                  ),
                  TextButton(
                    onPressed: () {
                      context.push('/onboard');
                    },
                    child: const Text('Register / Onboard'),
                  )
                ],
              )
          ],
        ),
      ),
    );
  }
}

