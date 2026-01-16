import 'package:equatable/equatable.dart';

abstract class CharacterEvent extends Equatable {
  const CharacterEvent();

  @override
  List<Object?> get props => [];
}

class GetAllCharacterEvent extends CharacterEvent {

  const GetAllCharacterEvent();

  @override
  List<Object?> get props => [];
}

class SearchCharacterEvent extends CharacterEvent {
  final String query;

  const SearchCharacterEvent(this.query);

  @override
  List<Object?> get props => [query];
}
