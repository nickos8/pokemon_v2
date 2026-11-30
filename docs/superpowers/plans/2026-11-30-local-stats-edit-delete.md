# Local Pokémon Stats Edit and Collection Delete Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add local stat editing and collection-only removal without changing PokéAPI data.

**Architecture:** Clarify existing search and database file names, then add domain use cases and collection repository methods. Persist only the six stat columns or delete by API ID in SQLite. Coordinate mutations through `CollectionBloc` and expose actions only in My Collection.

**Tech Stack:** Flutter, flutter_bloc, dartz, sqflite, sqflite_common_ffi tests.

**Spec:** `docs/superpowers/specs/2026-11-30-local-stats-edit-delete-design.md`

## Global Constraints

- Edit only HP, Attack, Defense, Special Attack, Special Defense, and Speed.
- Accept only whole numbers greater than or equal to zero.
- Keep `api_id`, official `name`, `types`, and `portrait_url` unchanged.
- Save stat changes to the local SQLite row. Do not call PokéAPI.
- Remove only the local `collected_pokemon` row. Do not call PokéAPI.
- Existing database schema already has all six stat columns. Do not change the schema version.
- Reload the collection after a successful mutation.
- Name search files `search_bloc.dart`, `search_event.dart`, and `search_state.dart`; name the class `SearchBloc`.
- Name the local database file `pokemon_collection_database.dart`.
- Keep historical milestone plans and diagrams unchanged.

## Review Focus

- Search behavior must remain unchanged after file/class renames; test in Task 1.
- An update must preserve API ID, official name, types, and artwork; test in Task 3.
- Negative, blank, or non-integer input must not be saved; test in Task 5.
- Missing IDs must not report successful update or removal; test in Task 3.
- Storage failures must not report success or discard the displayed list; test in Tasks 3–5.
- Collecting a duplicate ID must not overwrite edited stats; test in Task 3.
- Editing and removing must not trigger PokéAPI requests; test in Task 5.

---

### Task 1: Make existing file names clear

**Files:**
- Rename: `lib/features/pokemon/presentation/bloc/pokemon_bloc.dart` to `lib/features/pokemon/presentation/bloc/search_bloc.dart`
- Rename: `lib/features/pokemon/presentation/bloc/pokemon_event.dart` to `lib/features/pokemon/presentation/bloc/search_event.dart`
- Rename: `lib/features/pokemon/presentation/bloc/pokemon_state.dart` to `lib/features/pokemon/presentation/bloc/search_state.dart`
- Rename: `PokemonBloc` to `SearchBloc`
- Rename: `lib/features/pokemon/data/datasources/pokemon_database.dart` to `lib/features/pokemon/data/datasources/pokemon_collection_database.dart`
- Rename: `openPokemonDatabase` to `openPokemonCollectionDatabase`
- Rename: `createPokemonTables` to `createPokemonCollectionTables`
- Modify: `lib/main.dart`, `lib/features/pokemon/presentation/widgets/search_widget.dart`
- Modify: `lib/core/di/storage_module.dart`
- Modify: `test/features/pokemon/domain/search_pokemon_test.dart`
- Modify: `test/features/pokemon/data/collection_repository_test.dart`
- Regenerate: `lib/core/di/injection.config.dart`

- [x] **Step 1: Run existing rename-sensitive tests**

Run: `flutter test test/features/pokemon/domain/search_pokemon_test.dart test/features/pokemon/data/collection_repository_test.dart`
Expected: PASS before renaming.

- [x] **Step 2: Rename files, types, and live references**

Update imports and `part` declarations. Rename the Bloc class and database
functions exactly as listed. Leave historical plans and diagrams untouched.

- [x] **Step 3: Regenerate dependency injection**

Run: `dart run build_runner build -d`
Expected: generated DI imports and registers `SearchBloc`.

- [x] **Step 4: Re-run rename-sensitive tests**

Run: `flutter test test/features/pokemon/domain/search_pokemon_test.dart test/features/pokemon/data/collection_repository_test.dart`
Expected: PASS with new paths and names.

### Task 2: Domain mutations and test fake

**Files:**
- Modify: `lib/features/pokemon/domain/repositories/collection_repository.dart`
- Create: `lib/features/pokemon/domain/usecases/update_pokemon_stats.dart`
- Create: `lib/features/pokemon/domain/usecases/remove_pokemon_from_collection.dart`
- Modify: `test/fakes/fake_collection_repository.dart`
- Create: `test/features/pokemon/domain/collection_mutations_test.dart`

**Interfaces:**
- Produces: `updateStats(Pokemon) -> Future<Either<CollectionFailure, bool>>`
- Produces: `remove(int apiId) -> Future<Either<CollectionFailure, bool>>`
- Produces: `UpdatePokemonStats.call(Pokemon) -> Future<Either<CollectionFailure, bool>>`
- Produces: `RemovePokemonFromCollection.call(int) -> Future<Either<CollectionFailure, bool>>`
- `false` means no collection row matched. Repository failures remain `Left`.

- [x] **Step 1: Write failing use-case tests**

Test that `UpdatePokemonStats` forwards the supplied Pokémon and returns
the repository result. Test that `RemovePokemonFromCollection` forwards
the API ID. For both, assert repository failures pass through unchanged.

- [x] **Step 2: Run tests and confirm the expected failure**

Run: `flutter test test/features/pokemon/domain/collection_mutations_test.dart`
Expected: FAIL because mutation use cases and repository methods do not exist.

- [x] **Step 3: Add repository methods and mutation use cases**

Implement the exact signatures above. Extend the fake repository with
successful update/removal behavior and independent failure flags.

- [x] **Step 4: Run domain mutation tests**

Run: `flutter test test/features/pokemon/domain/collection_mutations_test.dart`
Expected: PASS.

### Task 3: SQLite update and removal

**Files:**
- Modify: `lib/features/pokemon/data/datasources/pokemon_local_data_source.dart`
- Modify: `lib/features/pokemon/data/repositories/collection_repository_impl.dart`
- Modify: `test/features/pokemon/data/collection_repository_test.dart`
- Use: `lib/features/pokemon/data/datasources/pokemon_collection_database.dart`

**Interfaces:**
- Consumes: Task 2 repository methods and use cases.
- Produces: `PokemonLocalDataSource.updateStats(Pokemon) -> Future<bool>`.
- Produces: `PokemonLocalDataSource.remove(int apiId) -> Future<bool>`.
- SQL update changes only `hp`, `attack`, `defense`, `special_attack`,
  `special_defense`, and `speed`.
- SQL delete matches only `api_id`.

- [x] **Step 1: Add failing SQLite integration tests**

Test updated stats round-trip while API ID, name, types, and portrait URL
stay unchanged. Test that removing one ID preserves other rows. Test `false`
for missing IDs, storage failures, persistence after reopen, and duplicate
collection preserving edited stats.

- [x] **Step 2: Run the focused tests and confirm failure**

Run: `flutter test test/features/pokemon/data/collection_repository_test.dart`
Expected: FAIL because update and removal methods do not exist.

- [x] **Step 3: Implement SQLite mutations**

Use `Database.update` with only six stat columns and
`where: 'api_id = ?'`. Use `Database.delete` with the same ID predicate.
Map database exceptions to `CollectionFailure.storageUnavailable`.
Do not edit schema version or `PokemonRow` identity fields.

- [x] **Step 4: Run collection repository tests**

Run: `flutter test test/features/pokemon/data/collection_repository_test.dart`
Expected: PASS, including duplicate preservation and reopen persistence.

### Task 4: Collection Bloc mutation handling

**Files:**
- Modify: `lib/features/pokemon/presentation/bloc/collection_event.dart`
- Modify: `lib/features/pokemon/presentation/bloc/collection_bloc.dart`
- Modify: `lib/main.dart`
- Modify: `test/features/pokemon/presentation/collection_bloc_test.dart`
- Modify: `test/fakes/fake_collection_repository.dart`

**Interfaces:**
- Produces: `PokemonStatsUpdated(Pokemon pokemon)` event.
- Produces: `PokemonRemoved(int apiId)` event.
- `CollectionBloc` receives `UpdatePokemonStats` and
  `RemovePokemonFromCollection` alongside existing use cases.
- Reuse `isSaving` while either mutation runs.
- Successful mutation reloads the list. Failure retains the current list.

- [x] **Step 1: Write failing Bloc tests**

Test successful edit refreshes the list with new stats and unchanged
identity fields. Test successful removal drops only the selected entry.
Test write and reload failures retain current state and show accurate
messages. Test a missing row never reports success.

- [x] **Step 2: Run Bloc tests and confirm failure**

Run: `flutter test test/features/pokemon/presentation/collection_bloc_test.dart`
Expected: FAIL because mutation events and dependencies do not exist.

- [x] **Step 3: Add serialized mutation handling**

Handle both events in the existing serialized collection event queue.
Use these messages:
- `Stats updated.`
- `Removed from your collection.`
- `Unable to update stats. Please try again.`
- `Unable to remove Pokémon. Please try again.`
- `Pokémon is no longer in your collection.`
- `Stats updated, but unable to reload collection. Tap Reload to retry.`
- `Removed, but unable to reload collection. Tap Reload to retry.`

On a successful write followed by failed reload, say the write succeeded
and tell the user to tap Reload. Do not report a failed write.

- [x] **Step 4: Wire use cases into `MainApp`**

Construct both use cases from the existing `collectionRepository` and pass
them to `CollectionBloc`. Keep `MainApp` repository injection explicit.

- [x] **Step 5: Run Bloc tests**

Run: `flutter test test/features/pokemon/presentation/collection_bloc_test.dart`
Expected: PASS.

### Task 5: Collection edit and delete UI

**Files:**
- Modify: `lib/features/pokemon/presentation/widgets/collection_widget.dart`
- Create: `lib/features/pokemon/presentation/widgets/collection_pokemon_tile.dart`
- Create: `lib/features/pokemon/presentation/widgets/edit_pokemon_stats_dialog.dart`
- Modify: `test/collection_flow_test.dart`

**Interfaces:**
- Collection tiles expose Edit stats and Remove actions.
- `PokemonListTile` remains a search-result tile without collection actions.
- Search-result tiles do not expose collection actions.
- The edit form receives a `Pokemon` and returns a copy with edited stats.
- The form does not offer editable API ID, name, types, or artwork fields.

- [x] **Step 1: Write failing widget tests**

Test form prefill, editing all six stats, invalid values, and successful
save. Test that official identity fields remain unchanged. Test delete
confirmation cancel and confirm behavior. Test failure feedback and verify
search results have no edit/delete actions. Assert mutations do not increase
the fake catalog's PokéAPI lookup count.

- [x] **Step 2: Run widget tests and confirm failure**

Run: `flutter test test/collection_flow_test.dart`
Expected: FAIL because collection actions and edit form do not exist.

- [x] **Step 3: Add collection-only actions and stat form**

Add `collection_pokemon_tile.dart` with per-row edit and remove controls
in My Collection. Use a scrollable dialog with six integer fields, prefilled
from the selected Pokémon.
Reject blank, negative, and non-integer values. Keep identity fields
read-only. Dispatch `PokemonStatsUpdated` on valid save.

- [x] **Step 4: Add confirmed local removal and feedback**

Ask for confirmation before dispatching `PokemonRemoved`. Cancel must not
dispatch. Use title `Remove Pokémon?`, buttons `Cancel` and `Remove`, and
state that removal affects only this collection. Show Bloc messages for
edits and removals without duplicating
Collect messages already handled by `DetailWidget`.

- [x] **Step 5: Run collection flow widget tests**

Run: `flutter test test/collection_flow_test.dart`
Expected: PASS.

### Task 6: Update learning docs and verify the feature

**Files:**
- Modify: `README.md`
- Modify: `docs/collect-control-flow.md`
- Modify: `docs/search-control-flow.md`

- [x] **Step 1: Document local edit and remove behavior**

Explain that stat edits and removal affect only SQLite. Update the current
top-down ASCII collection flow and source map. Use new search and database
names in current docs. Keep diagrams non-Mermaid and lines at or below
55 characters.

- [x] **Step 2: Check formatting and documentation width**

Run: `dart format lib test`
Run a script that checks README diagram lines do not exceed 55 characters.
Expected: formatter reports no pending changes; width check passes.

- [x] **Step 3: Run analyzer and all tests**

Run: `flutter analyze`
Expected: `No issues found!`

Run: `flutter test`
Expected: all tests pass.

## Final review correction

The independent reviewer found that a successful stat update followed by a
failed reload left old values available for another edit. Added regression
coverage for the resulting lost-update sequence.

`CollectionState.needsReload` now records a committed write with an
unsuccessful refresh. The collection disables editing and the Bloc rejects
stat-update events until a successful read. Failed reads and writes preserve
this protection.

## Verification record

- `dart run build_runner build -d`: generated DI imports/registers `SearchBloc`.
- `flutter analyze`: no issues found.
- `dart format --output=none --set-exit-if-changed lib test`: 46 files, 0 changes.
- `flutter test --reporter expanded`: 65 tests passed.
- Four stale-edit regressions failed before the final correction and passed afterward.
- Current README diagrams contain no Mermaid and use aligned frames at 55 characters.
- Changes remain uncommitted in `feature/live-pokemon-search` for integration review.
