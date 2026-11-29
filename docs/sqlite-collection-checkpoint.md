# SQLite collection checkpoint

Plan: `docs/superpowers/plans/2026-11-29-sqlite-collection.md`.
Base: `136e422` on `feature/live-pokemon-search`.
The existing isolated worktree is reused; no merge or push.

## Task ledger

- Task 1: complete. Six new real-SQLite tests verify insert/read, duplicate preservation, concurrency, null portraits, reopen persistence, and storage failures. Full suite: 22 passed.
- Task 2: complete. Collection Bloc, UI, and async database startup implemented. Full suite: 29 passed. Analyzer: no issues.
- Task 3: complete. Separate labeled Search and Collect diagrams written. Independent review: no issues. Android collect, duplicate notice, and cold-restart persistence verified.

## Pre-flight

Task 1 produces domain `CollectPokemon`, `GetCollection`, and `CollectionRepository`; Task 2 consumes those exact interfaces.
Task 3 documents the actual files from Tasks 1–2.
No conflicting interfaces found.

## Rulings

Manual task ledger used instead of shell helper scripts because this Windows-created worktree cannot be resolved by Linux Git. Windows PowerShell runs all Git and Flutter commands. Cost: bookkeeping is manual, not script-enforced.

MainApp now receives both domain repositories explicitly and creates page Blocs at the composition root. This avoids hidden SQLite access in widget tests. Generated DI still creates production repositories and the async database; no contract is removed. Cost: app construction now requires both repositories.

## Android evidence

- `flutter run -d emulator-5554 --no-resident`: built, installed, and launched the debug APK.
- Searched `charmander`, opened `#4 charmander`, and pressed Collect. Android UI inspection reported `Added to your collection.`
- Opened My Collection; UI inspection showed `#4 charmander` and `FIRE`.
- Ran `adb shell am force-stop com.example.pokemon_app`, then `adb shell am start -W -n com.example.pokemon_app/.MainActivity`. Launch state was `COLD`.
- Opened My Collection after restart. The same `#4 charmander` / `FIRE` row remained.
- `adb shell run-as com.example.pokemon_app ls -l databases` confirmed `pokemon_collection.db` exists.
- Pressed Collect on the stored Pokémon again. UI inspection reported `Already in your collection.`

## Learning diagrams

- `docs/search-control-flow.md`
- `docs/collect-control-flow.md`

Domain repository interfaces appear explicitly as contracts, not fake runtime steps. Each diagram explains the use-case call and return separately from storage or HTTP execution.

## Limits

- Edit and delete remain unimplemented.
- Portrait URLs persist, not downloaded image files.
- App cold restart was verified; an entire emulator shutdown was not performed.
- No merge or remote push.
