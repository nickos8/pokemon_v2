# Edit Stats Dialog UI Enhancement

**Date:** 2026-12-01  
**Status:** Approved  
**Scope:** Small UI/UX polish

## Intent

Edit stats dialog feels plain. Make it feel polished and game-card-like while keeping current behavior.

## Approach

Option 1 (picked): restyle `EditPokemonStatsDialog` in place. Keep `AlertDialog` + `Form` + same labels/validation/save behavior. No flow change.

Alternatives considered:
- Bottom-sheet editor: better mobile space, but bigger refactor and keyboard/test risk.
- Color-only restyle: safest, but still plain.

## Design

- **Header:** rounded portrait box (image or pokeball icon), uppercase bold name, type chips, muted helper "Changes affect only your collection."
- **Stats:** keep 6 `TextFormField`s with same labels (`HP`, `Attack`, `Defense`, `Special Attack`, `Special Defense`, `Speed`) and same validator. Add compact row styling and small live preview bar under each field (preview clamps 0..200; saved value remains any whole number >= 0).
- **Layout:** single-column scrollable content; narrow-phone keyboard-safe. Keep dialog width 400.
- **Actions:** `Cancel` and `FilledButton` `Save changes` unchanged.
- **Theme:** existing `colorScheme`/surface tokens, rounded corners, no new deps.

## Files

- `lib/features/pokemon/presentation/widgets/edit_pokemon_stats_dialog.dart`
- Tests only if needed: `test/collection_flow_test.dart`

## Verification

```bash
flutter test test/collection_flow_test.dart test/detail_flow_test.dart test/search_test.dart
```
