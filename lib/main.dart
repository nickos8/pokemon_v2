import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'core/di/injection.dart';
import 'core/theme/app_theme.dart';
import 'features/pokemon/domain/repositories/pokemon_repository.dart';
import 'features/pokemon/domain/repositories/collection_repository.dart';
import 'features/pokemon/domain/usecases/collect_pokemon.dart';
import 'features/pokemon/domain/usecases/get_collection.dart';
import 'features/pokemon/domain/usecases/remove_pokemon_from_collection.dart';
import 'features/pokemon/domain/usecases/search_pokemon.dart';
import 'features/pokemon/domain/usecases/update_pokemon_stats.dart';
import 'features/pokemon/presentation/bloc/search_bloc.dart';
import 'features/pokemon/presentation/bloc/collection_bloc.dart';
import 'features/pokemon/presentation/pages/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await configureDependencies();
    runApp(
      MainApp(
        repository: getIt<PokemonRepository>(),
        collectionRepository: getIt<CollectionRepository>(),
      ),
    );
  } catch (_) {
    runApp(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text(
              'Unable to open local collection storage. Restart the app to try again.',
            ),
          ),
        ),
      ),
    );
  }
}

class MainApp extends StatelessWidget {
  const MainApp({
    super.key,
    required this.repository,
    required this.collectionRepository,
  });

  final PokemonRepository repository;
  final CollectionRepository collectionRepository;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SearchBloc(SearchPokemon(repository))),
        BlocProvider(
          create: (_) => CollectionBloc(
            CollectPokemon(collectionRepository),
            GetCollection(collectionRepository),
            UpdatePokemonStats(collectionRepository),
            RemovePokemonFromCollection(collectionRepository),
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        home: const HomePage(),
      ),
    );
  }
}
