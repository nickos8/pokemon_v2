import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/repositories/pokemon_repository.dart';
import '../bloc/pokemon_bloc.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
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
    return Scaffold(
      appBar: AppBar(title: const Text('Pokémon Search')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: controller,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => submit(),
            decoration: const InputDecoration(labelText: 'Pokémon name'),
          ),
          FilledButton(onPressed: submit, child: const Text('Search')),
          BlocBuilder<PokemonBloc, SearchState>(
            builder: (context, state) => switch (state) {
              SearchIdle() => const Text('Offline demo: try pikachu.'),
              SearchLoading() => const LinearProgressIndicator(),
              SearchFound(:final pokemon) => Text(
                '#${pokemon.apiId} ${pokemon.name}',
              ),
              SearchFailed(:final reason) => Text(switch (reason) {
                SearchFailure.emptyName => 'Enter a Pokémon name.',
                SearchFailure.notFound => 'Pokémon not found.',
              }),
            },
          ),
        ],
      ),
    );
  }
}
