import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty_app/core/constant/routes.dart';
import 'package:rickandmorty_app/injection_container.dart' as di;
import 'package:rickandmorty_app/presentation/bloc/favorite/favorite_bloc.dart';
import 'package:rickandmorty_app/presentation/bloc/favorite/favorite_event.dart';
import 'package:rickandmorty_app/presentation/bloc/favorite/favorite_state.dart';
import 'package:rickandmorty_app/presentation/widgets/character_card.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  late FavoriteBloc _favoriteBloc;

  @override
  void initState() {
    super.initState();
    _favoriteBloc = di.di<FavoriteBloc>()..add(LoadFavoriteEvent());
  }

  @override
  void dispose() {
    _favoriteBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              "Rick And Morty App",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: BlocProvider(
        create: (_) => _favoriteBloc,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "List Favorite Character",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: BlocBuilder<FavoriteBloc, FavoriteState>(
                builder: (context, state) {
                  if (state is FavoriteLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is FavoriteLoaded) {
                    if (state.favoriteCharacters.isEmpty) {
                      return const Center(child: Text("No favorite characters found."));
                    }
                    return GridView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.75,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                          ),
                      itemCount: state.favoriteCharacters.length,
                      itemBuilder: (context, index) {
                        final character = state.favoriteCharacters[index];
                        return CharacterCard(
                          character: character,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              detailPage,
                              arguments: character,
                            ).then((_) {
                              context.read<FavoriteBloc>().add(
                                LoadFavoriteEvent(),
                              );
                            });
                          },
                        );
                      },
                    );
                  } else if (state is FavoriteError) {
                    return Center(child: Text(state.message));
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
