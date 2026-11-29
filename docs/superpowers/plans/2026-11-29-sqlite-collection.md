# SQLite Collection Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Collect API Pokémon into SQLite and show a persistent collection with two educational control-flow diagrams.

**Architecture:** Keep `presentation → domain ← data` and both repository interfaces. A separate CollectionBloc owns collection state so search state cannot erase saved entries. DI opens SQLite before starting the app.

**Tech Stack:** Flutter, flutter_bloc, dartz, get_it/injectable, sqflite/path, sqflite_common_ffi tests.

**Spec:** `docs/superpowers/specs/2026-11-29-sqlite-collection-design.md`

## Global Constraints

- No API writes and no additional HTTP request on Collect.
- No SQLite imports in domain or presentation.
- No in-memory fallback in production.
- No network or global DI in widget tests.
- No merge or remote push without approval.

## Review Focus

- Duplicate or concurrent inserts must not overwrite a saved Pokémon.
- Closed/unavailable database must return a failure, not false success.
- Rows must round-trip types, all stats, and null portraits.
- Collection state must retain previously loaded rows on failure.
- Saved entries must survive database close and reopen.

---

### Task 1: SQLite boundary and domain actions

**Files:** Create `lib/features/pokemon/domain/repositories/collection_repository.dart`, `domain/usecases/collect_pokemon.dart`, `domain/usecases/get_collection.dart`, `data/datasources/pokemon_database.dart`, `data/datasources/pokemon_local_data_source.dart`, `data/models/pokemon_row.dart`, `data/repositories/collection_repository_impl.dart` under the feature. Tests: `test/features/pokemon/data/collection_repository_test.dart`, `test/features/pokemon/domain/collection_usecases_test.dart`.

**Interfaces:**
- `CollectionRepository.addIfAbsent(Pokemon) -> Future<Either<CollectionFailure, bool>>`
- `CollectionRepository.getAll() -> Future<Either<CollectionFailure, List<Pokemon>>>`
- `CollectPokemon.call(Pokemon) -> Future<Either<CollectionFailure, CollectResult>>`
- `GetCollection.call() -> Future<Either<CollectionFailure, List<Pokemon>>>`
- `openPokemonDatabase() -> Future<Database>`; `PokemonLocalDataSource(Database)`; `PokemonRow.toMap(Pokemon)` / `fromMap(Map<String,Object?>)`.

- [ ] Write tests for insert/read, duplicate preservation, concurrent duplicate requests, null portrait, reopen persistence, and closed-database failure.
- [ ] Run `flutter test test/features/pokemon/data/collection_repository_test.dart` and confirm failure before implementation.
- [ ] Implement table version 1 with ID primary key, JSON types, required stats, and nullable portrait. Use an atomic conflict-ignore insert.
- [ ] Test `CollectPokemon` maps true to `added`, false to `alreadyCollected`, and preserves failures; implement both use cases.
- [ ] Run full tests; commit scoped files.

### Task 2: Collection Bloc, UI, and startup

**Files:** Create `presentation/bloc/collection_bloc.dart`, `presentation/pages/collection_page.dart`, `lib/core/di/storage_module.dart`; modify `main.dart`, `injection.dart`, `detail_page.dart`, `search_page.dart`; update existing tests with injected fake collection repository.

**Interfaces:** `CollectionStarted`, `PokemonCollected(Pokemon)` events; immutable `CollectionState` contains list, loading/saving flags, and optional message. `CollectionBloc(CollectPokemon, GetCollection)`. `MainApp` receives the two domain repositories explicitly and provides search/collection Blocs above navigation.

- [ ] Write failing widget tests for collect→collection, duplicate notice, failed save retry, and no extra API lookup.
- [ ] Write Bloc tests for load, save, duplicate, and failure retaining previously loaded entries.
- [ ] Implement detail Collect button, app-bar Collection navigation, and local Collection page. Share one app-level CollectionBloc across routes.
- [ ] Add async `@preResolve` database initialization and explicit startup error. Regenerate DI with `dart run build_runner build`.
- [ ] Run `flutter analyze` and `flutter test`; commit scoped files.

### Task 3: Diagrams and Android persistence verification

**Files:** `docs/search-control-flow.md`, `docs/collect-control-flow.md`, `README.md`, `docs/sqlite-collection-checkpoint.md`.

- [ ] Document actual runtime flow, domain contract vs implementation, named events/states/use cases, validation and failure branches.
- [ ] Run `dart format lib test`, `flutter analyze`, `flutter test`; all must pass.
- [ ] Install on emulator, search a Pokémon, collect, inspect Collection, force-stop and restart without clearing app data, and verify the row remains.
- [ ] Review whole change; fix important findings with regression tests. Record verification evidence and remaining limits; commit without pushing or merging.
