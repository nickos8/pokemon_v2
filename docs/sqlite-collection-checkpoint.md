# SQLite collection checkpoint

Plan: `docs/superpowers/plans/2026-11-29-sqlite-collection.md`.
Base: `136e422` on `feature/live-pokemon-search`.
The existing isolated worktree is reused; no merge or push.

## Task ledger

- Task 1: complete. Six new real-SQLite tests verify insert/read, duplicate preservation, concurrency, null portraits, reopen persistence, and storage failures. Full suite: 22 passed.
- Task 2: in progress. Collection Bloc, UI, async startup.
- Task 3: pending. Diagrams, review, tests, Android restart check.

## Pre-flight

Task 1 produces domain `CollectPokemon`, `GetCollection`, and `CollectionRepository`; Task 2 consumes those exact interfaces.
Task 3 documents the actual files from Tasks 1–2.
No conflicting interfaces found.

## Rulings

Manual task ledger used instead of shell helper scripts because this Windows-created worktree cannot be resolved by Linux Git. Windows PowerShell runs all Git and Flutter commands. Cost: bookkeeping is manual, not script-enforced.
