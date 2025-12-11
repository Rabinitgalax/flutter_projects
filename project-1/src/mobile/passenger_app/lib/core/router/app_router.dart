import 'package:go_router/go_router.dart';
import 'package:passenger_app/features/auth/presentation/login_screen.dart';
import 'package:passenger_app/features/home/presentation/home_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
  ],
);
