import 'package:material_ui/material_ui.dart';

import '../../domain/entities/pokemon.dart';

class EditPokemonStatsDialog extends StatefulWidget {
  const EditPokemonStatsDialog({super.key, required this.pokemon});

  final Pokemon pokemon;

  @override
  State<EditPokemonStatsDialog> createState() => _EditPokemonStatsDialogState();
}

class _EditPokemonStatsDialogState extends State<EditPokemonStatsDialog> {
  final _formKey = GlobalKey<FormState>();
  late final Map<String, TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    final pokemon = widget.pokemon;
    _controllers = {
      for (final entry in {
        'HP': pokemon.hp,
        'Attack': pokemon.attack,
        'Defense': pokemon.defense,
        'Special Attack': pokemon.specialAttack,
        'Special Defense': pokemon.specialDefense,
        'Speed': pokemon.speed,
      }.entries)
        entry.key: TextEditingController(text: '${entry.value}'),
    };
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  String? _validateStat(String? input) {
    final text = input?.trim() ?? '';
    final value = int.tryParse(text);
    if (!RegExp(r'^[0-9]+$').hasMatch(text) || value == null || value < 0) {
      return 'Enter a whole number of zero or more.';
    }
    return null;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    int stat(String label) => int.parse(_controllers[label]!.text.trim());
    final pokemon = widget.pokemon;
    Navigator.of(context).pop(
      Pokemon(
        apiId: pokemon.apiId,
        name: pokemon.name,
        types: pokemon.types,
        portraitUrl: pokemon.portraitUrl,
        hp: stat('HP'),
        attack: stat('Attack'),
        defense: stat('Defense'),
        specialAttack: stat('Special Attack'),
        specialDefense: stat('Special Defense'),
        speed: stat('Speed'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pokemon = widget.pokemon;
    return AlertDialog(
      title: Text(
        'Edit stats',
        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
      ),
      content: SizedBox(
        width: 400,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                _PokemonHeader(pokemon: pokemon),
                const SizedBox(height: 8),
                Text(
                  'Changes affect only your collection.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                for (final entry in _controllers.entries)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _StatField(
                      label: entry.key,
                      controller: entry.value,
                      validator: _validateStat,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('Save changes')),
      ],
    );
  }
}

class _PokemonHeader extends StatelessWidget {
  const _PokemonHeader({required this.pokemon});

  final Pokemon pokemon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: pokemon.portraitUrl != null
                ? Padding(
                    padding: const EdgeInsets.all(8),
                    child: Image.network(
                      pokemon.portraitUrl!,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => Icon(
                        Icons.catching_pokemon,
                        size: 40,
                        color: colorScheme.primary,
                      ),
                    ),
                  )
                : Icon(
                    Icons.catching_pokemon,
                    size: 40,
                    color: colorScheme.primary,
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pokemon.name.toUpperCase(),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final type in pokemon.types)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          type.toUpperCase(),
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatField extends StatelessWidget {
  const _StatField({
    required this.label,
    required this.controller,
    required this.validator,
  });

  final String label;
  final TextEditingController controller;
  final String? Function(String?) validator;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            labelText: label,
            errorMaxLines: 3,
          ),
          keyboardType: TextInputType.number,
          validator: validator,
        ),
        const SizedBox(height: 6),
        AnimatedBuilder(
          animation: controller,
          builder: (context, _) {
            final value = int.tryParse(controller.text.trim()) ?? 0;
            final normalized = (value / 200).clamp(0.0, 1.0);
            return ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: normalized,
                minHeight: 6,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
              ),
            );
          },
        ),
      ],
    );
  }
}
