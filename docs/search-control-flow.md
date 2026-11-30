# Search: current execution and data flow

This diagram follows the current dashboard widgets. Paths begin at
`lib/features/pokemon/` unless a full path is shown.

- Layer labels identify PRESENTATION, DOMAIN, DATA, and EXTERNAL.
- The ASCII diagram is top-down and line-wrapped for terminal reading.
- Contract references are dependencies, not extra runtime calls.

The current ASCII Search diagram is in the README under **Process flow diagrams**.

## Domain summary

`SearchPokemon` normalizes and validates the input, then calls the
`PokemonRepository` contract. At runtime, dependency injection supplies
`PokemonRepositoryImpl`; the interface is not another lookup step.

The repository asks the remote data source for a `PokemonModel`. The model
parses API JSON and maps it to the `Pokemon` domain entity. The repository
returns success or a domain failure. `SearchBloc` turns that result into a
state, and `SearchWidget` renders it.

Search does not save a Pokémon. Tapping a result passes the same `Pokemon`
entity to `HomePage`, which opens `DetailWidget` in a bottom sheet.
See [Collect/Add flow](collect-control-flow.md) for local persistence.

Search files are `presentation/bloc/search_bloc.dart`, `search_event.dart`,
and `search_state.dart`. The event/state files use `part of`, so consumers
import only `search_bloc.dart`.

Searching still returns official PokéAPI stats. Local edits in My Collection
do not change a search result or its API data.
