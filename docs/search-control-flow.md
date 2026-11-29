# Search: top-down control flow

This describes the current live PokéAPI feature. Feature file paths start at `lib/features/pokemon/`.

**Blue: PRESENTATION. Green: DOMAIN. Orange: DATA. Gray: external service.**

Solid arrows trace execution or returned values. Dotted arrows show a type dependency, not an extra runtime call.

```mermaid
flowchart TD
    subgraph P1["1 · PRESENTATION — PAGE, EVENT, BLOC, STATE"]
        Page["PAGE · presentation/pages/search_page.dart<br/>User enters a name and presses Search<br/>submit reads controller.text"]
        Event["EVENT · presentation/bloc/pokemon_bloc.dart<br/>SearchSubmitted carries the original text"]
        Loading["BLOC / STATE · presentation/bloc/pokemon_bloc.dart<br/>Emit SearchLoading; BlocBuilder shows progress<br/>Await search with event.name"]
        Page --> Event --> Loading
    end

    subgraph D1["2 · DOMAIN — WHAT THE APP NEEDS"]
        UseCase["USE CASE · domain/usecases/search_pokemon.dart<br/>SearchPokemon.call receives the raw String"]
        Clean["USE CASE · search_pokemon.dart<br/>Trim spaces and convert to lowercase<br/>Example: ' PIKACHU ' becomes 'pikachu'"]
        Blank{"USE CASE · input validation<br/>Is the cleaned name empty?"}
        Empty["DOMAIN RESULT<br/>Left with SearchFailure.emptyName<br/>Skip repository and network"]
        Call["USE CASE · search_pokemon.dart<br/>Call repository.findByName with the cleaned name"]
        Contract["REPOSITORY CONTRACT · domain/repositories/pokemon_repository.dart<br/>Declares findByName(String)<br/>Promises Future of Either: SearchFailure OR Pokemon<br/>Has no HTTP code and performs no lookup itself"]
        UseCase --> Clean --> Blank
        Blank -->|Yes| Empty
        Blank -->|No| Call
        Call -.->|repository field has this interface type| Contract
    end

    subgraph Data["3 · DATA — HOW THE APP GETS THE ANSWER"]
        Repository["REPOSITORY IMPLEMENTATION · data/repositories/pokemon_repository_impl.dart<br/>The runtime object behind the domain interface<br/>Calls the remote data source inside try/catch"]
        Remote["DATA SOURCE · data/datasources/pokemon_remote_data_source.dart<br/>Encode the name into the request path<br/>Dio GET https://pokeapi.co/api/v2/pokemon/name"]
        API["EXTERNAL · PokéAPI<br/>Return JSON or an HTTP/network error"]
        Parse["DTO · data/models/pokemon_model.dart<br/>fromJson parses JSON<br/>toEntity maps types, six named stats, ID, name, and portrait"]
        Good["REPOSITORY RESULT<br/>Right with the domain Pokemon"]
        Bad["REPOSITORY ERROR MAPPING<br/>HTTP 404: Left with notFound<br/>Network, timeout, other HTTP, malformed data:<br/>Left with serviceUnavailable"]
        Repository --> Remote --> API
        API -->|Successful response| Parse
        Parse -->|Valid model and mapping| Good
        API -->|Request error| Bad
        Parse -->|Parsing or mapping error| Bad
        Repository -.->|implements| Contract
    end

    subgraph D2["4 · DOMAIN — RETURN DOMAIN DATA, NOT JSON"]
        Entity["ENTITY · domain/entities/pokemon.dart<br/>Contains ID, name, types, six stats, and portrait URL<br/>Knows nothing about Dio or JSON"]
        Back["USE CASE · domain/usecases/search_pokemon.dart<br/>Return the repository answer unchanged<br/>Does not format widgets or choose screen text"]
    end

    subgraph P2["5 · PRESENTATION — STATE AND SCREEN"]
        Fold["BLOC · presentation/bloc/pokemon_bloc.dart<br/>await finishes; ignore an older request's result<br/>For the current request, fold the Either"]
        Found["STATE · SearchFound carries Pokemon"]
        Failed["STATE · SearchFailed carries SearchFailure"]
        Result["PAGE · presentation/pages/search_page.dart<br/>BlocBuilder displays a tappable result<br/>Example: #25 pikachu"]
        Error["PAGE · presentation/pages/search_page.dart<br/>emptyName: Enter a Pokémon name.<br/>notFound: Pokémon not found.<br/>serviceUnavailable: Unable to reach PokéAPI. Please try again."]
        Detail["PAGE · presentation/pages/detail_page.dart<br/>Tap the result to inspect the same Pokemon<br/>No second Pokémon JSON request"]
        Fold -->|Right| Found --> Result -->|Tap| Detail
        Fold -->|Left| Failed --> Error
    end

    Loading --> UseCase
    Call -->|same method call runs this implementation| Repository
    Parse -.->|constructs this domain value| Entity
    Good --> Back
    Bad --> Back
    Back --> Fold
    Empty --> Fold

    classDef presentation fill:#DBEAFE,stroke:#1D4ED8,color:#172554,stroke-width:2px;
    classDef domain fill:#DCFCE7,stroke:#15803D,color:#14532D,stroke-width:2px;
    classDef data fill:#FFEDD5,stroke:#C2410C,color:#7C2D12,stroke-width:2px;
    classDef external fill:#F1F5F9,stroke:#475569,color:#0F172A;
    class Page,Event,Loading,Fold,Found,Failed,Result,Error,Detail presentation;
    class UseCase,Clean,Blank,Empty,Call,Contract,Entity,Back domain;
    class Repository,Remote,Parse,Good,Bad data;
    class API external;
```

## Domain explained without skipping the contract

1. **Entity:** `Pokemon` describes the data the app understands, independent of the API's JSON format.
2. **Use case:** `SearchPokemon` represents one action. It normalizes the name and rejects blank input.
3. **Repository contract:** `PokemonRepository` declares the lookup capability required by that action. It promises an answer, not a particular source.
4. **Runtime implementation:** `PokemonRepositoryImpl` is passed to `SearchPokemon` through the composition root in `lib/main.dart`. Calling `repository.findByName` executes that implementation. The interface and implementation are not two sequential lookups.
5. **Return:** the use case returns an `Either<SearchFailure, Pokemon>`. `Left` contains the failure; `Right` contains a successful Pokémon. The Bloc, not domain, chooses the screen state.

`SearchPokemon` imports the domain interface, never the data implementation. Generated DI registers the production implementations. `main.dart` retrieves both domain repositories and constructs the use cases and Blocs above the app's navigation.

| Input | Domain action | Data action | Final UI |
| --- | --- | --- | --- |
| `" PIKACHU "` | Normalize to `pikachu`. | Fetch `/pokemon/pikachu`. | `#25 pikachu` if successful. |
| `"not-a-pokemon"` | Nonblank, so call the repository. | Map HTTP 404 to `notFound`. | `Pokémon not found.` |
| `"   "` | Return `emptyName`. | No call. | `Enter a Pokémon name.` |
| Any valid name while offline | Normalize, then call the repository. | Map connection failure to `serviceUnavailable`. | Service error, not “not found.” |

The detail portrait may make a separate image request. Search does not save a collection entry; see [the Collect diagram](collect-control-flow.md).
