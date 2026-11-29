import 'package:material_ui/material_ui.dart';

import '../../domain/entities/pokemon.dart';
import '../pages/detail_page.dart';

class PokemonListTile extends StatelessWidget {
  const PokemonListTile({
    super.key,
    required this.pokemon,
    required this.subtitle,
  });

  final Pokemon pokemon;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('#${pokemon.apiId} ${pokemon.name}'),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => DetailPage(pokemon: pokemon)),
      ),
    );
  }
}
