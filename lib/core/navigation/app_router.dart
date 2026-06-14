// lib/core/navigation/app_router.dart
import 'package:go_router/go_router.dart';
import '../../screens/initial_screen.dart';
import '../../screens/login_screen.dart';
import '../../screens/signup_screen.dart';
import '../../screens/home_screen.dart';
import '../../screens/cadastrar_peca_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/',        builder: (_, __) => const InitialScreen()),
    GoRoute(path: '/login',   builder: (_, __) => const LoginScreen()),
    GoRoute(path: '/signup',  builder: (_, __) => const SignupScreen()),
    GoRoute(path: '/home',    builder: (_, __) => const HomeScreen()),
    GoRoute(path: '/cadastrar-peca', builder: (_, __) => const CadastrarPecaScreen()),
  ],
);