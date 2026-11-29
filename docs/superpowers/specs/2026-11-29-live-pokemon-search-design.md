# Live Pokémon Search Design

## Intent

Replace the offline Pikachu fixture with exact-name PokéAPI search while preserving the existing feature-first clean architecture. A successful result opens a detail page using the returned entity without a second request.

## Behavior

- Search only after button or keyboard submission.
- Trim and lowercase names before lookup.
- `GET https://pokeapi.co/api/v2/pokemon/{name}` supplies ID, name, types, six base stats, and official artwork URL.
- HTTP 404 becomes `SearchFailure.notFound`.
- Other network, server, parsing, and timeout failures become `SearchFailure.serviceUnavailable`.
- Blank input stays `SearchFailure.emptyName` and never reaches data.
- A successful search displays a tappable result. Tapping opens Detail with the same `Pokemon`.

## Architecture

- `domain` owns `Pokemon`, `PokemonRepository`, failure types, and `SearchPokemon`.
- `data` owns Dio, JSON DTO mapping, and `PokemonRepositoryImpl`.
- `presentation` owns Bloc states, Search page, and Detail page.
- `get_it` plus `injectable` generates composition wiring.
- Unit and widget tests never call the network or `getIt`.

## Non-goals

No autocomplete, SQLite, collect, edit, delete, pagination, or second detail request in this milestone.
