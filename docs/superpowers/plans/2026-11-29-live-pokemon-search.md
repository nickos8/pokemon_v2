# Live Pokémon Search Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace the offline repository with exact-name PokéAPI search and open a detail page from the returned Pokémon.

**Architecture:** Keep `presentation → domain ← data`. Data maps Dio and JSON failures into domain failures; presentation receives only domain results. Generated DI wires production objects at startup.

**Tech Stack:** Flutter, flutter_bloc, Dio, dartz, Freezed/json_serializable, get_it/injectable, build_runner, mocktail.

**Spec:** `docs/superpowers/specs/2026-11-29-live-pokemon-search-design.md`

## Global Constraints

- Search only on submission.
- No network calls in tests.
- Domain imports no Flutter, Dio, data, or presentation code.
- Generated files are never hand-edited.

## Review Focus

- HTTP 404 must map to `notFound`, not a generic error.
- Non-404 Dio failures must map to `serviceUnavailable`.
- Missing or reordered stats must map by stat name.
- Blank input must skip the repository.
- Detail must reuse the search entity without a second request.

---

### Task 1: Rich Pokémon domain model

**Files:**
- Modify: `lib/features/pokemon/domain/entities/pokemon.dart`
- Modify: `test/search_test.dart`

**Interfaces:**
- Produces: immutable `Pokemon` with ID, name, types, six stats, and portrait URL.

- [ ] Add a failing equality and field-preservation test.
- [ ] Run the focused test and confirm failure.
- [ ] Implement the entity with Equatable.
- [ ] Run the full suite and commit.

### Task 2: DTO and live repository

**Files:**
- Create: `lib/features/pokemon/data/models/pokemon_model.dart`
- Create: `lib/features/pokemon/data/datasources/pokemon_remote_data_source.dart`
- Create: `lib/features/pokemon/data/repositories/pokemon_repository_impl.dart`
- Modify: `lib/features/pokemon/domain/repositories/pokemon_repository.dart`
- Test: `test/features/pokemon/data/pokemon_model_test.dart`
- Test: `test/features/pokemon/data/pokemon_repository_impl_test.dart`

**Interfaces:**
- Consumes: `Pokemon`.
- Produces: `PokemonRemoteDataSource.findByName(String)` and `PokemonRepositoryImpl.findByName(String)`.

- [ ] Write failing tests for complete JSON mapping, stat order independence, 404, and service failure.
- [ ] Run them and confirm missing implementation failures.
- [ ] Implement minimal DTO, data source, repository, and error mapping.
- [ ] Generate code, run the full suite, and commit.

### Task 3: Generated dependency injection

**Files:**
- Create: `lib/core/di/injection.dart`
- Create: `lib/core/di/network_module.dart`
- Modify: `lib/main.dart`
- Delete: `lib/features/pokemon/data/repositories/demo_pokemon_repository.dart`

**Interfaces:**
- Consumes: production repository and Bloc constructors.
- Produces: `configureDependencies()` and `getIt<PokemonBloc>()`.

- [ ] Add a test that injects a fake repository through `MainApp`, preserving isolated widget tests.
- [ ] Run it and confirm failure.
- [ ] Add injectable annotations and production wiring without service-location in tests.
- [ ] Generate config, run the full suite, and commit.

### Task 4: Search result and Detail page

**Files:**
- Create: `lib/features/pokemon/presentation/pages/detail_page.dart`
- Modify: `lib/features/pokemon/presentation/pages/search_page.dart`
- Test: `test/features/pokemon/presentation/detail_page_test.dart`
- Modify: `test/search_test.dart`

**Interfaces:**
- Consumes: `SearchFound.pokemon`.
- Produces: tappable result and `DetailPage(pokemon: Pokemon)`.

- [ ] Write failing tests for result navigation and all detail fields.
- [ ] Run them and confirm failure.
- [ ] Implement navigation and Detail with no repository dependency.
- [ ] Run analyze and the full suite, then commit.
