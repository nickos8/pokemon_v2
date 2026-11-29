import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/collection_bloc.dart';
import 'detail_page.dart';

class CollectionPage extends StatelessWidget {
  const CollectionPage({super.key});

  static void open(BuildContext context) {
    context.read<CollectionBloc>().add(const CollectionStarted());
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const CollectionPage()));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('My Collection'),
      actions: [
        IconButton(
          tooltip: 'Reload collection',
          icon: const Icon(Icons.refresh),
          onPressed: () =>
              context.read<CollectionBloc>().add(const CollectionStarted()),
        ),
      ],
    ),
    body: BlocBuilder<CollectionBloc, CollectionState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        return Column(
          children: [
            if (state.message case final message?)
              Padding(padding: const EdgeInsets.all(16), child: Text(message)),
            Expanded(
              child: state.pokemon.isEmpty
                  ? const Center(
                      child: Text(
                        'No collected Pokémon yet. Search and collect one!',
                      ),
                    )
                  : ListView.builder(
                      itemCount: state.pokemon.length,
                      itemBuilder: (context, index) {
                        final pokemon = state.pokemon[index];
                        return ListTile(
                          title: Text('#${pokemon.apiId} ${pokemon.name}'),
                          subtitle: Text(
                            pokemon.types.join(' / ').toUpperCase(),
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => DetailPage(pokemon: pokemon),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    ),
  );
}
