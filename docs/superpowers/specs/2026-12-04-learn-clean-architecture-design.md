# Learn Clean Architecture through the Search data path — design

Date: 2026-12-04 · Branch: `design/impeccable-ui-pass`

## Intent and why

The learner already understands the search flow from the tap down to the
`SearchPokemon` use case. What they don't yet understand is everything
underneath: how data is fetched, reshaped, and returned, and why the
repository is split into a contract and an implementation. The goal is to
understand Clean Architecture well enough to **build with it**, not just
read it.

## Goals

1. Explain, in your own words, each data-layer file on the search path and
   what shape the data has as it enters and leaves that file.
2. Explain why the contract lives in domain, the implementation lives in
   data, and how DI connects the two.
3. Prove each point with a test you write yourself.
4. Build one real feature across all three layers (the capstone).

## Non-goals

- Changing UI design, theme, or the collection feature's behavior.
- Learning Flutter widgets or the bloc library in depth. They're only
  touched where the data path passes through them.
- Refactoring existing code. The one exception is the `main.dart`
  double-wiring, which is out of scope unless the capstone needs it.

## Anti-goals (a failure even if the code works)

- I (Claude) write the code and the learner only reads it. **The learner
  writes every test and the capstone code.** Claude explains, asks for
  predictions, reviews, and gives hints.
- The capstone leaks data details upward, e.g. domain imports `sqflite`
  or `dio`, or the bloc knows whether the data came from the internet.

## Approaches considered

- **A. Guided reading only.** Fast, but it gives the illusion of
  understanding.
- **B. Predict-then-test per layer.** Strong retention, and it uses the
  existing test setup.
- **C. B, plus a capstone feature. ← picked by the learner.** It proves
  the skill by using it, and the capstone fits the codebase without
  distorting it.

## Structure (revised 2026-12-04)

The lessons are organized by **idea, not by file**, so the learner learns the
architecture and not just this code. Each idea is shown in both the search
slice and the collection slice:

1. dependency rule 2. entity vs model 3. contract vs implementation
4. use case 5. errors as values 6. composition root (DI)

The program is **8 weekdays**: days 1–4 cover the ideas, day 5 is review plus
a paper transfer test (design a weather app with no code), days 6–7 are the
capstone, and day 8 is the explain-back and review. Each day runs 09:30–16:30,
split into RECALL / LEARN / PROVE / lunch / BUILD / break / FLUTTER / LOG.

The day-by-day schedule, predictions, tests and progress tracking live in
**`learning/clean-architecture-8-day.md`**. That file is the plan; this doc
is the why behind it.

## Capstone: offline search falls back to your collection

**Behavior:** when the PokéAPI request fails with `serviceUnavailable`
(no network, timeout, server error), search looks the name up in the
saved SQLite collection.
- **Found in the collection:** return that `Pokemon`.
- **Not found:** return `serviceUnavailable` as before.

`notFound` (a 404) does **not** fall back, because PokéAPI has said that
Pokémon doesn't exist.

**Where it goes (the layer rule):**
- `PokemonLocalDataSource` gains a lookup by exact, lowercase name.
- `PokemonRepositoryImpl` takes the local data source as a second
  dependency and does the fallback in its `serviceUnavailable` branch.
- DI regenerates via `dart run build_runner build`.

**Must stay unchanged:** `PokemonRepository` (the contract),
`SearchPokemon`, `SearchBloc`, `SearchWidget`. That's the proof that the
layers isolate change. Run `git diff` at the end: those files should show
nothing.

**Tests (written first):** repository returns the collection hit on a
network failure; falls through to `serviceUnavailable` on a miss; does not
consult the collection on a 404; local lookup is exact and
case-normalized. The whole existing suite still passes.

**Stretch (optional):** show "Offline — from your collection" in the UI.
Notice that this *does* require changing the contract, because the UI now
needs to know where the data came from. Trace what ripples outward and why.

## Calls Claude made (correct any)

- Fallback only on `serviceUnavailable`, never on `notFound`.
- The fallback lives inside `PokemonRepositoryImpl`, not a new decorator
  class. That's the simplest option that keeps the rule in the data layer.
- Offline results show the **locally edited** stats, if the user edited
  them. Accepted, and noted in lesson 8 as a discussion point.
- Learning tests live in `test/learning/`, and the capstone tests sit
  next to the existing data tests.
- The capstone is built on a new branch off `design/impeccable-ui-pass`.

## Left to the learner / plan

- Exact test names and the mock setup.
- Whether to keep the `test/learning/` tests after finishing.
