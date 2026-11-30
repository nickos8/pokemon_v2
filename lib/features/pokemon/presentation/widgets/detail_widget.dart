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

    final theme = Theme.of(context);
    final stats = <(String, int)>[
      ('HP', selected.hp),
      ('Attack', selected.attack),
      ('Defense', selected.defense),
      ('Special Attack', selected.specialAttack),
      ('Special Defense', selected.specialDefense),
      ('Speed', selected.speed),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Pokémon Detail',
          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 220,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: selected.portraitUrl != null
                      ? Padding(
                          padding: const EdgeInsets.all(16),
                          child: Image.network(
                            selected.portraitUrl!,
                            fit: BoxFit.contain,
                            errorBuilder: (_, _, _) => Icon(
                              Icons.catching_pokemon,
                              size: 96,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        )
                      : Icon(
                          Icons.catching_pokemon,
                          size: 96,
                          color: theme.colorScheme.primary,
                        ),
                ),
                const SizedBox(height: 16),
                Text(
                  '#${selected.apiId} ${selected.name.toUpperCase()}',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final type in selected.types)
                      Chip(
                        label: Text(type.toUpperCase()),
                        visualDensity: VisualDensity.compact,
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Base stats',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                for (final (label, value) in stats) ...[
                  _StatBar(label: label, value: value),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 8),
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
                  builder: (context, state) => FilledButton.icon(
                    onPressed: state.isSaving
                        ? null
                        : () => context.read<CollectionBloc>().add(
                            PokemonCollected(selected),
                          ),
                    icon: state.isSaving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.add_circle_outline),
                    label: Text(state.isSaving ? 'Saving…' : 'Collect'),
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

class _StatBar extends StatelessWidget {
  const _StatBar({required this.label, required this.value});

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
          child: LinearProgressIndicator(
            value: normalized,
            minHeight: 8,
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
          ),
        ),
      ],
    );
  }
}
