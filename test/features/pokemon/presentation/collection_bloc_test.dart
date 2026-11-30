import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/repositories/collection_repository.dart';
import 'package:pokemon_app/features/pokemon/domain/usecases/collect_pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/usecases/get_collection.dart';
import 'package:pokemon_app/features/pokemon/domain/usecases/remove_pokemon_from_collection.dart';
import 'package:pokemon_app/features/pokemon/domain/usecases/update_pokemon_stats.dart';
import 'package:pokemon_app/features/pokemon/presentation/bloc/collection_bloc.dart';

import '../../../fakes/fake_collection_repository.dart';

Future<CollectionBloc> loadedBloc(FakeCollectionRepository repository) async {
  final bloc = CollectionBloc(
    CollectPokemon(repository),
    GetCollection(repository),
    UpdatePokemonStats(repository),
    RemovePokemonFromCollection(repository),
  );
  addTearDown(bloc.close);
  final loaded = bloc.stream.firstWhere((state) => !state.isLoading);
  bloc.add(const CollectionStarted());
  await loaded;
  return bloc;
}

Future<CollectionState> mutate(CollectionBloc bloc, CollectionEvent event) {
  final finished = bloc.stream.firstWhere(
    (state) => !state.isSaving && state.message != null,
  );
  bloc.add(event);
  return finished;
}

class DelayedUpdateRepository extends FakeCollectionRepository {
  final started = Completer<void>();
  final release = Completer<void>();

  @override
  Future<Either<CollectionFailure, bool>> updateStats(Pokemon pokemon) async {
    started.complete();
    await release.future;
    return super.updateStats(pokemon);
  }
}

void main() {
  const pikachu = Pokemon(apiId: 25, name: 'pikachu');
  const bulbasaur = Pokemon(apiId: 1, name: 'bulbasaur');
  const edited = Pokemon(
    apiId: 25,
    name: 'pikachu',
    hp: 120,
    attack: 121,
    defense: 122,
    specialAttack: 123,
    specialDefense: 124,
    speed: 125,
  );

  test('failed save retains the previously loaded collection', () async {
    final repository = FakeCollectionRepository()..saved[25] = pikachu;
    final bloc = CollectionBloc(
      CollectPokemon(repository),
      GetCollection(repository),
      UpdatePokemonStats(repository),
      RemovePokemonFromCollection(repository),
    );
    addTearDown(bloc.close);
    final loaded = bloc.stream.firstWhere((s) => s.pokemon.isNotEmpty);
    bloc.add(const CollectionStarted());
    await loaded;
    repository.failWrites = true;
    final failed = bloc.stream.firstWhere(
      (s) => s.message?.startsWith('Unable to save') ?? false,
    );
    bloc.add(const PokemonCollected(bulbasaur));
    await failed;
    expect(bloc.state.pokemon, [pikachu]);
    expect(bloc.state.isSaving, isFalse);
  });

  test('load and collect events are serialized so an older load cannot erase a save', () async {
    final repository = FakeCollectionRepository();
    final bloc = CollectionBloc(
      CollectPokemon(repository),
      GetCollection(repository),
      UpdatePokemonStats(repository),
      RemovePokemonFromCollection(repository),
    );
    addTearDown(bloc.close);
    final saved = bloc.stream.firstWhere(
      (s) => s.pokemon.isNotEmpty && !s.isSaving,
    );
    bloc.add(const CollectionStarted());
    bloc.add(const PokemonCollected(pikachu));
    await saved;
    expect(bloc.state.pokemon, [pikachu]);
  });

  test(
    'successful write followed by failed read does not report a failed save',
    () async {
      final repository = FakeCollectionRepository()..failReads = true;
      final bloc = CollectionBloc(
        CollectPokemon(repository),
        GetCollection(repository),
        UpdatePokemonStats(repository),
        RemovePokemonFromCollection(repository),
      );
      addTearDown(bloc.close);
      final notice = bloc.stream.firstWhere(
        (s) => s.message?.startsWith('Saved, but') ?? false,
      );
      bloc.add(const PokemonCollected(pikachu));
      await notice;
      expect(repository.saved[25], pikachu);
      expect(bloc.state.isSaving, isFalse);
    },
  );

  test('updated stats appear in refreshed collection state', () async {
    final repository = FakeCollectionRepository()
      ..saved[25] = pikachu
      ..saved[1] = bulbasaur;
    final bloc = await loadedBloc(repository);
    final result = await mutate(bloc, const PokemonStatsUpdated(edited));
    expect(result.pokemon, [edited, bulbasaur]);
    expect(result.isSaving, isFalse);
    expect(result.message, 'Stats updated.');
  });

  test('removal refreshes the list without the selected entry', () async {
    final repository = FakeCollectionRepository()
      ..saved[25] = pikachu
      ..saved[1] = bulbasaur;
    final bloc = await loadedBloc(repository);
    final result = await mutate(bloc, const PokemonRemoved(25));
    expect(result.pokemon, [bulbasaur]);
    expect(result.message, 'Removed from your collection.');
  });

  for (final editing in [true, false]) {
    final action = editing ? 'update' : 'remove';
    test(
      'failed $action retains the displayed list and permits retry',
      () async {
        final repository = FakeCollectionRepository()..saved[25] = pikachu;
        final bloc = await loadedBloc(repository);
        repository.failUpdates = editing;
        repository.failRemovals = !editing;
        final event = editing
            ? const PokemonStatsUpdated(edited)
            : const PokemonRemoved(25);
        final result = await mutate(bloc, event);
        expect(result.pokemon, [pikachu]);
        expect(result.message, startsWith('Unable to $action'));
        expect(result.isSaving, isFalse);
        repository.failUpdates = false;
        repository.failRemovals = false;
        final retried = await mutate(bloc, event);
        expect(retried.pokemon, editing ? [edited] : isEmpty);
      },
    );

    test('$action reload failure distinguishes a committed write', () async {
      final repository = FakeCollectionRepository()..saved[25] = pikachu;
      final bloc = await loadedBloc(repository);
      repository.failReads = true;
      final result = await mutate(
        bloc,
        editing ? const PokemonStatsUpdated(edited) : const PokemonRemoved(25),
      );
      expect(result.pokemon, [pikachu]);
      expect(result.isSaving, isFalse);
      expect(
        result.message,
        startsWith(editing ? 'Stats updated, but' : 'Removed, but'),
      );
      repository.failReads = false;
      final reloaded = bloc.stream.firstWhere(
        (state) => !state.isLoading && state.message == null,
      );
      bloc.add(const CollectionStarted());
      expect((await reloaded).pokemon, editing ? [edited] : isEmpty);
    });

    test('$action on a missing row does not report success', () async {
      final bloc = await loadedBloc(FakeCollectionRepository());
      final result = await mutate(
        bloc,
        editing ? const PokemonStatsUpdated(edited) : const PokemonRemoved(25),
      );
      expect(result.pokemon, isEmpty);
      expect(result.message, 'Pokémon is no longer in your collection.');
    });
  }

  test(
    'stale edits cannot overwrite a saved update until reload succeeds',
    () async {
      final repository = FakeCollectionRepository()..saved[25] = pikachu;
      final bloc = await loadedBloc(repository);
      repository.failReads = true;
      await mutate(bloc, const PokemonStatsUpdated(edited));
      expect(bloc.state.pokemon, [pikachu]);

      final failedReload = bloc.stream.firstWhere(
        (state) =>
            !state.isLoading &&
            state.message?.startsWith('Unable to load') == true,
      );
      bloc.add(const CollectionStarted());
      await failedReload;
      await mutate(
        bloc,
        const PokemonStatsUpdated(
          Pokemon(apiId: 25, name: 'pikachu', attack: 999),
        ),
      );
      expect(repository.saved[25], edited);
      expect(repository.writeCalls, 1);

      repository.failReads = false;
      final reloaded = bloc.stream.firstWhere(
        (state) => !state.isLoading && state.message == null,
      );
      bloc.add(const CollectionStarted());
      expect((await reloaded).pokemon, [edited]);
      const nextEdit = Pokemon(
        apiId: 25,
        name: 'pikachu',
        hp: 120,
        attack: 999,
        defense: 122,
        specialAttack: 123,
        specialDefense: 124,
        speed: 125,
      );
      final result = await mutate(bloc, const PokemonStatsUpdated(nextEdit));
      expect(result.pokemon, [nextEdit]);
    },
  );

  for (final failedAction in ['collect', 'remove']) {
    test('failed $failedAction does not unlock editing a stale list', () async {
      final repository = FakeCollectionRepository()..saved[25] = pikachu;
      final bloc = await loadedBloc(repository);
      repository.failReads = true;
      await mutate(bloc, const PokemonStatsUpdated(edited));
      repository.failWrites = true;
      repository.failRemovals = true;
      await mutate(
        bloc,
        failedAction == 'collect'
            ? const PokemonCollected(bulbasaur)
            : const PokemonRemoved(1),
      );
      await mutate(bloc, const PokemonStatsUpdated(pikachu));
      expect(repository.saved[25], edited);
      expect(repository.writeCalls, 2);
    });
  }

  test('invalid stats leave the collection untouched', () async {
    final bloc = await loadedBloc(
      FakeCollectionRepository()..saved[25] = pikachu,
    );
    final result = await mutate(
      bloc,
      const PokemonStatsUpdated(Pokemon(apiId: 25, name: 'pikachu', hp: -1)),
    );
    expect(result.pokemon, [pikachu]);
    expect(
      result.message,
      'Stats must be whole numbers greater than or equal to zero.',
    );
  });

  test(
    'update, remove, and load run in order while a write is pending',
    () async {
      final repository = DelayedUpdateRepository()..saved[25] = pikachu;
      final bloc = await loadedBloc(repository);
      bloc.add(const PokemonStatsUpdated(edited));
      await repository.started.future;
      expect(bloc.state.isSaving, isTrue);
      final finished = bloc.stream.firstWhere(
        (state) => !state.isSaving && !state.isLoading && state.pokemon.isEmpty,
      );
      bloc.add(const PokemonRemoved(25));
      bloc.add(const CollectionStarted());
      repository.release.complete();
      await finished;
      await bloc.close();
      expect(bloc.state.pokemon, isEmpty);
      expect(repository.saved, isEmpty);
    },
  );
}
