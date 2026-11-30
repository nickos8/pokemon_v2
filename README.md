# Pokémon Search

A Flutter learning project using feature-first Clean Architecture.

## Current app flow

App opens to one dashboard: **Pokédex Home**. It contains Search and My Collection cards. Search uses exact Pokémon names. Tapping a search result or saved Pokémon opens its details in a bottom sheet. Collecting saves the selected Pokémon to SQLite; a successful add or duplicate closes the sheet and refreshes the collection.

Search trims spaces and ignores letter case. Typing alone does not search. Unknown names show “Pokémon not found.” Network and service errors show a separate retry message.

SQLite stores ID, name, types, six stats, and portrait URL. It does not cache image files. Collection reads and writes do not call PokéAPI.

### Edit stats or remove a collected Pokémon

1. In **My Collection**, tap the pencil beside a saved Pokémon.
2. Edit HP, Attack, Defense, Special Attack, Special Defense, or Speed.
   Enter whole numbers greater than or equal to zero, then tap **Save changes**.
3. To delete a local entry, tap its trash icon and confirm **Remove**.
   **Cancel** keeps the entry.

Only stats can change. API ID, official name, types, and artwork stay the
same. There are no nicknames. Search still returns official PokéAPI stats;
opening an entry from My Collection shows its locally saved stats.
Collecting the same ID again preserves local edits. Removing and collecting
it again creates a fresh entry from the Pokémon you collect.

Edits and removals persist in `pokemon_collection.db` on the device.
The existing six stat columns are reused; database schema version remains 1.
Operation feedback appears above the collection list. A failed write keeps
the current list. If a write succeeds but reloading fails, the message says
so; tap **Reload collection** to read the saved result.
Stat editing stays disabled until that reload succeeds. This prevents a
form based on old displayed values from overwriting a successful edit.

## Start here: follow the code

**Search:**

```text
SearchWidget
  -> SearchSubmitted
  -> SearchBloc
  -> SearchPokemon use case
  -> PokemonRepository contract
  -> PokemonRepositoryImpl
  -> PokemonRemoteDataSource
  -> PokéAPI
  -> PokemonModel.fromJson() -> Pokemon entity
  -> SearchFound / SearchFailed state
  -> SearchWidget renders result or error
  -> HomePage opens DetailWidget bottom sheet
```

**Collect:**

```text
DetailWidget Collect button
  -> PokemonCollected event
  -> CollectionBloc
  -> CollectPokemon use case
  -> CollectionRepository contract
  -> CollectionRepositoryImpl
  -> PokemonLocalDataSource
  -> PokemonRow mapping
  -> SQLite collected_pokemon table
  -> GetCollection reloads rows
  -> CollectionState updates CollectionWidget
```

The repository contracts live in Domain. The implementations live in Data. A contract is not an extra runtime lookup; the call runs the injected implementation.

## Source map

- `lib/main.dart`: opens dependencies and starts `HomePage` with both Blocs.
- `lib/features/pokemon/presentation/pages/home_page.dart`: dashboard and detail bottom sheet.
- `lib/features/pokemon/presentation/widgets/search_widget.dart`: search input, result, and error states.
- `lib/features/pokemon/presentation/widgets/detail_widget.dart`: selected Pokémon details and Collect button.
- `lib/features/pokemon/presentation/widgets/collection_widget.dart`: saved list, reload, edit/remove dialogs, and operation feedback.
- `lib/features/pokemon/presentation/widgets/collection_pokemon_tile.dart`: a saved Pokémon row with Edit stats and Remove actions.
- `lib/features/pokemon/presentation/widgets/edit_pokemon_stats_dialog.dart`: six prefilled fields, input validation, and Save/Cancel.
- `lib/features/pokemon/presentation/widgets/pokemon_list_tile.dart`: search-result row that opens details.
- `lib/features/pokemon/presentation/bloc/search_bloc.dart`: `SearchBloc` handles search requests.
- `lib/features/pokemon/presentation/bloc/search_event.dart`: `SearchSubmitted` input event.
- `lib/features/pokemon/presentation/bloc/search_state.dart`: search idle/loading/found/failed states.
- `lib/features/pokemon/presentation/bloc/collection_bloc.dart`: serialized collection load, collect, update, and remove handling.
- `lib/features/pokemon/presentation/bloc/collection_event.dart`: collection event types.
- `lib/features/pokemon/presentation/bloc/collection_state.dart`: collection list, progress flags, `needsReload` protection, and message.
- `lib/features/pokemon/domain/`: `Pokemon` entity, repository contracts, and use cases.
- `lib/features/pokemon/domain/usecases/update_pokemon_stats.dart`: validates nonnegative stats and requests a local update.
- `lib/features/pokemon/domain/usecases/remove_pokemon_from_collection.dart`: requests removal of one local entry by API ID.
- `lib/features/pokemon/data/models/pokemon_model.dart`: API DTOs and JSON-to-entity mapping.
- `lib/features/pokemon/data/models/pokemon_row.dart`: SQLite row-to-entity mapping.
- `lib/features/pokemon/data/datasources/pokemon_remote_data_source.dart`: PokéAPI request.
- `lib/features/pokemon/data/datasources/pokemon_local_data_source.dart`: SQLite inserts, reads, stat-only updates, and deletes by ID.
- `lib/features/pokemon/data/datasources/pokemon_collection_database.dart`: opens `pokemon_collection.db` and creates the collection table. This Dart file defines the schema; records live in the device's database file.
- `lib/features/pokemon/data/repositories/`: implementations that map data and failures to domain results.
- `lib/core/di/`: dependency injection, Dio, and asynchronous SQLite startup.

## Generated files

`pokemon_model.freezed.dart` contains generated immutable-model helpers. `pokemon_model.g.dart` contains generated JSON conversion code. `injection.config.dart` contains generated dependency registrations. Do not edit generated files manually.

Regenerate after changing annotated models or DI registrations:

```powershell
dart run build_runner build -d
```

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

UI tests inject fake repositories; remote tests mock Dio. Collection
repository tests use real SQLite, including close/reopen persistence.
Tests do not call the live API.

## Process flow diagrams

These top-down diagrams show the current dashboard flow.
Detailed explanations: [Search](docs/search-control-flow.md) ·
[Collect, Edit, and Remove](docs/collect-control-flow.md).

### Search Pokémon

```text
+-----------------------------------------------------+
| PRESENTATION - SEARCH INPUT                         |
| SearchWidget submits exact name                     |
|             |                                       |
|             v                                       |
| SearchSubmitted(name) event                         |
|             |                                       |
|             v                                       |
| SearchBloc emits SearchLoading                      |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| DOMAIN - NORMALIZE AND BRANCH                       |
| SearchPokemon trims + lowercases name               |
|             |                                       |
|             v                                       |
| Decision: blank after trimming?                     |
| ├─ Yes -> Left(emptyName); skip network             |
| └─ No  -> call findByName(cleanName)                |
|         Contract: PokemonRepository                 |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| DATA - REQUEST (NO BRANCH ONLY)                     |
| PokemonRepositoryImpl                               |
|   -> PokemonRemoteDataSource                        |
|   -> Dio GET /pokemon/{name}                        |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| EXTERNAL - POKÉAPI                                  |
| Returns JSON or HTTP/network error                  |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| DATA - RESPONSE BRANCHES                            |
| ├─ Success -> PokemonModel.fromJson()               |
| |             -> toEntity() -> Right(Pokemon)       |
| ├─ HTTP 404 -> Left(notFound)                       |
| └─ Other request/parse -> serviceUnavailable        |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| DOMAIN - RETURN                                     |
| SearchPokemon returns Either<Failure, Pokemon>      |
| Blank-name Left joins here without calling DATA     |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| PRESENTATION - RESULT                               |
| SearchBloc ignores stale request IDs                |
| ├─ Right -> SearchFound -> show result              |
| |          Tap -> DetailWidget bottom sheet         |
| └─ Left -> SearchFailed -> show error               |
+-----------------------------------------------------+
```

### Add/Collect Pokémon

```text
+-----------------------------------------------------+
| PRESENTATION - COLLECT INPUT                        |
| DetailWidget: user taps Collect                     |
| PokemonCollected(pokemon) event                     |
| CollectionBloc emits isSaving=true                  |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| DOMAIN - SAFE ADD CONTRACT                          |
| CollectPokemon use case                             |
| Call CollectionRepository.addIfAbsent(pokemon)      |
| Contract returns Either<Failure, bool>              |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| DATA - SQLITE WRITE BRANCHES                        |
| CollectionRepositoryImpl                            |
|   -> PokemonLocalDataSource transaction             |
|   -> PokemonRow.toMap() -> SQLite insert            |
|   -> collected_pokemon; api_id PRIMARY KEY          |
| ├─ New row -> Right(true)                           |
| ├─ Duplicate -> ignored -> Right(false)             |
| └─ DB error -> Left(storageUnavailable)             |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| DOMAIN - INTERPRET RESULT                           |
| CollectPokemon maps repository result               |
| ├─ Right(true)  -> CollectResult.added              |
| ├─ Right(false) -> alreadyCollected                 |
| └─ Left(failure) -> pass through                    |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| PRESENTATION - SAVE RESULT BRANCHES                 |
| CollectionBloc handles result                       |
| ├─ Left -> keep list; show save error               |
| |         detail sheet stays open                   |
| └─ Right -> call GetCollection use case             |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| DOMAIN + DATA - RELOAD COLLECTION                   |
| GetCollection -> repository.getAll()                |
| SQLite SELECT -> PokemonRow.fromMap()               |
| -> List<Pokemon>                                    |
| ├─ Right -> refreshed CollectionState               |
| └─ Left  -> keep old list; reload error             |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| PRESENTATION - UPDATED UI                           |
| Right list -> CollectionWidget refreshes            |
| Add/duplicate -> SnackBar; close detail sheet       |
| Reload error -> keep list; sheet stays open         |
+-----------------------------------------------------+
```

### Edit saved stats

Only an entry in My Collection can enter this flow.
`Left` is failure; `Right` contains a result.
If a write succeeds but reloading fails, editing remains
disabled until a successful collection read.

```text
+-----------------------------------------------------+
| PRESENTATION - COLLECTION INPUT                     |
| CollectionPokemonTile: tap Edit stats               |
|                       |                             |
|                       v                             |
| EditPokemonStatsDialog: six prefilled fields        |
| Cancel -> close form; STOP                          |
| Save -> validate whole numbers >= 0                 |
| Invalid -> show field errors; stay in form          |
| Valid -> close form; PokemonStatsUpdated(pokemon)   |
|                       |                             |
|                       v                             |
| CollectionBloc: queue event; isSaving=true          |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| DOMAIN - VALIDATE AND REQUEST UPDATE                |
| UpdatePokemonStats: reject negative values          |
| Invalid -> Left(invalidStats); skip DATA            |
| Valid -> CollectionRepository.updateStats(pokemon)  |
| Contract dispatches to injected implementation      |
+-----------------------------------------------------+
                           | valid only
                           v
+-----------------------------------------------------+
| DATA - STAT-ONLY WRITE                              |
| CollectionRepositoryImpl.updateStats                |
|                       |                             |
|                       v                             |
| PokemonLocalDataSource.updateStats                  |
| UPDATE collected_pokemon WHERE api_id = ?           |
| Set only the six stat columns                       |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| EXTERNAL - LOCAL SQLITE FILE                        |
| pokemon_collection.db                               |
| Returns affected-row count or storage error         |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| DATA / DOMAIN - RETURN RESULT                       |
| One row -> Right(true)                              |
| No row  -> Right(false); entry is missing           |
| Exception -> Left(storageUnavailable)               |
| UpdatePokemonStats returns result to Bloc           |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| PRESENTATION - UPDATE RESULT                        |
| Left -> show error; keep list; isSaving=false; STOP |
| false -> show missing-entry message; STOP           |
| true -> reload through GetCollection                |
+-----------------------------------------------------+
                           | true only
                           v
+-----------------------------------------------------+
| DOMAIN / DATA - READ SAVED COLLECTION               |
| GetCollection -> CollectionRepository.getAll        |
| -> CollectionRepositoryImpl -> local SELECT         |
| -> PokemonRow.fromMap -> List<Pokemon>              |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| PRESENTATION - COLLECTION OUTPUT                    |
| Read success -> list refreshed; Stats updated.      |
| Read failure -> old list; saved-but-reload error    |
| CollectionWidget shows message; isSaving=false      |
| Reload button retries reading saved stats           |
+-----------------------------------------------------+
```

### Remove from collection

Removal deletes the local entry. The Pokémon remains
available from PokéAPI.
Failed reloads also disable editing until a successful read.

```text
+-----------------------------------------------------+
| PRESENTATION - CONFIRM REMOVAL                      |
| CollectionPokemonTile: tap Remove                   |
|                       |                             |
|                       v                             |
| CollectionWidget: Remove Pokemon? dialog            |
| Cancel -> close dialog; STOP                        |
| Confirm -> PokemonRemoved(apiId) event              |
|                       |                             |
|                       v                             |
| CollectionBloc: queue event; isSaving=true          |
+-----------------------------------------------------+
                           | confirmed only
                           v
+-----------------------------------------------------+
| DOMAIN - REQUEST LOCAL REMOVAL                      |
| RemovePokemonFromCollection(apiId)                  |
| -> CollectionRepository.remove(apiId)               |
| Contract dispatches to injected implementation      |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| DATA - DELETE ONE ENTRY                             |
| CollectionRepositoryImpl.remove                     |
|                       |                             |
|                       v                             |
| PokemonLocalDataSource.remove                       |
| DELETE FROM collected_pokemon WHERE api_id = ?      |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| EXTERNAL - LOCAL SQLITE FILE                        |
| pokemon_collection.db                               |
| Returns affected-row count or storage error         |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| DATA / DOMAIN - RETURN RESULT                       |
| One row -> Right(true)                              |
| No row  -> Right(false); entry is missing           |
| Exception -> Left(storageUnavailable)               |
| RemovePokemonFromCollection returns to Bloc         |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| PRESENTATION - REMOVE RESULT                        |
| Left -> show error; keep list; isSaving=false; STOP |
| false -> show missing-entry message; STOP           |
| true -> reload through GetCollection                |
+-----------------------------------------------------+
                           | true only
                           v
+-----------------------------------------------------+
| DOMAIN / DATA - READ REMAINING COLLECTION           |
| GetCollection -> CollectionRepository.getAll        |
| -> CollectionRepositoryImpl -> local SELECT         |
| -> PokemonRow.fromMap -> List<Pokemon>              |
+-----------------------------------------------------+
                           |
                           v
+-----------------------------------------------------+
| PRESENTATION - COLLECTION OUTPUT                    |
| Read success -> list refreshed; removal notice      |
| Last entry removed -> empty-collection prompt       |
| Read failure -> old list; removed-but-reload error  |
| CollectionWidget shows message; isSaving=false      |
| Reload button retries reading the collection        |
+-----------------------------------------------------+
```

Older diagrams describe earlier milestones and may name pages removed by the
dashboard refactor. See the warning at the top of each historical diagram.
