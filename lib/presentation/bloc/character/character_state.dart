import 'package:equatable/equatable.dart';
import 'package:rickandmorty_app/domain/entities/character.dart';

abstract class CharacterState extends Equatable {
  const CharacterState();

  @override
  List<Object?> get props => [];
}

class CharacterInitialState extends CharacterState {}

class CharacterLoadingState extends CharacterState {}

class CharacterLoadedState extends CharacterState {
  final List<Character> characters;
  final bool hasReachedMax;
  final int page;

  const CharacterLoadedState(
    this.characters, {
    this.hasReachedMax = false,
    this.page = 1,
  });

  CharacterLoadedState copyWith({
    List<Character>? characters,
    bool? hasReachedMax,
    int? page,
  }) {
    return CharacterLoadedState(
      characters ?? this.characters,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      page: page ?? this.page,
    );
  }

  @override
  List<Object?> get props => [characters, hasReachedMax, page];
}

class CharacterErrorState extends CharacterState {
  final String message;

  const CharacterErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
