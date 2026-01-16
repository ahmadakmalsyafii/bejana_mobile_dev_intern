import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty_app/core/constant/routes.dart';
import 'package:rickandmorty_app/injection_container.dart' as di;
import 'package:rickandmorty_app/presentation/bloc/character/character_bloc.dart';
import 'package:rickandmorty_app/presentation/bloc/character/character_event.dart';
import 'package:rickandmorty_app/presentation/bloc/character/character_state.dart';
import 'package:rickandmorty_app/presentation/widgets/character_card.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.di<CharacterBloc>(),
      child: const SearchView(),
    );
  }
}

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  Timer? _debounce;

  void _onSearchChanged(String query, BuildContext context) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (query.isNotEmpty) {
        context.read<CharacterBloc>().add(SearchCharacterEvent(query));
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Search Page",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search, color: Colors.black54),
                hintText: 'Search character...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(50)),
                ),
                hintStyle: TextStyle(color: Colors.black54),
              ),
              style: const TextStyle(color: Colors.black),
              onChanged: (value) => _onSearchChanged(value, context),
            ),
          ),
          Expanded(
            child: BlocBuilder<CharacterBloc, CharacterState>(
              builder: (context, state) {
                if (state is CharacterLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is CharacterLoadedState) {
                  if (state.characters.isEmpty) {
                    return const Center(child: Text("No result found"));
                  }
                  return GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 1,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                    itemCount: state.characters.length,
                    itemBuilder: (context, index) {
                      final character = state.characters[index];
                      return CharacterCard(
                        character: character,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            detailPage,
                            arguments: character,
                          );
                        },
                      );
                    },
                  );
                } else if (state is CharacterErrorState) {
                  return Center(child: Text(state.message));
                }
                return const Center(child: Text("Start typing to search..."));
              },
            ),
          ),
        ],
      ),
    );
  }
}
