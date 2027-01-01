import 'package:go_router/go_router.dart';
import 'package:lol_app/presentation/pages/detail/detail_page.dart';
import 'package:lol_app/presentation/pages/home/home_page.dart';
import 'package:lol_app/presentation/pages/not_found/not_found_page.dart';
import 'package:lol_app/presentation/pages/splash/splash_page.dart';

abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String home = '/champions';

  static String detailOf(String championId) =>
      '$home/${Uri.encodeComponent(championId)}';
}

/// On the web, an address that already has a route wins over
/// [initialLocation], so the link of a champion opens it directly.
GoRouter createRouter({String initialLocation = AppRoutes.splash}) => GoRouter(
  initialLocation: initialLocation,
  errorBuilder: (context, state) => const NotFoundPage(),
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomePage(),
      routes: [
        // Inside the list, so that there is always a page to go back to.
        GoRoute(
          path: ':id',
          builder:
              (context, state) =>
                  DetailPage(championId: state.pathParameters['id'] ?? ''),
        ),
      ],
    ),
  ],
);
