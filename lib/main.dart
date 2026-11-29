import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'core/di/injection.dart';
import 'features/pokemon/domain/repositories/pokemon_repository.dart';
import 'features/pokemon/domain/usecases/search_pokemon.dart';
import 'features/pokemon/presentation/bloc/pokemon_bloc.dart';
import 'features/pokemon/presentation/pages/search_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key, this.repository});

  final PokemonRepository? repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => repository == null
            ? getIt<PokemonBloc>()
            : PokemonBloc(SearchPokemon(repository!)),
        child: const SearchPage(),
      ),
    );
  }
}
