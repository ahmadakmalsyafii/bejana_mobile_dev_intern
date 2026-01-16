import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty_app/domain/entities/character.dart';
import 'package:rickandmorty_app/domain/repositories/character_repository.dart';
import 'package:rickandmorty_app/injection_container.dart' as di;
import 'package:rickandmorty_app/presentation/bloc/favorite/favorite_bloc.dart';
import 'package:rickandmorty_app/presentation/bloc/favorite/favorite_event.dart';

class DetailCharacterPage extends StatefulWidget {
  final Character character;

  const DetailCharacterPage({super.key, required this.character});

  @override
  State<DetailCharacterPage> createState() => _DetailCharacterPageState();
}

class _DetailCharacterPageState extends State<DetailCharacterPage> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkIfFavorite();
  }

  void _checkIfFavorite() async {
    final repo = di.di<CharacterRepository>();
    final result = await repo.isFavorite(widget.character.id);
    setState(() {
      isFavorite = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.di<FavoriteBloc>(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text(
            "Detail Page",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            Builder(
              builder: (context) {
                return IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : Colors.black,
                  ),
                  onPressed: () {
                    if (isFavorite) {
                      context.read<FavoriteBloc>().add(
                        RemoveFavoriteEvent(widget.character.id),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Remove from Favorites")),
                      );
                    } else {
                      context.read<FavoriteBloc>().add(
                        AddFavoriteEvent(widget.character),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Add to Favorites")),
                      );
                    }
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                );
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.network(
                widget.character.image,
                height: 300,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        widget.character.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Informations",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildInfoRow("Gender", widget.character.gender),
                    _buildInfoRow("Status", widget.character.status),
                    _buildInfoRow("Species", widget.character.species),
                    _buildInfoRow("Origin", widget.character.origin.name),
                    _buildInfoRow(
                      "Type",
                      widget.character.type.isEmpty
                          ? "Unknown"
                          : widget.character.type,
                    ),
                    _buildInfoRow("Location", widget.character.location.name),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        ],
      ),
    );
  }
}
