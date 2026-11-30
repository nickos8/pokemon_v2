import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/pokemon.dart';
import '../bloc/collection_bloc.dart';
import 'collection_pokemon_tile.dart';
import 'edit_pokemon_stats_dialog.dart';

class CollectionWidget extends StatelessWidget {
  const CollectionWidget({super.key, required this.onSelected});

  final ValueChanged<Pokemon> onSelected;

  Future<void> _editStats(BuildContext context, Pokemon pokemon) async {
    final edited = await showDialog<Pokemon>(
      context: context,
      builder: (_) => EditPokemonStatsDialog(pokemon: pokemon),
    );
    if (!context.mounted || edited == null) return;
    context.read<CollectionBloc>().add(PokemonStatsUpdated(edited));
  }

  Future<void> _remove(BuildContext context, Pokemon pokemon) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Remove Pokémon?'),
        content: Text(
          'Remove #${pokemon.apiId} ${pokemon.name} from your collection? '
          'This removes only your saved entry. You can collect it again later.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (!context.mounted || confirmed != true) return;
    context.read<CollectionBloc>().add(PokemonRemoved(pokemon.apiId));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Collection',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'Your saved Pokémon, stored locally.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            IconButton.filledTonal(
              tooltip: 'Reload collection',
              icon: const Icon(Icons.refresh),
              onPressed: () =>
                  context.read<CollectionBloc>().add(const CollectionStarted()),
            ),
          ],
        ),
        const SizedBox(height: 16),
        BlocBuilder<CollectionBloc, CollectionState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (state.isSaving) ...[
                  const LinearProgressIndicator(),
                  const SizedBox(height: 12),
                ],
                if (state.needsReload)
                  _StatusBanner(
                    icon: Icons.sync_problem,
                    message: 'Reload your collection before editing stats.',
                    color: theme.colorScheme.tertiaryContainer,
                    foreground: theme.colorScheme.onTertiaryContainer,
                    actionLabel: 'Reload',
                    onAction: () => context
                        .read<CollectionBloc>()
                        .add(const CollectionStarted()),
                  ),
                if (state.message case final message?)
                  _StatusBanner(
                    icon: Icons.info_outline,
                    message: message,
                    color: theme.colorScheme.surfaceContainerHighest,
                    foreground: theme.colorScheme.onSurfaceVariant,
                  ),
                if (state.pokemon.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.catching_pokemon,
                          size: 40,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No collected Pokémon yet. Search and collect one!',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  ...state.pokemon.map(
                    (pokemon) => CollectionPokemonTile(
                      pokemon: pokemon,
                      onTap: state.isSaving ? null : () => onSelected(pokemon),
                      onEdit: state.isSaving || state.needsReload
                          ? null
                          : () => _editStats(context, pokemon),
                      onRemove: state.isSaving
                          ? null
                          : () => _remove(context, pokemon),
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

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({
    required this.icon,
    required this.message,
    required this.color,
    required this.foreground,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String message;
  final Color color;
  final Color foreground;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(width: 8),
            TextButton(
              onPressed: onAction,
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}
