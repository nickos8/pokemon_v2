import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/pokemon.dart';
import '../bloc/collection_bloc.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.pokemon});
  final Pokemon pokemon;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text('#${pokemon.apiId} ${pokemon.name}'),
      actions: [
        IconButton(
          tooltip: 'My Collection',
          icon: const Icon(Icons.collections_bookmark),
          onPressed: () =>
              Navigator.of(context).popUntil((route) => route.isFirst),
        ),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        if (pokemon.portraitUrl case final url?)
          Image.network(
            url,
            height: 220,
            errorBuilder: (_, _, _) => const SizedBox(
              height: 220,
              child: Icon(Icons.catching_pokemon, size: 100),
            ),
          ),
        Text(
          pokemon.name.toUpperCase(),
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        Text(pokemon.types.join(' / ').toUpperCase()),
        const SizedBox(height: 20),
        for (final entry in {
          'HP': pokemon.hp,
          'Attack': pokemon.attack,
          'Defense': pokemon.defense,
          'Special Attack': pokemon.specialAttack,
          'Special Defense': pokemon.specialDefense,
          'Speed': pokemon.speed,
        }.entries)
          ListTile(title: Text(entry.key), trailing: Text('${entry.value}')),
        const SizedBox(height: 12),
        BlocConsumer<CollectionBloc, CollectionState>(
          listener: (context, state) {
            if (state.message case final message?) {
              final collected =
                  message == 'Added to your collection.' ||
                  message == 'Already in your collection.';
              if (collected) {
                Navigator.of(context).popUntil((route) => route.isFirst);
                return;
              }
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text(message)));
            }
          },
          builder: (context, state) => FilledButton(
            onPressed: state.isSaving
                ? null
                : () => context.read<CollectionBloc>().add(
                    PokemonCollected(pokemon),
                  ),
            child: Text(state.isSaving ? 'Saving…' : 'Collect'),
          ),
        ),
      ],
    ),
  );
}
