# Collection Grid + Stats Sheet Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make the collection UI a photo+name grid that opens a bottom sheet for stats/Edit/Delete, and remove `#apiId` from Pokémon name displays across the UI.

**Architecture:** Keep the existing Flutter feature structure and `CollectionBloc` flows. Replace the collection list tile with a simple grid card and add a dedicated collection stats bottom sheet widget for collection management; keep `DetailWidget` for search/collect. Update UI display strings only for the global `#apiId` removal.

**Tech Stack:** Flutter, Dart, flutter_bloc, material_ui widgets, flutter_test.

**Spec:** `docs/superpowers/specs/2026-12-01-collection-grid-stats-sheet-design.md`

## Global Constraints

- Target branch base: `origin/design/impeccable-ui-pass`; work on `design/collection-grid-stats-sheet`.
- Remove `#apiId`/`#25` visually only; keep `apiId` in entities, models, repositories, database, bloc events/state, and logic.
- Collection card shows photo + plain name only; whole card tappable; tapping opens bottom sheet.
- Bottom sheet shows photo, plain name, stats, Edit, Delete.
- Use Approach A: dedicated collection stats sheet; keep `DetailWidget` for search/collect flow unchanged in behavior.
- Reuse existing `CollectionBloc` events/flows: `PokemonStatsUpdated`, `PokemonRemoved`, existing edit dialog and remove confirmation patterns where practical.
- Do not add new dependencies or change persistence/domain behavior.

## Review Focus

- **Plain name display after ID removal:** tapping/selecting/searching still works when UI shows `pikachu`/`Pikachu` without `#25`; tests and widgets must not depend on removed `#id` text.
- **Collection actions moved off card:** Edit/Delete are no longer on grid cards; bottom sheet must expose them and handle save/remove outcomes without stale state.
- **Search detail regression:** search result tap still opens existing `DetailWidget` collect flow; no collection-only Edit/Delete leaks into search.
- **Small-screen bottom sheet usability:** stats/edit/delete content remains reachable on narrow phone sizes and with keyboard/insets where dialogs appear.
- **Empty/loading/error collection states:** grid refactor preserves empty message, reload, load failure, needs-reload, and save/remove feedback.

---

## File Structure

- Modify: `lib/features/pokemon/presentation/widgets/collection_pokemon_tile.dart` — replace current stat-heavy list tile with simple tappable grid card (photo + plain name).
- Modify: `lib/features/pokemon/presentation/widgets/collection_widget.dart` — render collection as 2-column `GridView`; open collection stats sheet on card tap; keep status banners/empty/loading behavior.
- Create: `lib/features/pokemon/presentation/widgets/collection_stats_sheet.dart` — dedicated bottom sheet showing photo, plain name, stats, Edit, Delete; wires to existing collection bloc/dialog/confirm flows.
- Modify: `lib/features/pokemon/presentation/pages/home_page.dart` — keep search selection using `DetailWidget`; collection selection uses collection stats sheet path.
- Modify: `lib/features/pokemon/presentation/widgets/detail_widget.dart` — remove visual `#apiId` prefix only.
- Modify: `lib/features/pokemon/presentation/widgets/edit_pokemon_stats_dialog.dart` — remove visual `#apiId` prefix only.
- Modify: `lib/features/pokemon/presentation/widgets/pokemon_list_tile.dart` — remove visual `#apiId` prefix only.
- Modify tests: `test/collection_flow_test.dart`, `test/detail_flow_test.dart`, `test/search_test.dart` — align expectations with new UI.

### Task 1: Remove visual `#apiId` prefixes globally

**Files:**
- Modify: `lib/features/pokemon/presentation/widgets/pokemon_list_tile.dart`
- Modify: `lib/features/pokemon/presentation/widgets/detail_widget.dart`
- Modify: `lib/features/pokemon/presentation/widgets/edit_pokemon_stats_dialog.dart`
- Modify: `lib/features/pokemon/presentation/widgets/collection_widget.dart`
- Modify: `lib/features/pokemon/presentation/widgets/collection_pokemon_tile.dart`
- Test: `test/search_test.dart`
- Test: `test/detail_flow_test.dart`
- Test: `test/collection_flow_test.dart`

**Interfaces:**
- Consumes: existing `Pokemon.apiId`/`name` fields; existing widget test helpers.
- Produces: UI displays plain Pokémon names (no `#<apiId>` prefix) in search tile, detail, edit dialog, collection remove confirmation, and collection tile.

- [ ] **Step 1: Update failing tests for plain-name display**

```dart
// test/search_test.dart
expect(find.text('pikachu'), findsOneWidget);

// test/detail_flow_test.dart
await tester.tap(find.text('pikachu'));
expect(find.text('PIKACHU'), findsOneWidget); // or existing detail casing without #25

// test/collection_flow_test.dart (representative updates)
expect(find.text('pikachu'), findsWidgets);
expect(find.text('PIKACHU'), findsOneWidget);
expect(find.text('bulbasaur'), findsOneWidget);
```

- [ ] **Step 2: Run focused tests to verify failure**

Run: `flutter test test/search_test.dart test/detail_flow_test.dart`  
Expected: FAIL because UI still renders `#25 pikachu` / `#25 PIKACHU`.

- [ ] **Step 3: Remove visual ID prefixes in UI strings**

Implement minimal display-string changes:
- `pokemon_list_tile.dart`: show `pokemon.name`.
- `detail_widget.dart`: show `selected.name.toUpperCase()` (no `#${selected.apiId}`).
- `edit_pokemon_stats_dialog.dart`: show `pokemon.name.toUpperCase()`.
- `collection_widget.dart`: remove confirmation text `#${pokemon.apiId}` prefix.
- `collection_pokemon_tile.dart`: show plain `pokemon.name`.

- [ ] **Step 4: Run focused tests to verify pass**

Run: `flutter test test/search_test.dart test/detail_flow_test.dart`  
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/pokemon/presentation/widgets/pokemon_list_tile.dart lib/features/pokemon/presentation/widgets/detail_widget.dart lib/features/pokemon/presentation/widgets/edit_pokemon_stats_dialog.dart lib/features/pokemon/presentation/widgets/collection_widget.dart lib/features/pokemon/presentation/widgets/collection_pokemon_tile.dart test/search_test.dart test/detail_flow_test.dart test/collection_flow_test.dart
git commit -m "fix: remove pokemon id prefix from ui displays"
```

### Task 2: Convert collection to photo+name grid cards

**Files:**
- Modify: `lib/features/pokemon/presentation/widgets/collection_pokemon_tile.dart`
- Modify: `lib/features/pokemon/presentation/widgets/collection_widget.dart`
- Test: `test/collection_flow_test.dart`

**Interfaces:**
- Consumes: `CollectionState.pokemon`, existing `CollectionBloc` loading/saving/message/needsReload behavior.
- Produces: `CollectionWidget` renders a 2-column grid of tappable cards with photo + plain name only; no inline stats/edit/remove controls on cards.

- [ ] **Step 1: Write failing widget tests for grid card content**

```dart
// test/collection_flow_test.dart
await showCollection(tester, collection, FakePokemonRepository());
expect(find.byType(GridView), findsOneWidget);
expect(find.text('pikachu'), findsOneWidget);
expect(find.text('ELECTRIC'), findsNothing);
expect(find.byTooltip('Edit stats for pikachu'), findsNothing);
expect(find.byTooltip('Remove pikachu'), findsNothing);
expect(find.text('HP'), findsNothing); // stat chips not on card
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/collection_flow_test.dart --plain-name "Collection starts empty and offers a retry when loading fails"` (or smallest affected test before broader run)  
Expected: FAIL because collection currently renders list tiles with stats/actions.

- [ ] **Step 3: Implement simple grid card and grid layout**

Implement:
- `collection_pokemon_tile.dart`: simple card with image/placeholder, plain name, `onTap` on whole card; remove types/stat cells/edit/remove buttons.
- `collection_widget.dart`: replace vertical tile mapping with `GridView.builder` or `GridView.count` (2 columns), preserving loading, banners, empty state, and reload control. Keep `onSelected` callback for now.

- [ ] **Step 4: Run focused collection tests**

Run: `flutter test test/collection_flow_test.dart`  
Expected: FAIL on tests that still expect old edit/remove-on-card behavior; PASS for grid/empty/loading cases adjusted in Step 1.

- [ ] **Step 5: Commit**

```bash
git add lib/features/pokemon/presentation/widgets/collection_pokemon_tile.dart lib/features/pokemon/presentation/widgets/collection_widget.dart test/collection_flow_test.dart
git commit -m "feat: show collection as photo name grid"
```

### Task 3: Add collection stats bottom sheet with Edit/Delete

**Files:**
- Create: `lib/features/pokemon/presentation/widgets/collection_stats_sheet.dart`
- Modify: `lib/features/pokemon/presentation/widgets/collection_widget.dart`
- Modify: `lib/features/pokemon/presentation/pages/home_page.dart`
- Test: `test/collection_flow_test.dart`

**Interfaces:**
- Consumes: `Pokemon` entity; `CollectionBloc` events `PokemonStatsUpdated`, `PokemonRemoved`; `CollectionState.isSaving`, `needsReload`, `message`; existing `EditPokemonStatsDialog`.
- Produces: `CollectionStatsSheet` (or equivalent) bottom sheet UI with portrait, plain name, stats, Edit, Delete. Collection card tap opens this sheet; search flow still opens `DetailWidget`.

- [ ] **Step 1: Write failing tests for bottom-sheet stats/actions**

```dart
// test/collection_flow_test.dart
await tester.tap(find.text('pikachu'));
await tester.pumpAndSettle();
expect(find.byType(BottomSheet), findsOneWidget);
expect(find.text('HP'), findsWidgets);
expect(find.text('35'), findsWidgets);
expect(find.widgetWithText(FilledButton, 'Edit'), findsOneWidget); // or IconButton tooltip/text chosen in implementation
expect(find.widgetWithText(FilledButton, 'Delete'), findsOneWidget);

await tester.tap(find.widgetWithText(FilledButton, 'Edit'));
await tester.pumpAndSettle();
expect(find.byType(AlertDialog), findsOneWidget);
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/collection_flow_test.dart --plain-name "edit prefills and saves all six stats without a catalog lookup"`  
Expected: FAIL because edit/remove controls are no longer on card and sheet does not exist.

- [ ] **Step 3: Implement collection stats sheet and wiring**

Implement:
- `collection_stats_sheet.dart`: bottom sheet with photo, plain name, stats, Edit/Delete actions. Edit opens `EditPokemonStatsDialog` then dispatches `PokemonStatsUpdated`. Delete confirms then dispatches `PokemonRemoved`. Respect `isSaving`/`needsReload` where appropriate.
- `collection_widget.dart`: on card tap open collection stats sheet (via callback or direct `showModalBottomSheet` with `CollectionBloc` context available).
- `home_page.dart`: keep search `DetailWidget` sheet; collection uses collection stats sheet.

Use exact signatures as needed, e.g.:

```dart
class CollectionStatsSheet extends StatelessWidget {
  const CollectionStatsSheet({super.key, required this.pokemon});
  final Pokemon pokemon;
}
```

- [ ] **Step 4: Update remaining collection flow tests for new interaction**

Adjust tests to open bottom sheet before Edit/Delete assertions. Keep behavior assertions: invalid input, cancel, failed save/retry, failed reload lock, remove confirm/cancel/failure/retry, search still shows official stats and uses DetailWidget collect flow.

- [ ] **Step 5: Run tests to verify pass**

Run: `flutter test test/collection_flow_test.dart test/detail_flow_test.dart test/search_test.dart`  
Expected: PASS.

- [ ] **Step 6: Commit**

```bash
git add lib/features/pokemon/presentation/widgets/collection_stats_sheet.dart lib/features/pokemon/presentation/widgets/collection_widget.dart lib/features/pokemon/presentation/pages/home_page.dart test/collection_flow_test.dart
git commit -m "feat: add collection stats bottom sheet actions"
```

### Task 4: Full verification and cleanup

**Files:**
- Modify: any touched files only if verification reveals issues.
- Test: touched Flutter tests.

**Interfaces:**
- Consumes: completed Tasks 1-3.
- Produces: passing verification for touched scope; no stray `#apiId` UI display in presentation widgets.

- [ ] **Step 1: Run static analysis for touched scope**

Run: `flutter analyze`  
Expected: No new errors in touched files.

- [ ] **Step 2: Run relevant tests**

Run: `flutter test test/collection_flow_test.dart test/detail_flow_test.dart test/search_test.dart`  
Expected: PASS.

- [ ] **Step 3: Grep for visual ID regressions**

Run: `grep -rn "#\${pokemon.apiId}\|#\${selected.apiId}" lib/features/pokemon/presentation`  
Expected: No matches.

- [ ] **Step 4: Manual emulator smoke check (if emulator available)**

Run app and verify: grid photo+name only; tap card opens stats sheet; Edit/Delete work; search detail still works; no `#apiId` visible.

- [ ] **Step 5: Commit any verification fixes**

```bash
git add -A
git commit -m "test: verify collection grid and stats sheet"
```
