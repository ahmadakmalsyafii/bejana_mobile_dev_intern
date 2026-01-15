import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static const String home = '/';
  static const String detail = 'detail';
  static const String search = 'search';
  static const String favorite = 'favorite';

  static final GoRouter router = GoRouter(
    initialLocation: home,
    debugLogDiagnostics: true, // Ubah ke false saat rilis
    routes: [
      // 1. Home Page (Halaman Utama)
      GoRoute(
        path: home,
        name: 'home',
        // builder: (context, state) => const HomePage(),
        routes: [
          // 2. Detail Page (Sub-route dari Home)
          // Kita bisa passing object Character via 'extra'
          GoRoute(
            path: detail,
            name: 'detail',
            // builder: (context, state) {
            //   final characterData = state.extra;
            //   return DetailPage(character: characterData);
            // },
          ),
          // 3. Search Page
          GoRoute(
            path: search,
            name: 'search',
            // builder: (context, state) => const SearchPage(),
          ),
          // 4. Favorite Page
          GoRoute(
            path: favorite,
            name: 'favorite',
            //  builder: (context, state) => const FavoritePage(),
          ),
        ],
      ),
    ],
  );
}
