import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/pokemon.dart';
import '../../domain/usecases/collect_pokemon.dart';
import '../../domain/usecases/get_collection.dart';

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

class CollectionState extends Equatable {
  const CollectionState({
    this.pokemon = const [],
    this.isLoading = false,
    this.isSaving = false,
    this.message,
  });
  final List<Pokemon> pokemon;
  final bool isLoading;
  final bool isSaving;
  final String? message;

  @override
  List<Object?> get props => [pokemon, isLoading, isSaving, message];
}

class CollectionBloc extends Bloc<CollectionEvent, CollectionState> {
  CollectionBloc(this.collect, this.getCollection)
    : super(const CollectionState()) {
    // Serialize all collection events, including reads and writes, in one queue.
    on<CollectionEvent>((event, emit) async {
      switch (event) {
        case CollectionStarted():
          await _load(emit);
        case PokemonCollected(:final pokemon):
          await _collect(pokemon, emit);
      }
    }, transformer: (events, mapper) => events.asyncExpand(mapper));
  }

  final CollectPokemon collect;
  final GetCollection getCollection;

  Future<void> _load(Emitter<CollectionState> emit) async {
    emit(CollectionState(pokemon: state.pokemon, isLoading: true));
    final result = await getCollection();
    if (emit.isDone) return;
    emit(
      result.fold(
        (_) => CollectionState(
          pokemon: state.pokemon,
          message: 'Unable to load collection. Please try again.',
        ),
        (pokemon) => CollectionState(pokemon: pokemon),
      ),
    );
  }

  Future<void> _collect(Pokemon pokemon, Emitter<CollectionState> emit) async {
    emit(CollectionState(pokemon: state.pokemon, isSaving: true));
    final result = await collect(pokemon);
    if (emit.isDone) return;
    final outcome = result.fold((_) => null, (value) => value);
    if (outcome == null) {
      emit(
        CollectionState(
          pokemon: state.pokemon,
          message: 'Unable to save Pokémon. Please try again.',
        ),
      );
      return;
    }
    final refreshed = await getCollection();
    if (emit.isDone) return;
    emit(
      refreshed.fold(
        (_) => CollectionState(
          pokemon: state.pokemon,
          message: outcome == CollectResult.added
              ? 'Saved, but unable to reload collection. Open Collection to retry.'
              : 'Already collected, but unable to reload collection. Open Collection to retry.',
        ),
        (pokemon) => CollectionState(
          pokemon: pokemon,
          message: outcome == CollectResult.added
              ? 'Added to your collection.'
              : 'Already in your collection.',
        ),
      ),
    );
  }
}
