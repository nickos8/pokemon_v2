import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/pokemon.dart';
import '../../domain/repositories/pokemon_repository.dart';
import '../../domain/usecases/search_pokemon.dart';

class SearchSubmitted {
  const SearchSubmitted(this.name);
  final String name;
}

sealed class SearchState {
  const SearchState();
}

class SearchIdle extends SearchState {}

class SearchLoading extends SearchState {}

class SearchFound extends SearchState {
  SearchFound(this.pokemon);
  final Pokemon pokemon;
}

class SearchFailed extends SearchState {
  SearchFailed(this.reason);
  final SearchFailure reason;
}

@injectable
class PokemonBloc extends Bloc<SearchSubmitted, SearchState> {
  PokemonBloc(SearchPokemon search) : super(SearchIdle()) {
    int requestId = 0;
    on<SearchSubmitted>((event, emit) async {
      final id = ++requestId;
      emit(SearchLoading());
      final result = await search(event.name);
      if (emit.isDone || id != requestId) return;
      emit(result.fold(SearchFailed.new, SearchFound.new));
    });
  }
}
