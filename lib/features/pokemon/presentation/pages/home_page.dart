import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/collection_bloc.dart';
import '../widgets/pokemon_list_tile.dart';
import 'search_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<CollectionBloc>().add(const CollectionStarted());
  }

  void _openSearch() {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const SearchPage()));
  }

  void _reload() {
    context.read<CollectionBloc>().add(const CollectionStarted());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokédex Home'),
        actions: [
          IconButton(
            tooltip: 'Reload collection',
            icon: const Icon(Icons.refresh),
            onPressed: _reload,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Collect Pokémon',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Search PokéAPI, view details, and collect Pokémon.',
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: _openSearch,
                    icon: const Icon(Icons.catching_pokemon),
                    label: const Text('Collect Pokémon'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('My Collection', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          BlocBuilder<CollectionBloc, CollectionState>(
            builder: (context, state) {
              if (state.isLoading) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (state.message case final message?)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(message),
                    ),
                  if (state.pokemon.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(
                        child: Text(
                          'No collected Pokémon yet. Search and collect one!',
                        ),
                      ),
                    )
                  else
                    ...state.pokemon.map(
                      (pokemon) => PokemonListTile(
                        pokemon: pokemon,
                        subtitle: pokemon.types.join(' / ').toUpperCase(),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
