import 'package:equatable/equatable.dart';
import 'package:rickandmorty_app/domain/entities/character.dart';

abstract class FavoriteEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadFavoriteEvent extends FavoriteEvent {}

class AddFavoriteEvent extends FavoriteEvent {
  final Character character;

  AddFavoriteEvent(this.character);

  @override
  List<Object?> get props => [character];
}

class RemoveFavoriteEvent extends FavoriteEvent {
  final int characterId;

  RemoveFavoriteEvent(this.characterId);

  @override
  List<Object?> get props => [characterId];
}
