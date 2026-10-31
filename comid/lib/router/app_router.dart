import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/login_screen.dart';
import '../features/splash/splash_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  redirect: (context, state) {
    // Mientras el splash no haya terminado, cualquier ruta lleva a /splash.
    if (!splashCompleted && state.matchedLocation != '/splash') {
      return '/splash';
    }
    return null;
  },
  routes: [
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/registro',
      name: 'registro',
      builder: (context, state) => const _Placeholder('Registro'),
    ),
    GoRoute(
      path: '/feed',
      name: 'feed',
      builder: (context, state) => const _Placeholder('Feed de descubrimiento'),
    ),
  ],
);

// Pantallas temporales hasta que las construyamos
class _Placeholder extends StatelessWidget {
  const _Placeholder(this.title);
  final String title;

  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text(title)));
}
