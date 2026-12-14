import 'package:estore_mobile/features/auth/auth_screen.dart';
import 'package:estore_mobile/features/welcome/welcome_screen.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const WelcomeScreen()),
    GoRoute(path: '/login', builder: (context, state) => const AuthScreen())
  ],
);
