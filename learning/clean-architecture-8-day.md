# 8-Day Clean Architecture + Flutter Review — Tracker

**Start:** Mon 2026-12-07 · **End:** Wed 2026-12-16 (weekdays only; shift dates if needed)
**Branch for exercises:** `learning/clean-architecture` (off `design/impeccable-ui-pass`)
**Rule:** I write every test and line of code. Claude explains, asks, hints, reviews.

## For Claude (read this first on any machine)

When I say **"Day N"**: read this tracker and my Log entries first, then start with RECALL
(Day 1 has no RECALL — start at LEARN). I write all code and tests; you explain, ask for
predictions, give hints and review — never write the solution. Use plain English, the
Feynman method, only the restaurant analogy (none for pure mechanics), and step-by-step
top-down ASCII flowcharts. "add <topic> to my parking lot" → append a row to the Parking
lot table, don't teach it, return to the current block.

## Focus rules (fixes: no direction + jumping to new topics)

1. **Direction:** every day starts from yesterday's "Tomorrow's first task". No guessing what to do.
2. **One topic at a time:** no new topic until today's checkboxes are done.
3. **New idea pops up?** Don't start it. Write it in the **Parking lot** below and go back.
   Claude does the same: off-plan questions get parked, unless they block today's task.
4. **Parking lot gets reviewed on Day 8 only.** Pick at most 2 items for next steps.
5. **Shortcut:** tell Claude "add <topic> to my parking lot" — Claude adds the row (date, topic,
   why), doesn't explain the topic, and returns to the current block.

## Teaching style: Feynman method

Feynman's test: **if you can't explain it simply, you don't understand it yet.**
4 steps, built into every day:

| Feynman step | Where it happens | Who |
|---|---|---|
| 1. Study one concept | LEARN | Claude explains: plain words + analogy first, then the code |
| 2. Teach it to a 12-year-old | RECALL + LOG ("Explain simply") | **Me**, in writing, no jargon, no notes |
| 3. Find the gaps, go back to the source | PROVE (wrong prediction) + checking RECALL against code | Me; Claude points at the gap, doesn't fill it |
| 4. Simplify + analogy | LOG: rewrite the explanation shorter | Me |

**Jargon rule:** if my explanation uses a word like "abstraction" or "interface",
I must also say what it means in plain words. If I can't, that's a gap.

**Where it applies:** concepts (the 6 ideas, BLoC, async, DI, widget lifecycle).
**Where it doesn't:** pure mechanics (commands, test syntax, mocktail setup) —
those are just practiced, no analogy needed.

### One analogy world: the restaurant

Every idea uses the same restaurant, so analogies never get mixed up:

| Idea | In the restaurant | In the code |
|---|---|---|
| Layers | Dining room · head chef · suppliers | presentation · domain · data |
| 1. Dependency rule | Recipes never name a supplier; suppliers follow the chef's specs | domain imports no `dio`/`sqflite` |
| 2. Entity vs model | Crates arrive in each supplier's packaging; kitchen unpacks into standard ingredients | `PokemonModel` / `PokemonRow` → `Pokemon` |
| 3. Contract vs implementation | Job ad "need a tomato supplier" vs. the actual supplier (plastic tomatoes for practice = fake) | `PokemonRepository` vs `…Impl` vs fake |
| 4. Use case | One recipe card per dish, with its rules | `SearchPokemon`, `CollectPokemon`… |
| 5. Errors as values | A "sold out" note comes back on the order slip; no kitchen fire reaches the customer | `Either<SearchFailure, Pokemon>` |
| 6. Composition root | The manager hires and assigns staff before opening | `injection.config.dart`, `main.dart` |
| BLoC | The waiter: takes orders (events), updates the order board (states) | `SearchBloc` |

## Parking lot

| Date | Topic that tempted me | Why it caught my interest |
|---|---|---|
| | | |

## Daily schedule

| Time | Block | What I do |
|---|---|---|
| 09:30–09:50 | RECALL | Feynman: explain yesterday's idea simply, from memory, notes closed. Then check against code; gaps → today. |
| 09:50–11:00 | LEARN | Today's idea: analogy first, then code. Write my predictions before running anything. |
| 11:00–12:00 | PROVE | Write tests that check my predictions. `flutter test test/learning/` |
| 12:00–13:00 | lunch | |
| 13:00–15:00 | BUILD | Write code myself (today's build task). |
| 15:00–15:15 | break | |
| 15:15–16:10 | FLUTTER | Flutter topic of the day, learned through this app's code. |
| 16:10–16:30 | LOG | Feynman: explain today's idea simply in ≤5 lines. Set tomorrow's first task. |

Paths below are relative to `lib/features/pokemon/` unless written in full.

## Progress overview

| Day | Date | Idea | Done | Confidence (1–5) |
|---|---|---|---|---|
| 1 | Mon 12-07 | Layers, dependency rule, entity vs model | [ ] | |
| 2 | Tue 12-08 | Contract vs implementation | [ ] | |
| 3 | Wed 12-09 | Use cases + errors as values | [ ] | |
| 4 | Thu 12-10 | Composition root (DI, main, BlocProvider) | [ ] | |
| 5 | Fri 12-11 | Review + paper transfer test | [ ] | |
| 6 | Mon 12-14 | Capstone 1: local lookup by name | [ ] | |
| 7 | Tue 12-15 | Capstone 2: offline fallback in repository | [ ] | |
| 8 | Wed 12-16 | Explain-back + review | [ ] | |

Confidence: 1 = lost · 3 = can explain with notes · 5 = can explain and apply without notes.

---

## Milestones

| # | Milestone | Day | Reached when |
|---|---|---|---|
| M1 | I can see the layers | 1 | Every feature file placed in its layer; I can say why domain imports no `dio`/`sqflite` |
| M2 | I understand contracts | 2 | My own fake drives `SearchPokemon`, tests green; I can say why the use case can't tell real from fake |
| M3 | I know how data flows and fails | 3–4 | I trace a search tap→screen with no notes, naming each data shape and what 404/timeout/bad JSON become |
| M4 | **GATE:** I can apply it on paper | 5 | All 6 ideas ≥ 3 and weather design reviewed. Below 3 → redo weakest idea (+1 day) before the capstone |
| M5 | I can build with it | 6–7 | Fallback works, suite green, `git diff` on domain + presentation empty |
| M6 | I can teach it | 8 | I explain the capstone's architecture with no notes; all 6 ideas ≥ 4 |

## Flow

```
START (branch learning/clean-architecture)
  ▼
DAY 1 layers · entity/model ──▶ ◇M1◇ ─no─▶ redo in next RECALL
  ▼ yes
DAY 2 contract vs impl ───────▶ ◇M2◇ ─no─▶ redo in next RECALL
  ▼ yes
DAY 3 use cases · errors
  ▼
DAY 4 DI · main · BlocProvider ▶ ◇M3◇ ─no─▶ redo in next RECALL
  ▼ yes
DAY 5 review · weather on paper
  ▼
╔ M4 GATE: all ideas ≥3 ? ╗ ─no─▶ redo weakest (+1 day) ─▶ re-check
  ▼ yes
DAY 6 capstone 1 (local lookup, test first)
  ▼
DAY 7 capstone 2 (fallback, regen DI) ─▶ ◇M5◇ ─no─▶ fix Day 8 morning
  ▼ yes
DAY 8 explain-back · review · Parking lot ─▶ ◇M6◇ ─no─▶ weak ideas = next steps
  ▼ yes
DONE ✅ next phase via Parking lot (deployment/CI·CD → animations → other state mgmt)

Daily: RECALL → LEARN → PROVE ─(wrong prediction? find why, loop)─▶ lunch
       → BUILD → break → FLUTTER → LOG
Any time: new topic tempts me → Parking lot → back to current block
```

---

## Day 1 — Layers, dependency rule, entity vs model

**roadmap.sh nodes to tick:** Stateless widgets · Stateful widgets · Immutability · JSON serialize/deserialize

**Learn:** the 3 layers; imports only point inward; `Pokemon` is the shared language,
`PokemonModel` (JSON) and `PokemonRow` (SQLite) are translators at the border.
Files: `domain/entities/pokemon.dart`, `data/models/pokemon_model.dart`, `data/models/pokemon_row.dart`

**Predict** (write answers before testing):
- [ ] Does any file in `domain/` import `dio` or `sqflite`? → ______
- [ ] Is `Pokemon(apiId: 1, name: 'a') == Pokemon(apiId: 1, name: 'a')`? Why? → ______
- [ ] JSON `base_stat` for `hp` ends up in which `Pokemon` field? Through which two steps? → ______
- [ ] `PokemonRow.toMap` then `PokemonRow.fromMap` — same `Pokemon` back? → ______

**Prove:** `test/learning/day1_entity_test.dart`
- [ ] equality test
- [ ] JSON → `PokemonModel` → `toEntity()` test
- [ ] row round-trip test
- [ ] `grep -rn "import" lib/features/pokemon/domain/` — check the dependency rule by eye

**Build:** draw (paper or ASCII) the 3 layers with every file of this feature in its box.
- [ ] done

**Flutter:** widget tree and `build()`; `StatelessWidget` vs `StatefulWidget`
(compare `pokemon_list_tile.dart` and `search_widget.dart`).
- [ ] done

**Log**
- Explain simply (≤5 lines, no jargon):
- Learned:
- Confused:
- Tomorrow's first task:

---

## Day 2 — Contract vs implementation

**roadmap.sh nodes to tick:** SOLID principles · Design patterns · Dependency injection

**Learn:** `domain/repositories/pokemon_repository.dart` (the promise) vs
`data/repositories/pokemon_repository_impl.dart` (the worker) vs
`test/fakes/fake_pokemon_repository.dart` (a second worker). Same pattern in `CollectionRepository`.

**Predict:**
- [ ] Can `SearchPokemon` tell whether it got the real or the fake repository? → ______
- [ ] Input `'  PIKACHU '` — what name does the repository receive? → ______
- [ ] Input `''` — is the repository called at all? → ______

**Prove:** `test/learning/day2_contract_test.dart`
- [ ] write MY OWN fake repository (don't copy the existing one) that records the name it got
- [ ] test: padded/uppercase name arrives cleaned
- [ ] test: empty name → `emptyName`, repository never called

**Build:** write a second fake that always returns `serviceUnavailable`; plug it into `SearchPokemon`.
- [ ] done

**Flutter:** lifecycle: `initState`, `dispose`, `setState`
(`home_page.dart:19`, `search_widget.dart` controller).
- [ ] done

**Log**
- Explain simply (≤5 lines, no jargon):
- Learned:
- Confused:
- Tomorrow's first task:

---

## Day 3 — Use cases + errors as values

**roadmap.sh nodes to tick:** Futures · Async/await · RESTful APIs · Working with APIs · Unit testing

**Learn:** one use case = one app action (`SearchPokemon`, `CollectPokemon`, `UpdatePokemonStats`…).
Exceptions stop at the data border and become `Either<SearchFailure, Pokemon>`.
Files: `domain/usecases/*`, `data/repositories/pokemon_repository_impl.dart`, `data/datasources/pokemon_remote_data_source.dart`

**Predict:**
- [ ] PokéAPI answers 404 → ______
- [ ] Connection times out → ______
- [ ] JSON arrives without a `speed` stat → ______ (hint: where is `toEntity()` called?)
- [ ] Which URL is requested for `"mr mime"`? → ______

**Prove:** `test/learning/day3_errors_test.dart` (mock `Dio` with mocktail, like
`test/features/pokemon/data/live_search_test.dart`)
- [ ] 404 test
- [ ] timeout test
- [ ] missing-stat test
- [ ] URL-encoding test

**Build:** list every use case in the app; for each write one sentence: "the action" + "the rule it enforces".
- [ ] done

**Flutter:** `Future`, `async`/`await`, what `await` really waits for.
- [ ] done

**Log**
- Explain simply (≤5 lines, no jargon):
- Learned:
- Confused:
- Tomorrow's first task:

---

## Day 4 — Composition root (DI, main, BlocProvider)

**roadmap.sh nodes to tick:** State management · BLoC · Streams

**Learn:** the one place that decides which worker fills which contract.
Files: `lib/core/di/injection.config.dart`, `lib/core/di/network_module.dart`,
`lib/core/di/storage_module.dart`, `lib/main.dart`, `presentation/bloc/search_bloc.dart`

**Predict:**
- [ ] What class does `getIt<PokemonRepository>()` return? Which tag decided it? → ______
- [ ] What does `lazySingleton` mean vs `factory`? → ______
- [ ] Two quick searches, `pikachu` then `eevee`, and pikachu's answer arrives last — what does the UI show? Why? → ______

**Prove:** `test/learning/day4_bloc_test.dart`
- [ ] `SearchBloc` with a fake: emits `SearchLoading` then `SearchFound`
- [ ] stale answer is dropped (slow fake for first request)

**Build:** trace startup on paper: `main()` → shelf → `MainApp` → `MultiBlocProvider` → `HomePage`.
Note the double wiring (`main.dart:56` vs `injection.config.dart:65`) and explain which one runs.
- [ ] done

**Flutter:** `BlocProvider`, `BlocBuilder`, `context.read` vs `context.watch`; Streams (a bloc *is* a stream of states).
- [ ] done

**Log**
- Explain simply (≤5 lines, no jargon):
- Learned:
- Confused:
- Tomorrow's first task:

---

## Day 5 — Review + paper transfer test

**roadmap.sh nodes to tick:** Widget testing · Design principles

**Recall (whole morning, notes closed):** explain all 6 ideas in writing:
1. dependency rule 2. entity vs model 3. contract vs implementation
4. use case 5. errors as values 6. composition root
- [ ] written, then checked against code; gaps marked

**Transfer test (BUILD block):** design a **weather app** on paper, no code, no Pokémon:
- [ ] entity · [ ] model(s) · [ ] contract · [ ] implementation(s) · [ ] use case(s)
- [ ] failure enum · [ ] what changes if the API renames a JSON field? · [ ] how DI wires it
- [ ] Claude reviews it

**Flutter:** widget tests: read `test/collection_flow_test.dart`; `pumpWidget`, `tap`, `pump`, finders.
- [ ] done

**Log**
- Explain simply (≤5 lines, no jargon):
- Learned:
- Confused:
- Weakest idea → redo on: ______

---

## Day 6 — Capstone 1: local lookup by name

**roadmap.sh nodes to tick:** Storage · SQLite · TDD

**Goal of the capstone:** when PokéAPI can't be reached (`serviceUnavailable`), search
returns the Pokémon from my saved collection if it's there. `notFound` (404) does NOT fall back.

**Learn:** `data/datasources/pokemon_local_data_source.dart`, `pokemon_collection_database.dart`,
how `test/features/pokemon/data/collection_repository_test.dart` opens a test database.

**Predict:**
- [ ] Which layer owns "look up a saved Pokémon by name"? → ______
- [ ] Names are stored lowercase? Check `PokemonRow.toMap` → ______

**Prove first, then build** (test-driven):
- [ ] test: saved `pikachu` → lookup `'pikachu'` returns it
- [ ] test: not saved → returns nothing (`null`)
- [ ] implement the lookup in `PokemonLocalDataSource`
- [ ] all tests green

**Flutter:** navigation and bottom sheets (`showModalBottomSheet` in `home_page.dart`).
- [ ] done

**Log**
- Explain simply (≤5 lines, no jargon):
- Learned:
- Confused:
- Tomorrow's first task:

---

## Day 7 — Capstone 2: offline fallback in the repository

**Prove first, then build:**
- [ ] test: network fails + Pokémon saved → `Right(pokemon)`
- [ ] test: network fails + not saved → `Left(serviceUnavailable)`
- [ ] test: 404 → `Left(notFound)` and the collection is NOT consulted
- [ ] give `PokemonRepositoryImpl` the local data source; add the fallback
- [ ] `dart run build_runner build` to regenerate DI
- [ ] `flutter test` — whole suite green

**Proof the layers worked:**
- [ ] `git diff design/impeccable-ui-pass -- lib/features/pokemon/domain lib/features/pokemon/presentation` → empty

**Flutter:** forms and validation (`edit_pokemon_stats_dialog.dart`).
- [ ] done

**Log**
- Explain simply (≤5 lines, no jargon):
- Learned:
- Confused:
- Tomorrow's first task:

---

## Day 8 — Explain-back + review

- [ ] Morning: walk Claude through the whole architecture using my capstone, no notes
- [ ] Code review of the capstone (does any domain file import dio/sqflite? errors still values?)
- [ ] Fix review findings
- [ ] Discuss: offline results show my *edited* stats — is that right? What would the
      "Offline — from your collection" label need to change, and why does it touch the contract?
- [ ] Re-score confidence for all 6 ideas in the overview table
- [ ] Review the Parking lot; pick at most 2 items for next steps
- [ ] Write next steps

**Flutter:** whatever my logs marked weakest.
- [ ] done

**Log**
- Explain simply (≤5 lines, no jargon):
- Learned:
- Still confused:
- Next steps:
