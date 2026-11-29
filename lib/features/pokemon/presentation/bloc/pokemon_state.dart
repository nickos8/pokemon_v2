part of 'pokemon_bloc.dart';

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
