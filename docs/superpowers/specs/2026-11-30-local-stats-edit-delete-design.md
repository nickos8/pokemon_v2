# Local Pokémon Stats Edit and Collection Delete

## Goal

Let users edit the six stats stored in their local collection and remove
Pokémon from that collection. Keep PokéAPI data unchanged.

## Behavior

- Show Edit and Remove actions only for Pokémon in My Collection.
- Edit these saved integer stats: HP, Attack, Defense, Special Attack,
  Special Defense, and Speed.
- Accept only whole numbers greater than or equal to zero.
- Keep `api_id`, official `name`, `types`, and `portrait_url` unchanged.
- Save stat changes to the local SQLite row. Do not call PokéAPI.
- Show a confirmation before removing an entry.
- Remove only the local `collected_pokemon` row. Do not call PokéAPI.
- Preserve edits when collecting the same API ID again; duplicate inserts
  already leave existing rows unchanged.
- Existing database schema already has all six stat columns. Do not change
  the schema version.
- Show success or failure feedback. Keep the existing list on write failure.
- Reload the collection after a successful mutation.

## Architecture

- Extend `CollectionRepository` with `updateStats(Pokemon)` and
  `remove(int apiId)`. Both return
  `Future<Either<CollectionFailure, bool>>`; `false` means no row matched.
- Add `UpdatePokemonStats` and `RemovePokemonFromCollection` use cases.
- Implement each operation in `PokemonLocalDataSource` and
  `CollectionRepositoryImpl`. Update SQL must write only the six stat
  columns. Delete SQL must match only `api_id`.
- Add collection Bloc events and serialize them with existing events.
- Add an edit form and confirmation dialog to collection-list actions.
- Keep API ID, official name, types, and artwork read-only in the form.

## File naming

- Rename search Bloc files to `search_bloc.dart`, `search_event.dart`, and
  `search_state.dart`; rename `PokemonBloc` to `SearchBloc`.
- Rename `pokemon_database.dart` to
  `pokemon_collection_database.dart`.
- Rename its functions to `openPokemonCollectionDatabase` and
  `createPokemonCollectionTables`.
- Add `collection_pokemon_tile.dart` for collection-only edit/remove actions.
- Name new use-case and form files after their exact actions.
- Update current imports, generated DI, README, and current flow docs.
- Leave historical milestone plans and diagrams unchanged.

## Out of scope

- Nicknames.
- Editing API ID, official name, types, or artwork.
- Any PokéAPI writes.
- Removing Pokémon from PokéAPI.
- Database schema migration.
