import 'package:go_router/go_router.dart';

import '../features/auth/login_screen.dart';
import '../features/auth/register_screen.dart';
import '../features/splash/splash_screen.dart';
import '../features/feed/feed_screen.dart';
import '../features/profile/profile_screen.dart';
import '../../core/account_mode.dart';
import '../../features/seller/seller_home_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  refreshListenable: AccountModeController.instance,
  redirect: (context, state) {
    final loc = state.matchedLocation;

    // Mientras el splash no haya terminado, todo lleva a /splash.
    if (!splashCompleted && loc != '/splash') return '/splash';

    // Un vendedor no explora, y un comprador no ve el panel de vendedor.
    final isSeller = AccountModeController.instance.isSeller;
    if (isSeller && loc == '/feed') return '/vendedor';
    if (!isSeller && loc == '/vendedor') return '/feed';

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
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/feed',
      name: 'feed',
      builder: (context, state) => const FeedScreen(),
    ),

    GoRoute(
      path: '/perfil',
      name: 'perfil',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/vendedor',
      name: 'vendedor',
      builder: (context, state) => const SellerHomeScreen(),
    ),
  ],
);
