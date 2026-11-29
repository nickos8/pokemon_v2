# SQLite collection checkpoint

Plan: `docs/superpowers/plans/2026-11-29-sqlite-collection.md`.
Base: `136e422` on `feature/live-pokemon-search`.
The existing isolated worktree is reused; no merge or push.

## Task ledger

- Task 1: complete. Six new real-SQLite tests verify insert/read, duplicate preservation, concurrency, null portraits, reopen persistence, and storage failures. Full suite: 22 passed.
- Task 2: complete. Collection Bloc, UI, and async database startup implemented. Full suite: 29 passed. Analyzer: no issues.
- Task 3: in progress. Diagrams, review, tests, Android restart check.

## Pre-flight

Task 1 produces domain `CollectPokemon`, `GetCollection`, and `CollectionRepository`; Task 2 consumes those exact interfaces.
Task 3 documents the actual files from Tasks 1–2.
No conflicting interfaces found.

## Rulings

Manual task ledger used instead of shell helper scripts because this Windows-created worktree cannot be resolved by Linux Git. Windows PowerShell runs all Git and Flutter commands. Cost: bookkeeping is manual, not script-enforced.

MainApp now receives both domain repositories explicitly and creates page Blocs at the composition root. This avoids hidden SQLite access in widget tests. Generated DI still creates production repositories and the async database; no contract is removed. Cost: app construction now requires both repositories.
