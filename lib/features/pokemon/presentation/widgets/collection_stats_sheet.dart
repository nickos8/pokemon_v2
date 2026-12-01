import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/pokemon.dart';
import '../bloc/collection_bloc.dart';
import 'edit_pokemon_stats_dialog.dart';

class CollectionStatsSheet extends StatelessWidget {
  const CollectionStatsSheet({super.key, required this.pokemon});

  final Pokemon pokemon;

  Future<void> _edit(BuildContext context, Pokemon current) async {
    final updated = await showDialog<Pokemon>(
      context: context,
      builder: (_) => EditPokemonStatsDialog(pokemon: current),
    );
    if (updated == null || !context.mounted) return;
    context.read<CollectionBloc>().add(PokemonStatsUpdated(updated));
    if (context.mounted) Navigator.of(context).pop();
  }

  Future<void> _remove(BuildContext context, Pokemon current) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Remove Pokémon?'),
        content: Text(
          'Remove ${current.name} from your collection? This only affects your collection.',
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
    if (confirmed != true || !context.mounted) return;
    context.read<CollectionBloc>().add(PokemonRemoved(current.apiId));
    if (context.mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<CollectionBloc, CollectionState>(
      builder: (context, state) {
        final current = state.pokemon
            .where((p) => p.apiId == pokemon.apiId)
            .cast<Pokemon?>()
            .firstWhere((_) => true, orElse: () => null);
        if (current == null) {
          void tryPop() {
            if (!context.mounted) return;
            final route = ModalRoute.of(context);
            if (route?.isCurrent ?? false) {
              Navigator.of(context).pop();
            } else if (route != null && route.isActive) {
              WidgetsBinding.instance.addPostFrameCallback((_) => tryPop());
            }
          }

          WidgetsBinding.instance.addPostFrameCallback((_) => tryPop());
          return const SizedBox.shrink();
        }
        final stats = <(String, int)>[
          ('HP', current.hp),
          ('Attack', current.attack),
          ('Defense', current.defense),
          ('Special Attack', current.specialAttack),
          ('Special Defense', current.specialDefense),
          ('Speed', current.speed),
        ];
        final actionsDisabled = state.isSaving || state.needsReload;
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: 16 + MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: current.portraitUrl != null
                      ? Padding(
                          padding: const EdgeInsets.all(16),
                          child: Image.network(
                            current.portraitUrl!,
                            fit: BoxFit.contain,
                            errorBuilder: (_, _, _) => Icon(
                              Icons.catching_pokemon,
                              size: 80,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        )
                      : Icon(
                          Icons.catching_pokemon,
                          size: 80,
                          color: theme.colorScheme.primary,
                        ),
                ),
                const SizedBox(height: 16),
                Text(
                  current.name.toUpperCase(),
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Stats',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                for (final (label, value) in stats) ...[
                  _StatRow(label: label, value: value),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed:
                            actionsDisabled ? null : () => _edit(context, current),
                        icon: const Icon(Icons.edit_outlined),
                        label: const Text('Edit'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.tonalIcon(
                        onPressed: actionsDisabled
                            ? null
                            : () => _remove(context, current),
                        icon: const Icon(Icons.delete_outline),
                        label: const Text('Delete'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({required this.label, required this.value});

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final normalized = (value / 200).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              '$value',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: normalized),
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => LinearProgressIndicator(
              value: value,
              minHeight: 8,
              backgroundColor: theme.colorScheme.surfaceContainerHighest,
            ),
          ),
        ),
      ],
    );
  }
}
