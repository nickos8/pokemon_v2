import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/pokemon.dart';
import '../../domain/repositories/pokemon_repository.dart';
import '../../domain/usecases/search_pokemon.dart';

part 'search_event.dart';
part 'search_state.dart';

@injectable
class SearchBloc extends Bloc<SearchSubmitted, SearchState> {
  SearchBloc(SearchPokemon search) : super(SearchIdle()) {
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
