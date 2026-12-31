import 'package:go_router/go_router.dart';
import 'package:lol_app/presentation/pages/detail/detail_page.dart';
import 'package:lol_app/presentation/pages/home/home_page.dart';
import 'package:lol_app/presentation/pages/not_found/not_found_page.dart';
import 'package:lol_app/presentation/pages/splash/splash_page.dart';

abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String home = '/home-page';
  static const String detail = '/detail-page';

  static String detailOf(String championId) =>
      Uri(path: detail, queryParameters: {'id': championId}).toString();
}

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
    ),
    GoRoute(
      path: AppRoutes.detail,
      builder:
          (context, state) =>
              DetailPage(championId: state.uri.queryParameters['id'] ?? ''),
    ),
  ],
);
