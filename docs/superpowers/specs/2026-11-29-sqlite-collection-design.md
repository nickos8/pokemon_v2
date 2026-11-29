# SQLite collection design

The search contract remains unchanged. Add a domain collection contract implemented by SQLite, following the approved feature-first clean architecture.

## Behavior

- Detail offers Collect for the already-fetched Pokémon.
- Collection persists the ID, name, types, six stats, and optional portrait URL in `pokemon_collection.db`.
- A duplicate ID does not overwrite an existing row; report “Already in your collection.”
- A Collection page shows locally saved Pokémon without fetching PokéAPI.
- A successful save refreshes the collection. Save failures retain existing data and allow retry.
- Database opening failures show an explicit startup error, not an in-memory fallback.
- Schema version starts at 1. No favorites, edit, delete, or image-file caching in this milestone.

## Architecture

Use `CollectionRepository.addIfAbsent` and `getAll` in domain, implemented by `CollectionRepositoryImpl` in data. `CollectPokemon` maps atomic insert results into `added` or `alreadyCollected`; `GetCollection` reads the contract. `CollectionBloc` coordinates both actions. Pages send events and render states; neither pages nor domain import SQLite.

Use SQLite uniqueness on `api_id` for correctness during concurrent duplicate submissions. Types serialize as a JSON array. Collection entries load in ID order.

## Learning deliverables

Two separate top-down Mermaid diagrams in `docs/`: Search and Collect. Label each node with DATA, DOMAIN, or PRESENTATION, its role, and its file. Separate runtime calls from domain interfaces, explain the use cases, and show how results return to states and pages.
