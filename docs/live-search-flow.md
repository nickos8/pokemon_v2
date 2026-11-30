# Live Pokémon Search: full control flow

> Historical: this diagram describes the API-only milestone before the
> widget dashboard refactor. It references deleted page files. See the
> [current Search flow](search-control-flow.md) and
> [current Collect/Add flow](collect-control-flow.md).

This diagram describes the API version, not the older offline demo.
Paths inside the feature begin at `lib/features/pokemon/`.
Colors identify layers; each box also names its role for black-and-white viewing.
Solid arrows show runtime flow. Dotted arrows show contracts and data definitions, not additional method calls.

```mermaid
flowchart TD
    subgraph Setup["0 · APPLICATION SETUP"]
        Start["APP · lib/main.dart<br/>configureDependencies registers the object graph"]
        DI["DI · lib/core/di/network_module.dart<br/>Creates Dio with the PokéAPI URL and timeouts<br/>Registers SearchPokemon using the repository interface"]
        Provider["APP · lib/main.dart<br/>BlocProvider obtains PokemonBloc from getIt<br/>SearchPage starts with SearchIdle"]
        Start --> DI --> Provider
    end

    subgraph Input["1 · PRESENTATION — PAGE, EVENT, BLOC"]
        Click["PAGE · presentation/pages/search_page.dart<br/>User enters a name and presses Search"]
        Event["EVENT · presentation/bloc/pokemon_bloc.dart<br/>SearchSubmitted carries the original text"]
        Bloc["BLOC · presentation/bloc/pokemon_bloc.dart<br/>emit SearchLoading, then await search with event.name"]
        Click --> Event --> Bloc
    end

    subgraph Domain["2 · DOMAIN — USE CASE AND REPOSITORY CONTRACT"]
        UseCase["USE CASE · domain/usecases/search_pokemon.dart<br/>Trim spaces and lowercase the name"]
        Blank{"USE CASE<br/>Is the cleaned name blank?"}
        Empty["RESULT · Left with emptyName<br/>Do not call the repository"]
        Call["USE CASE · call repository.findByName with the cleaned name"]
        Contract["REPOSITORY INTERFACE · domain/repositories/pokemon_repository.dart<br/>Promises a Future containing a Pokémon or SearchFailure<br/>Contains no HTTP or lookup implementation"]
        UseCase --> Blank
        Blank -->|Yes| Empty
        Blank -->|No| Call
        Call -.->|depends on| Contract
    end

    subgraph Data["3 · DATA — IMPLEMENTATION, HTTP, DTO"]
        Repo["REPOSITORY IMPLEMENTATION · data/repositories/pokemon_repository_impl.dart<br/>Implements the domain contract<br/>Calls the remote data source inside try/catch"]
        Remote["DATA SOURCE · data/datasources/pokemon_remote_data_source.dart<br/>Dio GET /pokemon/name with the encoded name"]
        API["EXTERNAL SERVICE · PokéAPI<br/>Returns JSON or an HTTP/network error"]
        Outcome{"Did the request and JSON parsing succeed?"}
        DTO["DTO · data/models/pokemon_model.dart<br/>fromJson parses the response<br/>toEntity maps ID, name, types, six stats and portrait"]
        Fail["ERROR MAPPING · pokemon_repository_impl.dart<br/>HTTP 404: Left with notFound<br/>Other failures: Left with serviceUnavailable"]
        Success["RESULT · Right with the domain Pokemon"]
        Repo --> Remote --> API --> Outcome
        Outcome -->|Yes| DTO --> Success
        Outcome -->|No| Fail
        Repo -.->|implements| Contract
    end

    subgraph Return["4 · DOMAIN — RETURN THE RESULT"]
        Back["USE CASE · domain/usecases/search_pokemon.dart<br/>Return the repository answer unchanged"]
        Entity["ENTITY · domain/entities/pokemon.dart<br/>Defines the ID, name, types, six stats and portrait URL"]
    end

    subgraph Render["5 · PRESENTATION — BLOC, STATE, PAGE"]
        Resume["BLOC · presentation/bloc/pokemon_bloc.dart<br/>await completes<br/>Discard stale results; fold the latest result into a state"]
        Found["STATE · SearchFound carries the Pokemon"]
        Failed["STATE · SearchFailed carries the reason"]
        ResultPage["PAGE · presentation/pages/search_page.dart<br/>BlocBuilder displays a tappable result<br/>Example: #4 charmander"]
        ErrorPage["PAGE · presentation/pages/search_page.dart<br/>emptyName: Enter a Pokémon name.<br/>notFound: Pokémon not found.<br/>serviceUnavailable: Unable to reach PokéAPI. Please try again."]
        Detail["PAGE · presentation/pages/detail_page.dart<br/>Tap the result to open Detail with the same Pokemon<br/>Show portrait, types and six stats<br/>No second Pokémon lookup"]
        Resume -->|Right| Found --> ResultPage -->|Tap result| Detail
        Resume -->|Left| Failed --> ErrorPage
    end

    Provider --> Click
    Bloc --> UseCase
    Call -->|runtime implementation| Repo
    Success --> Back
    Fail --> Back
    Empty --> Resume
    Back --> Resume
    DTO -.->|constructs| Entity

    classDef app fill:#F1F5F9,stroke:#475569,color:#0F172A,stroke-width:2px;
    classDef presentation fill:#DBEAFE,stroke:#1D4ED8,color:#172554,stroke-width:2px;
    classDef domain fill:#DCFCE7,stroke:#15803D,color:#14532D,stroke-width:2px;
    classDef data fill:#FFEDD5,stroke:#C2410C,color:#7C2D12,stroke-width:2px;
    class Start,DI,Provider,API app;
    class Click,Event,Bloc,Resume,Found,Failed,ResultPage,ErrorPage,Detail presentation;
    class UseCase,Blank,Empty,Call,Contract,Back,Entity domain;
    class Repo,Remote,Outcome,DTO,Fail,Success data;
```

## Important distinctions

- A **page** renders the UI and sends events. A **Bloc** processes events and emits **states**. A **use case** applies application rules.
- `PokemonRepository` is the domain contract, not a second lookup. At runtime, its `findByName` call executes `PokemonRepositoryImpl.findByName`.
- The request is HTTP, the response begins as JSON, the DTO parses that JSON, and `toEntity()` produces a domain `Pokemon`. Presentation never receives the DTO.
- `SearchLoading` maps to a progress indicator while the handler awaits its answer.
- Stat mapping uses names such as `hp` and `speed`, not positions in the response array.
- Generated `injection.config.dart` wires the production repository, use case, and Bloc. Tests pass their own fake repository.
- The portrait image URL makes its own image request. “No second lookup” means Detail does not fetch Pokémon JSON again.
- SQLite and collection actions are not implemented in this milestone.
