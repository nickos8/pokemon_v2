import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/pokemon.dart';
import '../bloc/collection_bloc.dart';
import 'pokemon_list_tile.dart';

class CollectionWidget extends StatelessWidget {
  const CollectionWidget({super.key, required this.onSelected});

  final ValueChanged<Pokemon> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'My Collection',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            IconButton(
              tooltip: 'Reload collection',
              icon: const Icon(Icons.refresh),
              onPressed: () =>
                  context.read<CollectionBloc>().add(const CollectionStarted()),
            ),
          ],
        ),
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
                      onTap: () => onSelected(pokemon),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
