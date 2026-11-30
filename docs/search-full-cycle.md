# Pokémon Search: from button tap to result

> Historical: this diagram describes the offline Search milestone and
> references pages removed by the current dashboard. See
> [current Search flow](search-control-flow.md).

At startup, `lib/main.dart` connects the page, Bloc, use case, and offline repository. The diagram starts when the user submits a name. File paths are relative to `lib/features/pokemon/`.

```mermaid
flowchart TD
    subgraph Input["1 · Presentation | Receive the search"]
        Page["presentation/pages/search_page.dart<br/>Read the text and send SearchSubmitted"]
        Bloc["presentation/bloc/pokemon_bloc.dart<br/>Emit SearchLoading and call SearchPokemon"]
        Page --> Bloc
    end

    subgraph Rules["2 · Domain | Validate the name"]
        Clean["domain/usecases/search_pokemon.dart<br/>Trim spaces and convert to lowercase"]
        Blank{"Is the name blank?"}
        Clean --> Blank
    end

    subgraph Lookup["3 · Data | Look up the name"]
        Match{"data/repositories/demo_pokemon_repository.dart<br/>Does the name equal pikachu?"}
    end

    subgraph Output["4 · Presentation | Display the result"]
        State["presentation/bloc/pokemon_bloc.dart<br/>Success: emit SearchFound<br/>Failure: emit SearchFailed"]
        View["presentation/pages/search_page.dart<br/>BlocBuilder displays the Pokémon or an error message"]
        State --> View
    end

    Bloc --> Clean
    Blank -->|Yes: emptyName| State
    Blank -->|No: call findByName| Match
    Match -->|Yes: Pokémon 25| State
    Match -->|No: notFound| State
```

The use case passes the repository result back to the Bloc unchanged. `domain/repositories/pokemon_repository.dart` defines the lookup contract. `domain/entities/pokemon.dart` defines the result's ID and name.

| Input | Decision | Screen output |
| --- | --- | --- |
| `" PIKACHU "` | Normalized name matches the offline entry. | `#25 pikachu` |
| `"pika"` | The repository finds no exact match. | `Pokémon not found.` |
| `"   "` | The use case rejects blank input before lookup. | `Enter a Pokémon name.` |
