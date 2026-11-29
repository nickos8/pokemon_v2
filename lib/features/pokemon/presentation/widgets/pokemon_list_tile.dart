import 'package:material_ui/material_ui.dart';

import '../../domain/entities/pokemon.dart';

class PokemonListTile extends StatelessWidget {
  const PokemonListTile({
    super.key,
    required this.pokemon,
    required this.subtitle,
    required this.onTap,
  });

  final Pokemon pokemon;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('#${pokemon.apiId} ${pokemon.name}'),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
