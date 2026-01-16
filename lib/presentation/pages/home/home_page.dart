import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty_app/core/constant/routes.dart';
import 'package:rickandmorty_app/injection_container.dart' as di;
import 'package:rickandmorty_app/presentation/bloc/character/character_bloc.dart';
import 'package:rickandmorty_app/presentation/bloc/character/character_event.dart';
import 'package:rickandmorty_app/presentation/bloc/character/character_state.dart';
import 'package:rickandmorty_app/presentation/widgets/character_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scrollController = ScrollController();
  late CharacterBloc _characterBloc;

  @override
  void initState() {
    super.initState();
    _characterBloc = di.di<CharacterBloc>()..add(const GetAllCharacterEvent());
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _characterBloc.close();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      _characterBloc.add(const GetAllCharacterEvent());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Rick And Morty App",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, searchPage);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Colors.black54),
                    SizedBox(width: 10),
                    Text(
                      "Search Character ",
                      style: TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "List Character",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<CharacterBloc, CharacterState>(
              bloc: _characterBloc,
              builder: (context, state) {
                if (state is CharacterInitialState ||
                    (state is CharacterLoadingState &&
                        state is! CharacterLoadedState)) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is CharacterLoadedState) {
                  return GridView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                    itemCount: state.hasReachedMax
                        ? state.characters.length
                        : state.characters.length + 1,
                    itemBuilder: (context, index) {
                      if (index >= state.characters.length) {
                        return const Center(child: CircularProgressIndicator());
                      }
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
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}
