# Collection: collect, edit stats, and remove

This diagram follows the current dashboard and SQLite collection.
Paths begin at `lib/features/pokemon/` unless shown in full.

- Layer labels identify PRESENTATION, DOMAIN, and DATA.
- The ASCII diagram is top-down and line-wrapped for terminal reading.
- Contract references are dependencies, not extra runtime calls.

The current top-down ASCII diagrams are in the README:
[Collect](../README.md#addcollect-pokémon),
[Edit stats](../README.md#edit-saved-stats), and
[Remove](../README.md#remove-from-collection).

## Domain summary

`CollectPokemon` receives the already-fetched `Pokemon` entity. It calls
`CollectionRepository.addIfAbsent`; it does not call PokéAPI. The interface
is a contract. Dependency injection supplies `CollectionRepositoryImpl` as
the runtime implementation.

SQLite's `api_id` primary key prevents duplicate rows. The data source uses
an insert conflict rule and reports whether it inserted a row. The use case
maps that Boolean to `added` or `alreadyCollected`. A database failure stays
a domain failure.

After either a successful insert or a duplicate, `CollectionBloc` calls
`GetCollection` to reload the authoritative list. `CollectionWidget` renders
the new state. The detail bottom sheet shows a result message and closes on
add/duplicate; it stays open after a save or reload error.

## Editing local stats

1. `presentation/widgets/collection_pokemon_tile.dart` exposes Edit stats.
2. `presentation/widgets/collection_widget.dart` opens
   `edit_pokemon_stats_dialog.dart` with the saved Pokémon.
3. The dialog validates six nonnegative whole numbers. Cancel returns
   nothing. Valid Save returns a Pokémon with new stats and identical ID,
   official name, types, and portrait URL.
4. `PokemonStatsUpdated` in `presentation/bloc/collection_event.dart`
   carries the value to `CollectionBloc`.
5. `domain/usecases/update_pokemon_stats.dart` validates nonnegative stats
   again and calls the domain `CollectionRepository.updateStats` contract.
6. `data/repositories/collection_repository_impl.dart` delegates to
   `data/datasources/pokemon_local_data_source.dart`.
7. The local data source updates only `hp`, `attack`, `defense`,
   `special_attack`, `special_defense`, and `speed`, using `api_id = ?`.
8. One affected row returns `Right(true)`; no matching row returns
   `Right(false)`. A storage exception becomes `Left(storageUnavailable)`.
9. The Bloc reloads through `GetCollection` after a successful update.
   `CollectionWidget` shows the result message and refreshed list.

## Removing from My Collection

`CollectionPokemonTile` exposes Remove. `CollectionWidget` asks for
confirmation. Cancel performs no write; confirming dispatches
`PokemonRemoved(apiId)`.

`CollectionBloc` calls `RemovePokemonFromCollection` from
`domain/usecases/remove_pokemon_from_collection.dart`. The use case calls
`CollectionRepository.remove`. Its data implementation deletes exactly the
row matching `api_id`. The Boolean and storage failure meanings match the
update operation. Success reloads the list; removing the last entry shows
the empty-collection prompt.

## Shared state and error handling

All collection events run in one queue, including reads, collect, updates,
and removals. `isSaving` is true during writes and the following reload.
Collection edit/remove controls are disabled while that work runs.

Failed writes keep the currently displayed list. Missing IDs show that the
Pokémon is no longer in the collection. Successful writes followed by failed
reads show a saved/removed-but-unable-to-reload message; use **Reload
collection** to read the actual saved data. Edit/remove feedback appears
inline in My Collection.

If a write succeeds but the read fails, `CollectionState.needsReload` marks
the displayed list as stale. Edit controls stay disabled, and the Bloc
rejects stat-update events until a successful collection read clears the
flag. Failed loads and failed writes preserve the flag. This prevents an
edit form based on old values from undoing a committed stat change.

## Database and official data

`data/datasources/pokemon_collection_database.dart` opens
`pokemon_collection.db` with schema version 1. All six stat columns already
exist; this feature requires no migration. The database contains records
inside the device/emulator's app storage, not inside the Dart source file.

API ID, official name, types, and artwork are preserved by stat-only SQL.
No nickname is stored. Updates and removals do not call PokéAPI. Searching
still retrieves official stats. Duplicate Collect preserves local edits.
Removing an entry allows a later Collect to insert that Pokémon again.
