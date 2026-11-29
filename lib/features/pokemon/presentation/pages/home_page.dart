import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/pokemon.dart';
import '../bloc/collection_bloc.dart';
import '../widgets/collection_widget.dart';
import '../widgets/detail_widget.dart';
import '../widgets/search_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Pokemon? selectedPokemon;
  final detailKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    context.read<CollectionBloc>().add(const CollectionStarted());
  }

  void _selectPokemon(Pokemon pokemon) {
    setState(() => selectedPokemon = pokemon);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = detailKey.currentContext;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          alignment: 0.1,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokédex Home')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SearchWidget(onSelected: _selectPokemon),
          const SizedBox(height: 24),
          KeyedSubtree(
            key: detailKey,
            child: DetailWidget(pokemon: selectedPokemon),
          ),
          if (selectedPokemon != null) const SizedBox(height: 24),
          CollectionWidget(onSelected: _selectPokemon),
        ],
      ),
    );
  }
}
