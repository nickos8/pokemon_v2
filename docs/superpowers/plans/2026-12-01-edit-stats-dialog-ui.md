# Edit Stats Dialog UI Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Restyle `EditPokemonStatsDialog` into a polished game-card dialog while preserving edit/save behavior.

**Architecture:** In-place UI refactor of one dialog widget. Keep `AlertDialog`, `Form`, existing field labels, validator, and save/cancel actions so current tests and flow remain stable. Add visual hierarchy (portrait/header/chips) and live stat preview bars.

**Tech Stack:** Flutter, Material 3, existing `material_ui` wrapper, `flutter_test`.

**Spec:** `docs/superpowers/specs/2026-12-01-edit-stats-dialog-ui-design.md`

## Global Constraints

- Keep `AlertDialog` + `Form` + `GlobalKey<FormState>`.
- Keep field labels exactly: `HP`, `Attack`, `Defense`, `Special Attack`, `Special Defense`, `Speed`.
- Keep validator rule: whole number >= 0; error `Enter a whole number of zero or more.`
- Keep actions: `Cancel` and `FilledButton` text `Save changes`.
- Keep save result: `Navigator.pop` with updated `Pokemon` using same fields.
- Keep narrow-phone keyboard usability (scrollable content).
- No new dependencies.

## Review Focus

- Narrow keyboard inset: form still scrollable and Save/Cancel reachable in existing narrow-phone test.
- Label stability: tests find fields by exact labels; no label rename.
- Preview vs saved value: preview bar clamps 0..200 for display only; validator/save still accept any whole number >= 0.
- Missing portrait: dialog renders clean fallback icon, no crash.
- Controller lifecycle: all `TextEditingController`s disposed; added listeners removed.

---

### Task 1: Restyle Edit Stats Dialog

**Files:**
- Modify: `lib/features/pokemon/presentation/widgets/edit_pokemon_stats_dialog.dart`
- Test: `test/collection_flow_test.dart`, `test/detail_flow_test.dart`, `test/search_test.dart` (existing; no behavior change expected)

**Interfaces:**
- Consumes: `Pokemon` passed to `EditPokemonStatsDialog({required this.pokemon})`.
- Produces: same public widget/class name `EditPokemonStatsDialog`; same dialog actions/labels; pops updated `Pokemon` on save.

- [ ] **Step 1: Run baseline tests**

Run: `cmd.exe /c "cd /d C:\Users\BCE-IT\repos\pokemon_v2 && flutter test test/collection_flow_test.dart test/detail_flow_test.dart test/search_test.dart"`
Expected: PASS (20+ tests, current baseline green).

- [ ] **Step 2: Implement game-card header**

In `edit_pokemon_stats_dialog.dart`, replace plain title/content header with:
- Title row/column: `Edit stats` (keep text present for clarity) or styled header inside content; preserve dialog semantics.
- Portrait box: 72-88px rounded container; `Image.network(pokemon.portraitUrl, fit: BoxFit.contain, errorBuilder: pokeball icon)` when URL exists, else pokeball icon.
- Name: `pokemon.name.toUpperCase()` with bold headline style.
- Types: chips/wrap from `pokemon.types`, uppercase labels, theme-tinted.
- Helper: muted text `Changes affect only your collection.`

- [ ] **Step 3: Implement styled stat rows with live preview**

For each existing controller entry, render a compact stat block:
- `TextFormField` keeps `controller`, `labelText: entry.key`, `keyboardType: TextInputType.number`, `validator: _validateStat`, `errorMaxLines: 3`.
- Add small preview bar below field. Preview value: `int.tryParse(controller.text.trim()) ?? 0`; normalized `(value / 200).clamp(0.0, 1.0)` for display only.
- Use `ListenableBuilder(listenable: controller, builder: ...)` or equivalent to refresh preview on text change. Do not alter saved value logic.
- Keep single-column layout, `SingleChildScrollView`, `SizedBox(width: 400)`.

- [ ] **Step 4: Polish dialog container/actions**

- Apply theme-aware styling: rounded content spacing, subtle surface/background tint, consistent padding.
- Keep actions exactly: `TextButton` Cancel pops null; `FilledButton` Save changes calls `_save()`.
- Ensure no overflow on narrow phone keyboard inset.

- [ ] **Step 5: Run tests to verify no regression**

Run: `cmd.exe /c "cd /d C:\Users\BCE-IT\repos\pokemon_v2 && flutter test test/collection_flow_test.dart test/detail_flow_test.dart test/search_test.dart"`
Expected: PASS, same tests green.

- [ ] **Step 6: Manual smoke (optional if emulator running)**

Run app on emulator, open collection card, tap Edit, verify: portrait/header/chips visible, stat previews update while typing, invalid input still blocks save, save/cancel work, keyboard does not hide actions unusably.

- [ ] **Step 7: Commit**

```bash
git add lib/features/pokemon/presentation/widgets/edit_pokemon_stats_dialog.dart docs/superpowers/specs/2026-12-01-edit-stats-dialog-ui-design.md docs/superpowers/plans/2026-12-01-edit-stats-dialog-ui.md
git commit -m "feat: polish edit stats dialog ui"
```
