# Collection Grid + Stats Sheet Design

**Date:** 2026-12-01  
**Status:** Approved in chat  
**Branch base:** `origin/design/impeccable-ui-pass`

## Goal

Make the collection UI cleaner and more professional by showing only Pokémon photo and name in a grid. Move stats and actions into a bottom sheet opened by tapping a card. Remove `#apiId` from UI display globally; keep `apiId` in data/model/logic.

## Decisions

- Target codebase: `origin/design/impeccable-ui-pass` collection UI.
- Collection layout: 2-column grid.
- Collection card: photo + plain name only.
- Tap target: whole card.
- Tap action: open bottom sheet.
- Bottom sheet content: photo, plain name, stats, Edit, Delete.
- Edit/Delete: reuse existing `CollectionBloc` edit/remove flows and existing edit dialog/remove confirmation where practical.
- Search/collect flow: keep existing `DetailWidget` behavior unchanged.
- `#apiId` removal: visual/display only, global across Pokémon name displays.

## Approaches

### A — Dedicated collection stats sheet (Chosen)

Create a collection-specific bottom sheet/widget for stats and Edit/Delete. Keep `DetailWidget` for search/collect.

- **Pros:** Clear separation; avoids coupling search collect flow with collection management; lower regression risk.
- **Cons:** One additional widget.

### B — Reuse `DetailWidget` with modes

Add mode/params to `DetailWidget` for collection actions.

- **Pros:** Fewer widgets.
- **Cons:** Conditional complexity; search and collection behaviors become coupled.

**Chosen:** A, because collection and search details now have different actions and responsibilities.

## Planned Changes

- **Collection card:** Replace `CollectionPokemonTile` with a simple grid card (portrait + plain name). Whole card tappable.
- **Collection layout:** Update `CollectionWidget` to render cards in a `GridView`.
- **Collection stats sheet:** Add a dedicated collection bottom sheet/widget showing portrait, plain name, stats, Edit, Delete. Wire Edit to existing stats edit flow; wire Delete to existing remove flow.
- **Home wiring:** `HomePage` collection tap opens new collection sheet; search selection continues to open existing `DetailWidget`.
- **Global `#apiId` display removal:** Update UI display strings in:
  - `lib/features/pokemon/presentation/widgets/collection_pokemon_tile.dart` (or replacement)
  - `lib/features/pokemon/presentation/widgets/collection_widget.dart`
  - `lib/features/pokemon/presentation/widgets/detail_widget.dart`
  - `lib/features/pokemon/presentation/widgets/edit_pokemon_stats_dialog.dart`
  - `lib/features/pokemon/presentation/widgets/pokemon_list_tile.dart`

## Verification

- Run relevant Flutter static checks/tests for touched areas.
- Manual emulator check:
  - Collection shows 2-column grid with photo + name only.
  - Tapping anywhere on card opens bottom sheet.
  - Bottom sheet shows photo, plain name, stats, Edit, Delete.
  - Edit updates stats; Delete removes Pokémon; sheet/state behaves correctly.
  - Search flow still opens `DetailWidget` and collect works.
  - No `#apiId` visible in UI; data/model IDs remain unchanged.

## Out of Scope

- New domain/data model changes.
- Changing collection persistence behavior beyond existing edit/remove flows.
- Redesigning search flow.
