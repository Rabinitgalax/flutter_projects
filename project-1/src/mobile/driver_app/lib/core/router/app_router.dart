import 'package:go_router/go_router.dart';
import 'package:driver_app/features/auth/presentation/driver_login_screen.dart';
import 'package:driver_app/features/auth/presentation/driver_onboarding_screen.dart';
import 'package:driver_app/features/home/presentation/driver_home_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const DriverLoginScreen(),
    ),
    GoRoute(
      path: '/onboard',
      builder: (context, state) => const DriverOnboardingScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const DriverHomeScreen(),
    ),
  ],
);
