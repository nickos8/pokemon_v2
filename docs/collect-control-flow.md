# Collect/Add Pokémon: top-down control flow

This describes the current SQLite collection feature. Feature paths start at `lib/features/pokemon/`.

**Blue: PRESENTATION. Green: DOMAIN. Orange: DATA.**

Solid arrows trace runtime calls or returned values. Dotted arrows identify a contract or data type, not an extra call.

```mermaid
flowchart TD
    subgraph P1["1 · PRESENTATION — PAGE, EVENT, BLOC, STATE"]
        Detail["PAGE · presentation/pages/detail_page.dart<br/>Already holds the Pokemon from Search or Collection<br/>User presses Collect"]
        Event["EVENT · presentation/bloc/collection_bloc.dart<br/>PokemonCollected carries that Pokemon"]
        Saving["BLOC / STATE · presentation/bloc/collection_bloc.dart<br/>Process collection events in order<br/>Emit CollectionState with isSaving true<br/>Detail temporarily disables Collect"]
        Detail --> Event --> Saving
    end

    subgraph D1["2 · DOMAIN — REQUEST A SAFE ADD"]
        Entity["ENTITY · domain/entities/pokemon.dart<br/>Stable apiId identifies this Pokemon<br/>Name, types, six stats, and portrait are its data"]
        UseCase["USE CASE · domain/usecases/collect_pokemon.dart<br/>CollectPokemon.call receives the Pokemon<br/>Await repository.addIfAbsent with that entity"]
        Contract["REPOSITORY CONTRACT · domain/repositories/collection_repository.dart<br/>addIfAbsent promises a failure OR a Boolean<br/>true: newly saved; false: duplicate ID left unchanged<br/>No SQL, database file, or widget code here"]
        UseCase -.->|accepts this value| Entity
        UseCase -.->|depends on this promise| Contract
    end

    subgraph Data["3 · DATA — MAP AND STORE THE ROW"]
        Repo["REPOSITORY IMPLEMENTATION · data/repositories/collection_repository_impl.dart<br/>Implements CollectionRepository<br/>Calls local.addIfAbsent inside try/catch"]
        Local["DATA SOURCE · data/datasources/pokemon_local_data_source.dart<br/>Begin SQLite transaction; request an INSERT"]
        Mapper["ROW MAPPER · data/models/pokemon_row.dart<br/>PokemonRow.toMap converts entity into column values<br/>Types become JSON text; portrait may be null"]
        DB["SQLITE · pokemon_collection.db<br/>Table: collected_pokemon<br/>Schema defined in data/datasources/pokemon_database.dart<br/>api_id is the PRIMARY KEY"]
        Duplicate{"Does this api_id already exist?"}
        Insert["INSERT succeeds; one row changes<br/>Repository returns Right with true"]
        Skip["Conflict is ignored; saved row stays unchanged<br/>Repository returns Right with false"]
        Failure["DATABASE ERROR<br/>Repository returns Left with storageUnavailable"]
        Repo --> Local --> Mapper --> DB --> Duplicate
        Duplicate -->|No| Insert
        Duplicate -->|Yes| Skip
        Local -->|Storage exception| Failure
        Repo -.->|implements| Contract
    end

    subgraph D2["4 · DOMAIN — INTERPRET THE STORAGE RESULT"]
        Interpret["USE CASE · domain/usecases/collect_pokemon.dart<br/>Map true to CollectResult.added<br/>Map false to CollectResult.alreadyCollected<br/>Pass a Left failure through unchanged"]
    end

    subgraph P2["5 · PRESENTATION — HANDLE THE ADD RESULT"]
        Outcome{"BLOC · collection_bloc.dart<br/>Did CollectPokemon return a failure?"}
        SaveError["STATE · CollectionState<br/>isSaving false; keep existing list<br/>Message: Unable to save Pokémon. Please try again."]
        Reload["BLOC · collection_bloc.dart<br/>For added OR duplicate, await GetCollection<br/>Reload authoritative data instead of guessing the list"]
        Outcome -->|Yes| SaveError
        Outcome -->|No| Reload
    end

    subgraph Read["6 · DOMAIN AND DATA — READ THE SAVED COLLECTION"]
        Get["DOMAIN · USE CASE · domain/usecases/get_collection.dart<br/>GetCollection calls repository.getAll<br/>Same CollectionRepository contract"]
        ReadRepo["DATA · REPOSITORY / DATA SOURCE<br/>collection_repository_impl.dart delegates to local.getAll<br/>pokemon_local_data_source.dart selects rows by api_id<br/>pokemon_row.dart maps rows back to Pokemon entities"]
        ReadBack["DOMAIN · GetCollection returns<br/>Either a storage failure OR List of Pokemon"]
        Get --> ReadRepo --> ReadBack
        Get -.->|getAll is also declared here| Contract
    end

    subgraph P3["7 · PRESENTATION — REFRESH AND DISPLAY"]
        State["BLOC / STATE · collection_bloc.dart<br/>Emit CollectionState with the loaded list and isSaving false<br/>Message: Added to your collection. OR Already in your collection."]
        ReadError["STATE · CollectionState<br/>Keep previous list and end saving<br/>Explain that save succeeded or entry already exists,<br/>but reloading failed; offer retry through Collection"]
        Notice["PAGE · detail_page.dart<br/>BlocConsumer listener shows the message in a SnackBar<br/>Builder enables the Collect button again"]
        Collection["PAGE · presentation/pages/collection_page.dart<br/>Open My Collection to read the stored list<br/>CollectionStarted invokes GetCollection again<br/>BlocBuilder renders saved Pokemon"]
        State --> Notice
        ReadError --> Notice
        Notice -->|Open My Collection| Collection
    end

    Saving --> UseCase
    UseCase -->|same interface method runs this implementation| Repo
    Insert --> Interpret
    Skip --> Interpret
    Failure --> Interpret
    Interpret --> Outcome
    SaveError --> Notice
    Reload --> Get
    ReadBack -->|Right list| State
    ReadBack -->|Left failure| ReadError

    classDef presentation fill:#DBEAFE,stroke:#1D4ED8,color:#172554,stroke-width:2px;
    classDef domain fill:#DCFCE7,stroke:#15803D,color:#14532D,stroke-width:2px;
    classDef data fill:#FFEDD5,stroke:#C2410C,color:#7C2D12,stroke-width:2px;
    class Detail,Event,Saving,Outcome,SaveError,Reload,State,ReadError,Notice,Collection presentation;
    class Entity,UseCase,Contract,Interpret,Get,ReadBack domain;
    class Repo,Local,Mapper,DB,Duplicate,Insert,Skip,Failure,ReadRepo data;
```

## Domain explained with one Pikachu

1. **Input:** the use case receives `Pokemon(apiId: 25, name: 'pikachu', ...)`. It does not search again or read the page's text field.
2. **Contract:** `CollectionRepository.addIfAbsent` guarantees that ID 25 will be added once without overwriting a saved entry.
3. **Delegation:** `CollectPokemon` asks the repository through that domain interface. The actual object is `CollectionRepositoryImpl`.
4. **Duplicate safety:** SQLite enforces the primary key atomically. There is no unsafe “check, then insert” gap. Domain defines the required behavior; data implements it.
5. **Business meaning:** the use case translates the storage Boolean into `CollectResult.added` or `CollectResult.alreadyCollected`.
6. **Failures:** a storage failure remains `Left(CollectionFailure.storageUnavailable)`. It never becomes “added.”
7. **Read use case:** `GetCollection` represents reading the collection. It delegates to `getAll` without adding SQL or UI rules.
8. **UI:** the Bloc chooses loading/saving flags and messages. The use cases do not display SnackBars or navigate.

| Operation | Contract | Domain result |
| --- | --- | --- |
| First collect of ID 25 | `Right(true)` | `Right(CollectResult.added)` |
| Collect ID 25 again | `Right(false)` | `Right(CollectResult.alreadyCollected)` |
| Database unavailable | `Left(storageUnavailable)` | Same failure; allow retry. |

## Why saved Pokémon survive restart

At startup, `lib/main.dart` awaits `configureDependencies()`. `lib/core/di/storage_module.dart` opens SQLite before the app starts. Existing version-1 data is reopened, not reseeded or deleted.

After restarting, opening My Collection sends `CollectionStarted`. The Bloc calls `GetCollection`, whose repository reads the file and returns domain entities. This read does not depend on PokéAPI.

Pokémon data persists; portrait image files are not cached by this feature. Uninstalling the app or clearing its data removes the local database.
