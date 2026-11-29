import 'package:flutter_test/flutter_test.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/usecases/collect_pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/usecases/get_collection.dart';
import 'package:pokemon_app/features/pokemon/presentation/bloc/collection_bloc.dart';

import '../../../fakes/fake_collection_repository.dart';

void main() {
  const pikachu = Pokemon(apiId: 25, name: 'pikachu');
  const bulbasaur = Pokemon(apiId: 1, name: 'bulbasaur');

  test('failed save retains the previously loaded collection', () async {
    final repository = FakeCollectionRepository()..saved[25] = pikachu;
    final bloc = CollectionBloc(
      CollectPokemon(repository),
      GetCollection(repository),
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
}
