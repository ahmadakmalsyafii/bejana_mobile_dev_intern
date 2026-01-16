import 'package:flutter/material.dart';
import 'package:rickandmorty_app/core/constant/routes.dart';
import 'package:rickandmorty_app/domain/entities/character.dart';
import 'package:rickandmorty_app/injection_container.dart' as di;
import 'package:rickandmorty_app/presentation/pages/detail_character/detail_character_page.dart';
import 'package:rickandmorty_app/presentation/pages/favorite/favorite_page.dart';
import 'package:rickandmorty_app/presentation/pages/home/home_page.dart';
import 'package:rickandmorty_app/presentation/pages/main_navigation.dart';
import 'package:rickandmorty_app/presentation/pages/search/search_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rick and Morty App',
      theme: ThemeData(
        fontFamily: 'Poppins',
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      initialRoute: homePage,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case homePage:
            return MaterialPageRoute(builder: (_) => const MainNavigation());
          case searchPage:
            return MaterialPageRoute(builder: (_) => const SearchPage());
          case detailPage:
            final character = settings.arguments as Character;
            return MaterialPageRoute(
              builder: (_) => DetailCharacterPage(character: character),
            );
          case favoritePage:
            return MaterialPageRoute(builder: (_) => const MainNavigation());
          default:
            return MaterialPageRoute(
              builder: (_) =>
                  const Scaffold(body: Center(child: Text('Route not found'))),
            );
        }
      },
    );
  }
}
