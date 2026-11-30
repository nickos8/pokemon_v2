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
    final pokemon = widget.pokemon;
    return AlertDialog(
      title: const Text('Edit stats'),
      content: SizedBox(
        width: 400,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('#${pokemon.apiId} ${pokemon.name.toUpperCase()}'),
                Text(pokemon.types.join(' / ').toUpperCase()),
                const SizedBox(height: 8),
                const Text('Changes affect only your collection.'),
                const SizedBox(height: 16),
                for (final entry in _controllers.entries)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: TextFormField(
                      controller: entry.value,
                      decoration: InputDecoration(
                        labelText: entry.key,
                        errorMaxLines: 3,
                      ),
                      keyboardType: TextInputType.number,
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
