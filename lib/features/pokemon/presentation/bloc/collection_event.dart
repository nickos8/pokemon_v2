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

class PokemonStatsUpdated extends CollectionEvent {
  const PokemonStatsUpdated(this.pokemon);
  final Pokemon pokemon;
}

class PokemonRemoved extends CollectionEvent {
  const PokemonRemoved(this.apiId);
  final int apiId;
}

class CollectionMessageCleared extends CollectionEvent {
  const CollectionMessageCleared();
}
