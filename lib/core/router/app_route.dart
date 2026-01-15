import 'package:go_router/go_router.dart';
import 'package:rickandmorty_app/core/constant/routes.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: homePage,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: homePage,
        name: 'home',
        routes: [
          GoRoute(path: detailPage, name: 'detail'),
          GoRoute(path: searchPage, name: 'search'),
          GoRoute(path: favoritePage, name: 'favorite'),
        ],
      ),
    ],
  );
}
