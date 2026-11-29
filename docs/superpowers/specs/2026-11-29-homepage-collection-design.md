# Homepage with Collection and Collect Module

**Date:** 2026-11-29  
**Status:** Approved in chat

## Goal

Make a real home page. Home shows the saved Pokémon collection and a Collect Pokémon module.

## Approved Design

- `main.dart` home becomes `HomePage`.
- `HomePage` shows:
  - a **Collect Pokémon** module/card that opens `SearchPage`
  - **My Collection** section backed by existing `CollectionBloc`
- `SearchPage` keeps current flow: search -> detail -> collect.
- `DetailPage` keeps collect behavior.
- `PokemonListTile` is reused for collection items on home.
- Home replaces `CollectionPage` as the main collection view. Search/Detail collection icons navigate back to home.

## Non-goals

- No new domain/data logic.
- No edit/delete collection.
- No new search or collection repository behavior.