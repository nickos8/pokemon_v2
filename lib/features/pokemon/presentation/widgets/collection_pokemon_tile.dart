import 'package:material_ui/material_ui.dart';

import '../../domain/entities/pokemon.dart';

class CollectionPokemonTile extends StatelessWidget {
  const CollectionPokemonTile({
    super.key,
    required this.pokemon,
    required this.onTap,
  });

  final Pokemon pokemon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: pokemon.portraitUrl != null
                      ? Padding(
                          padding: const EdgeInsets.all(12),
                          child: Image.network(
                            pokemon.portraitUrl!,
                            fit: BoxFit.contain,
                            errorBuilder: (_, _, _) => Icon(
                              Icons.catching_pokemon,
                              color: theme.colorScheme.primary,
                              size: 40,
                            ),
                          ),
                        )
                      : Icon(
                          Icons.catching_pokemon,
                          color: theme.colorScheme.primary,
                          size: 40,
                        ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                pokemon.name,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
