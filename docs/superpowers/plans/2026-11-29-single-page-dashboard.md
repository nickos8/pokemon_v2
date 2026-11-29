# Single-Page Dashboard Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Convert app into one interactive `HomePage` dashboard with Search, Detail, and Collection widgets.

**Architecture:** Keep existing blocs/usecases/repos. Make `HomePage` own selected-Pokémon UI state and compose extracted presentation widgets. Remove navigation-dependent SearchPage/DetailPage flow from main UX; keep or delete obsolete pages after tests migrate.

**Tech Stack:** Flutter, flutter_bloc, material_ui, existing clean-architecture Pokemon feature.

**Spec:** `docs/superpowers/specs/2026-11-29-single-page-dashboard-design.md`

## Global Constraints

- No domain/data changes.
- Reuse `PokemonBloc`, `CollectionBloc`, `SearchPokemon`, `CollectPokemon`, `GetCollection`.
- Keep clean architecture boundaries.
- Main flow works on one page: search, select, view detail, collect, see collection update.

## Review Focus

- **No selected Pokémon:** Detail widget hidden/placeholder, no crash.
- **Collection tap selects detail:** selects item and brings detail into view.
- **Collect failure:** error shown, no false added state.
- **Duplicate collect:** message shown, collection unchanged.
- **Old tests/navigation assumptions:** update tests to single-page flow.

---

### Task 1: Extract dashboard widgets

**Files:**
- Create: `lib/features/pokemon/presentation/widgets/search_widget.dart`
- Create: `lib/features/pokemon/presentation/widgets/detail_widget.dart`
- Create: `lib/features/pokemon/presentation/widgets/collection_widget.dart`
- Modify: `lib/features/pokemon/presentation/widgets/pokemon_list_tile.dart`
- Test: `test/collection_flow_test.dart` (update later), widget tests as needed

**Interfaces:**
- `SearchWidget({required ValueChanged<Pokemon> onSelected})` renders search field/button and uses `PokemonBloc`; calls `onSelected` when result tapped.
- `DetailWidget({required Pokemon? pokemon})` renders selected Pokémon and Collect button via `CollectionBloc`; hidden/placeholder when null.
- `CollectionWidget({required ValueChanged<Pokemon> onSelected})` renders `CollectionBloc` collection and calls `onSelected` on item tap.
- `PokemonListTile` supports optional `onTap`/callback or be wrapped; avoid forcing navigation.

- [ ] **Step 1: Write failing widget tests for widget contracts**

Add tests that pump widgets with fake blocs/repos and verify callbacks/no-navigation behavior.

- [ ] **Step 2: Run tests to verify RED**

Run targeted widget tests. Expected FAIL because widgets/files missing.

- [ ] **Step 3: Implement widgets**

Extract UI from old pages into widgets. `PokemonListTile` should take `onTap` (default can still navigate? prefer explicit callback for dashboard reuse).

- [ ] **Step 4: Run tests to verify GREEN**

Run targeted tests. Expected PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/pokemon/presentation/widgets test
git commit -m "refactor: extract dashboard widgets"
```

### Task 2: Compose single-page HomePage

**Files:**
- Modify: `lib/features/pokemon/presentation/pages/home_page.dart`
- Modify: `lib/main.dart` (only if needed)
- Modify: `test/collection_flow_test.dart`
- Modify: `test/search_test.dart`
- Modify: `test/detail_flow_test.dart`
- Delete or retire: `lib/features/pokemon/presentation/pages/search_page.dart`, `lib/features/pokemon/presentation/pages/detail_page.dart` if unused

**Interfaces:**
- `HomePage` owns `Pokemon? selectedPokemon` and `ScrollController`/detail key for auto-focus.
- Search and collection widgets set selected Pokémon; detail widget renders it.

- [ ] **Step 1: Write failing tests for single-page flow**

Update tests:
- search on home, tap result, detail widget appears on same page.
- collect from detail widget updates collection widget on same page.
- collection item tap shows detail widget.

- [ ] **Step 2: Run tests to verify RED**

Run targeted tests. Expected FAIL on old navigation expectations.

- [ ] **Step 3: Implement HomePage composition**

Compose Search/Detail/Collection widgets in one scroll view. On selection, set state and scroll to detail key.

- [ ] **Step 4: Remove obsolete page navigation**

Delete unused SearchPage/DetailPage if no references remain. Update imports.

- [ ] **Step 5: Run full verification**

Run: `powershell.exe -NoProfile -Command 'dart format lib test; flutter analyze; if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }; flutter test --reporter expanded *> single-page-final.log; Get-Content single-page-final.log -Tail 15; exit $LASTEXITCODE'`

- [ ] **Step 6: Commit**

```bash
git add -u
git commit -m "feat: convert app to single-page dashboard"
```