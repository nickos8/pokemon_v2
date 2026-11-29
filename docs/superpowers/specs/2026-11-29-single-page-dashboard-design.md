# Single-Page Dashboard Design

**Date:** 2026-11-29  
**Status:** Approved in chat (layout approved; detail auto-focus chosen as default)

## Goal

Make the app one interactive page with Search, Detail, and Collection widgets.

## Layout

```text
Pokédex (single page)
┌──────────────────────────────┐
│ Search widget                │
│ [name field] [Search]        │
│ result/error/loading         │
├──────────────────────────────┤
│ Detail widget (selected)     │  <- hidden until a Pokémon selected
│ portrait, stats, [Collect]   │
├──────────────────────────────┤
│ Collection widget            │
│ saved list, reload, empty    │
└──────────────────────────────┘
```

## Behavior

- `HomePage` becomes the single dashboard page; app home stays `HomePage`.
- Search widget uses existing `PokemonBloc`/`SearchPokemon`.
- Tapping a search result selects that Pokémon and shows Detail widget.
- Tapping a collection item selects that Pokémon and shows Detail widget; view scrolls/focuses Detail widget.
- Detail widget shows selected Pokémon and Collect button; Collect uses existing `CollectionBloc`.
- Collection widget shows existing `CollectionBloc` state and updates live.
- Save failure shows message; add/duplicate updates collection/message. No page navigation required for main flow.

## Non-goals

- No new domain/data behavior.
- No edit/delete.
- No responsive desktop redesign beyond normal Flutter layout.