# Homepage Collection Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add a `HomePage` that shows the saved collection and a Collect Pokémon module, and make it the app home.

**Architecture:** Reuse existing `CollectionBloc`, `PokemonBloc`, `PokemonListTile`, `SearchPage`, and `DetailPage`. Add a presentation-only `HomePage`, route app home to it, and remove the redundant `CollectionPage`. No domain/data changes.

**Tech Stack:** Flutter, flutter_bloc, material_ui, existing clean-architecture Pokemon feature.

**Spec:** `docs/superpowers/specs/2026-11-29-homepage-collection-design.md`

## Global Constraints

- Keep clean architecture boundaries: `presentation -> domain <- data`.
- Do not add new domain or data behavior.
- Reuse `CollectionBloc`, `PokemonListTile`, `SearchPage`, `DetailPage`.
- Existing search/detail/collect behavior must still work.

## Review Focus

- **Home first launch empty collection:** Home shows empty collection message, not blank screen.
- **Home collection load failure:** Home shows load error and reload affordance; retry works.
- **Search/Detail collection icon:** Navigates to home without stacking duplicate home routes.
- **Collect flow after home change:** User can go Home -> Collect Pokémon -> Search -> Detail -> Collect -> see item on Home.
- **Existing tests assuming SearchPage home:** Update tests to navigate through HomePage.

---

### Task 1: HomePage UI and app home

**Files:**
- Create: `lib/features/pokemon/presentation/pages/home_page.dart`
- Modify: `lib/main.dart`
- Modify: `test/search_test.dart`
- Modify: `test/detail_flow_test.dart`
- Modify: `test/collection_flow_test.dart`

**Interfaces:**
- Consumes: `CollectionBloc`, `CollectionStarted`, `CollectionState`, `PokemonListTile`, `SearchPage`.
- Produces: `HomePage` widget with Collect Pokémon module and collection section; `MainApp` home is `HomePage`.

- [ ] **Step 1: Write failing tests for new home flow**

Add/update tests so they expect HomePage behavior:

```dart
// test/search_test.dart - before entering search text
await tester.tap(find.text('Collect Pokémon'));
await tester.pumpAndSettle();
await tester.enterText(find.byType(TextField), ' PIKACHU ');
```

```dart
// test/collection_flow_test.dart - home shows collection section
expect(find.text('My Collection'), findsWidgets);
expect(find.text('Collect Pokémon'), findsOneWidget);
```

For the loading-failure test, assert on Home: after pumpWidget and pumpAndSettle, expect load error text and `Reload collection` tooltip; tap reload; expect empty message.

- [ ] **Step 2: Run tests to verify they fail**

Run: `powershell.exe -NoProfile -Command 'flutter test test/search_test.dart test/detail_flow_test.dart test/collection_flow_test.dart --reporter expanded *> home-red.log; Get-Content home-red.log -Tail 40; exit $LASTEXITCODE'`  
Expected: FAIL because home is still `SearchPage` / `Collect Pokémon` not found.

- [ ] **Step 3: Implement `HomePage`**

Create `lib/features/pokemon/presentation/pages/home_page.dart`:

```dart
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}
```

In `initState`, dispatch `CollectionStarted`. Build a `Scaffold` with app bar title `Pokédex Home`. Body contains:
- a prominent Collect Pokémon module/card/button; `onPressed` pushes `SearchPage`.
- `My Collection` heading.
- `BlocBuilder<CollectionBloc, CollectionState>` showing loading, error message, empty message, or `ListView` of `PokemonListTile`.

Use existing messages where appropriate: empty `No collected Pokémon yet. Search and collect one!`; keep load/save messages from state.

- [ ] **Step 4: Wire `MainApp` home to `HomePage`**

In `lib/main.dart`, import `home_page.dart` and set:

```dart
child: const MaterialApp(home: HomePage()),
```

- [ ] **Step 5: Update tests for home-first navigation**

Update helper flows in tests to tap `Collect Pokémon` before using search field. Update collection failure test to expect home behavior without tapping `My Collection` tooltip first.

- [ ] **Step 6: Run tests to verify pass**

Run: `powershell.exe -NoProfile -Command 'flutter test test/search_test.dart test/detail_flow_test.dart test/collection_flow_test.dart --reporter expanded *> home-green.log; Get-Content home-green.log -Tail 20; exit $LASTEXITCODE'`  
Expected: PASS.

- [ ] **Step 7: Commit**

```bash
git add lib/main.dart lib/features/pokemon/presentation/pages/home_page.dart test/search_test.dart test/detail_flow_test.dart test/collection_flow_test.dart
git commit -m "feat: add home page with collection and collect module"
```

### Task 2: Replace CollectionPage navigation

**Files:**
- Modify: `lib/features/pokemon/presentation/pages/search_page.dart`
- Modify: `lib/features/pokemon/presentation/pages/detail_page.dart`
- Delete: `lib/features/pokemon/presentation/pages/collection_page.dart`
- Modify: `test/collection_flow_test.dart` (if needed)

**Interfaces:**
- Consumes: existing navigator stack with `HomePage` as first route.
- Produces: collection icon returns to home; no `CollectionPage`.

- [ ] **Step 1: Write/update failing test for collection icon returning home**

```dart
await tester.tap(find.byTooltip('My Collection'));
await tester.pumpAndSettle();
expect(find.text('Collect Pokémon'), findsOneWidget);
expect(find.text('My Collection'), findsWidgets);
```

- [ ] **Step 2: Run targeted test to verify it fails**

Run: `powershell.exe -NoProfile -Command 'flutter test test/collection_flow_test.dart --reporter expanded *> home-nav-red.log; Get-Content home-nav-red.log -Tail 20; exit $LASTEXITCODE'`  
Expected: FAIL until navigation updated.

- [ ] **Step 3: Update collection icon navigation**

In `search_page.dart` and `detail_page.dart`, replace `CollectionPage.open(context)` with:

```dart
Navigator.of(context).popUntil((route) => route.isFirst);
```

Remove `collection_page.dart` imports.

- [ ] **Step 4: Delete `collection_page.dart`**

Delete `lib/features/pokemon/presentation/pages/collection_page.dart`.

- [ ] **Step 5: Run full verification**

Run: `powershell.exe -NoProfile -Command 'dart format lib test; flutter analyze; if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }; flutter test --reporter expanded *> home-final.log; Get-Content home-final.log -Tail 15; exit $LASTEXITCODE'`  
Expected: analyze clean, all tests pass.

- [ ] **Step 6: Commit**

```bash
git add -u
git commit -m "refactor: route collection navigation through home page"
```