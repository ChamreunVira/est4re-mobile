import 'package:estore_mobile/features/account/register_screen.dart';
import 'package:estore_mobile/features/auth/auth_screen.dart';
import 'package:estore_mobile/features/home/home_screen.dart';
import 'package:estore_mobile/features/welcome/welcome_screen.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const WelcomeScreen()),
    GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/login', builder: (context, state) => const AuthScreen()),
    GoRoute(path: '/register', builder: (context, state) => const RegisterScreen())
  ],
);
