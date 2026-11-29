part of 'collection_bloc.dart';

sealed class CollectionEvent {
  const CollectionEvent();
}

class CollectionStarted extends CollectionEvent {
  const CollectionStarted();
}

class PokemonCollected extends CollectionEvent {
  const PokemonCollected(this.pokemon);
  final Pokemon pokemon;
}
