import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/pokemon.dart';
import '../bloc/collection_bloc.dart';

class DetailWidget extends StatelessWidget {
  const DetailWidget({super.key, required this.pokemon});

  final Pokemon? pokemon;

  @override
  Widget build(BuildContext context) {
    final selected = pokemon;
    if (selected == null) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Detail', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (selected.portraitUrl case final url?)
                  Image.network(
                    url,
                    height: 220,
                    errorBuilder: (_, _, _) => const SizedBox(
                      height: 220,
                      child: Icon(Icons.catching_pokemon, size: 100),
                    ),
                  ),
                Text(
                  '#${selected.apiId} ${selected.name.toUpperCase()}',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                Text(selected.types.join(' / ').toUpperCase()),
                const SizedBox(height: 12),
                for (final entry in {
                  'HP': selected.hp,
                  'Attack': selected.attack,
                  'Defense': selected.defense,
                  'Special Attack': selected.specialAttack,
                  'Special Defense': selected.specialDefense,
                  'Speed': selected.speed,
                }.entries)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text(entry.key),
                    trailing: Text('${entry.value}'),
                  ),
                const SizedBox(height: 12),
                BlocConsumer<CollectionBloc, CollectionState>(
                  listener: (context, state) {
                    if (state.message case final message?) {
                      final collected =
                          message == 'Added to your collection.' ||
                          message == 'Already in your collection.';
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(SnackBar(content: Text(message)));
                      if (collected) Navigator.of(context).pop();
                    }
                  },
                  builder: (context, state) => FilledButton(
                    onPressed: state.isSaving
                        ? null
                        : () => context.read<CollectionBloc>().add(
                            PokemonCollected(selected),
                          ),
                    child: Text(state.isSaving ? 'Saving…' : 'Collect'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
