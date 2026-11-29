import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/pokemon.dart';
import '../../domain/repositories/pokemon_repository.dart';
import '../bloc/pokemon_bloc.dart';
import 'pokemon_list_tile.dart';

class SearchWidget extends StatefulWidget {
  const SearchWidget({super.key, required this.onSelected});

  final ValueChanged<Pokemon> onSelected;

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  final controller = TextEditingController();

  void submit() =>
      context.read<PokemonBloc>().add(SearchSubmitted(controller.text));

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Search', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => submit(),
          decoration: const InputDecoration(labelText: 'Pokémon name'),
        ),
        const SizedBox(height: 8),
        FilledButton(onPressed: submit, child: const Text('Search')),
        const SizedBox(height: 8),
        BlocBuilder<PokemonBloc, SearchState>(
          builder: (context, state) => switch (state) {
            SearchIdle() => const Text('Search PokéAPI by exact Pokémon name.'),
            SearchLoading() => const LinearProgressIndicator(),
            SearchFound(:final pokemon) => PokemonListTile(
              pokemon: pokemon,
              subtitle: 'Tap to view details',
              onTap: () => widget.onSelected(pokemon),
            ),
            SearchFailed(:final reason) => Text(switch (reason) {
              SearchFailure.emptyName => 'Enter a Pokémon name.',
              SearchFailure.notFound => 'Pokémon not found.',
              SearchFailure.serviceUnavailable =>
                'Unable to reach PokéAPI. Please try again.',
            }),
          },
        ),
      ],
    );
  }
}
