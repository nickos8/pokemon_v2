import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'features/pokemon/data/repositories/demo_pokemon_repository.dart';
import 'features/pokemon/domain/usecases/search_pokemon.dart';
import 'features/pokemon/presentation/bloc/pokemon_bloc.dart';
import 'features/pokemon/presentation/pages/search_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) =>
            PokemonBloc(const SearchPokemon(DemoPokemonRepository())),
        child: const SearchPage(),
      ),
    );
  }
}
