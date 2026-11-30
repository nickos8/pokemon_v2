import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/pokemon.dart';
import '../../domain/repositories/pokemon_repository.dart';
import '../bloc/search_bloc.dart';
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
      context.read<SearchBloc>().add(SearchSubmitted(controller.text));

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Search',
          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          'Find a Pokémon by exact name.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: controller,
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => submit(),
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: 'Pokémon name',
            hintText: 'e.g. pikachu',
            prefixIcon: const Icon(Icons.catching_pokemon),
            suffixIcon: IconButton(
              tooltip: 'Search',
              icon: const Icon(Icons.search),
              onPressed: submit,
            ),
          ),
        ),
        const SizedBox(height: 16),
        BlocBuilder<SearchBloc, SearchState>(
          builder: (context, state) => switch (state) {
            SearchIdle() => _InfoBanner(
              icon: Icons.info_outline,
              message: 'Type an exact name, then submit to search.',
              color: theme.colorScheme.surfaceContainerHighest,
              foreground: theme.colorScheme.onSurfaceVariant,
            ),
            SearchLoading() => const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: LinearProgressIndicator(),
            ),
            SearchFound(:final pokemon) => PokemonListTile(
              pokemon: pokemon,
              subtitle: 'Tap to view details and collect',
              onTap: () => widget.onSelected(pokemon),
            ),
            SearchFailed(:final reason) => _InfoBanner(
              icon: Icons.error_outline,
              message: switch (reason) {
                SearchFailure.emptyName => 'Enter a Pokémon name.',
                SearchFailure.notFound => 'Pokémon not found.',
                SearchFailure.serviceUnavailable =>
                  'Unable to reach PokéAPI. Please try again.',
              },
              color: theme.colorScheme.errorContainer,
              foreground: theme.colorScheme.onErrorContainer,
            ),
          },
        ),
      ],
    );
  }
}

class _InfoBanner extends StatelessWidget {
  const _InfoBanner({
    required this.icon,
    required this.message,
    required this.color,
    required this.foreground,
  });

  final IconData icon;
  final String message;
  final Color color;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: foreground, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
  }
}
