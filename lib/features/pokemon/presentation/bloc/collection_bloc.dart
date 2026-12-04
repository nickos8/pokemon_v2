import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/pokemon.dart';
import '../../domain/repositories/collection_repository.dart';
import '../../domain/usecases/collection_usecases.dart';

part 'collection_event.dart';
part 'collection_state.dart';

/// Manages the user's local Pokemon collection.
///
/// All events are serialized through a single asyncExpand queue so reads and
/// writes cannot race and overwrite each other.
class CollectionBloc extends Bloc<CollectionEvent, CollectionState> {
  CollectionBloc(
    this.collect,
    this.getCollection,
    this.updateStats,
    this.remove,
  ) : super(const CollectionState()) {
    // Serialize all collection events, including reads and writes, in one queue.
    on<CollectionEvent>((event, emit) async {
      switch (event) {
        case CollectionStarted():
          await _load(emit);
        case PokemonCollected(:final pokemon):
          await _collect(pokemon, emit);
        case PokemonStatsUpdated(:final pokemon):
          if (state.needsReload) {
            emit(
              CollectionState(
                pokemon: state.pokemon,
                needsReload: true,
                message: 'Reload your collection before editing stats.',
              ),
            );
            return;
          }
          await _mutate(
            () => updateStats(pokemon),
            emit,
            successMessage: 'Stats updated.',
            failureMessage: 'Unable to update stats. Please try again.',
            reloadFailureMessage: 'Stats updated, but unable to reload collection. Tap Reload to retry.',
          );
        case PokemonRemoved(:final apiId):
          await _mutate(
            () => remove(apiId),
            emit,
            successMessage: 'Removed from your collection.',
            failureMessage: 'Unable to remove Pokémon. Please try again.',
            reloadFailureMessage: 'Removed, but unable to reload collection. Tap Reload to retry.',
          );
        case CollectionMessageCleared():
          emit(
            CollectionState(
              pokemon: state.pokemon,
              isLoading: state.isLoading,
              isSaving: state.isSaving,
              needsReload: state.needsReload,
            ),
          );
      }
    }, transformer: (events, mapper) => events.asyncExpand(mapper));
  }

  final CollectPokemon collect;
  final GetCollection getCollection;
  final UpdatePokemonStats updateStats;
  final RemovePokemonFromCollection remove;

  Future<void> _load(Emitter<CollectionState> emit) async {
    emit(
      CollectionState(
        pokemon: state.pokemon,
        isLoading: true,
        needsReload: state.needsReload,
      ),
    );
    final result = await getCollection();
    if (emit.isDone) return;
    emit(
      result.fold(
        (_) => CollectionState(
          pokemon: state.pokemon,
          needsReload: state.needsReload,
          message: 'Unable to load collection. Please try again.',
        ),
        (pokemon) => CollectionState(pokemon: pokemon),
      ),
    );
  }

  Future<void> _collect(Pokemon pokemon, Emitter<CollectionState> emit) async {
    emit(
      CollectionState(
        pokemon: state.pokemon,
        isSaving: true,
        needsReload: state.needsReload,
      ),
    );
    final result = await collect(pokemon);
    if (emit.isDone) return;
    final outcome = result.fold((_) => null, (value) => value);
    if (outcome == null) {
      emit(
        CollectionState(
          pokemon: state.pokemon,
          needsReload: state.needsReload,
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
          needsReload: true,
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

  /// Runs a write operation, then reloads the collection from storage.
  ///
  /// If the write succeeds but reload fails, keep the previous list and set
  /// [CollectionState.needsReload] so the UI can prompt for a manual reload.
  Future<void> _mutate(
    Future<Either<CollectionFailure, bool>> Function() action,
    Emitter<CollectionState> emit, {
    required String successMessage,
    required String failureMessage,
    required String reloadFailureMessage,
  }) async {
    emit(
      CollectionState(
        pokemon: state.pokemon,
        isSaving: true,
        needsReload: state.needsReload,
      ),
    );
    final result = await action();
    if (emit.isDone) return;
    final error = result.fold(
      (failure) => failure == CollectionFailure.invalidStats
          ? 'Stats must be whole numbers greater than or equal to zero.'
          : failureMessage,
      (matched) => matched ? null : 'Pokémon is no longer in your collection.',
    );
    if (error != null) {
      emit(
        CollectionState(
          pokemon: state.pokemon,
          needsReload: state.needsReload,
          message: error,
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
          needsReload: true,
          message: reloadFailureMessage,
        ),
        (pokemon) => CollectionState(pokemon: pokemon, message: successMessage),
      ),
    );
  }
}
