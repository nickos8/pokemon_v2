# Pokémon Search

A Flutter learning project using feature-first Clean Architecture.

## Current feature

Submit an exact Pokémon name, such as `pikachu` or `charmander`, to search PokéAPI. Tap the result to open its artwork, types, and six base stats. Detail reuses the search result and does not fetch again.

Search trims spaces and ignores letter case. Typing alone does not search. Unknown names show “Pokémon not found.” Network and service errors show a separate retry message.

Press **Collect** on Detail to store that Pokémon in SQLite. Open **My Collection** using the app-bar collection icon. The collection survives app restarts, and collecting the same ID again does not overwrite it.

SQLite stores ID, name, types, six stats, and the portrait URL. It does not cache image files. Collection reads and writes never call PokéAPI.

Editing and deletion are planned but are not implemented yet.

## Run

Use Windows PowerShell with this machine's Windows Flutter SDK:

```powershell
flutter pub get
dart run build_runner build -d
flutter run -d emulator-5554
```

## Verify

```powershell
dart format lib test
flutter analyze
flutter test
```

Tests inject fake repositories or mock Dio. They never call the live API.

## Source map

- `lib/main.dart`: startup and the application widget.
- `lib/core/di/`: generated dependency injection using `get_it` and `injectable`; Dio configuration lives in `network_module.dart`.
- `lib/features/pokemon/domain/entities/pokemon.dart`: the Pokémon value displayed by the app.
- `lib/features/pokemon/domain/repositories/pokemon_repository.dart`: lookup contract and failure types.
- `lib/features/pokemon/domain/usecases/search_pokemon.dart`: normalizes the input and rejects blank searches.
- `lib/features/pokemon/data/models/pokemon_model.dart`: Freezed JSON DTOs and mapping to the domain entity.
- `lib/features/pokemon/data/datasources/pokemon_remote_data_source.dart`: Dio GET request to PokéAPI.
- `lib/features/pokemon/data/repositories/pokemon_repository_impl.dart`: maps API data and exceptions to domain results.
- `lib/features/pokemon/presentation/bloc/pokemon_bloc.dart`: search event, states, and request handling; ignores stale results.
- `lib/features/pokemon/presentation/pages/search_page.dart`: input, search states, and navigation.
- `lib/features/pokemon/presentation/pages/detail_page.dart`: renders an already-fetched Pokémon.
- `lib/features/pokemon/domain/repositories/collection_repository.dart`: local collection contract, independent of SQLite.
- `lib/features/pokemon/domain/usecases/collect_pokemon.dart`: interprets safe-add results as added or already collected.
- `lib/features/pokemon/domain/usecases/get_collection.dart`: reads saved Pokémon through the collection contract.
- `lib/features/pokemon/data/datasources/pokemon_database.dart`: opens `pokemon_collection.db`, schema version 1.
- `lib/features/pokemon/data/datasources/pokemon_local_data_source.dart`: atomic insertion and ordered reads.
- `lib/features/pokemon/data/models/pokemon_row.dart`: entity-to-SQLite-row mapping.
- `lib/features/pokemon/data/repositories/collection_repository_impl.dart`: converts storage exceptions into domain failures.
- `lib/features/pokemon/presentation/bloc/collection_bloc.dart`: processes collection load/save events and emits collection state.
- `lib/features/pokemon/presentation/pages/collection_page.dart`: displays locally saved entries.
- `lib/core/di/storage_module.dart`: awaits database opening before application startup.

Dependencies point inward: presentation and data depend on domain. Domain does not import either layer or Flutter. Use case registration lives in the DI module, keeping injectable out of domain.

Generated files (`*.freezed.dart`, `*.g.dart`, `*.config.dart`) must not be edited by hand.

## Study diagrams

- [Search control flow](docs/search-control-flow.md): Page, event, Bloc, use case, repository contract, API, DTO, state, and screen.
- [Collect/Add control flow](docs/collect-control-flow.md): domain safe-add contract, SQLite, duplicate handling, collection reload, and persistence.

Both diagrams visibly label DATA, DOMAIN, PRESENTATION, PAGE, BLOC, USE CASE, EVENT, and STATE. Dotted arrows show contracts, not extra runtime calls.

The older diagrams in `docs/search-flow.md` and `docs/search-full-cycle.md` describe the previous offline milestone. `docs/live-search-flow.md` describes the earlier API-only milestone, before collection and startup wiring changed.
