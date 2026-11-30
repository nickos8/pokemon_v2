# What happens when I press Search?

> Historical: this diagram describes the offline Search milestone and
> references pages removed by the current dashboard. See
> [current Search flow](search-control-flow.md).

This diagram traces the offline Search milestone. Typing changes the text field; only submitting starts the lookup.

```mermaid
flowchart TD
    Tap["Tap Search or submit from the keyboard"]
    Tap --> Page["SearchPage.submit reads controller.text<br/>and sends SearchSubmitted with the original text"]
    Page --> Bloc["PokemonBloc emits SearchLoading<br/>and calls SearchPokemon with event.name"]
    Bloc --> Clean["SearchPokemon trims spaces and lowercases the name"]
    Clean --> Blank{"Is the name empty?"}
    Blank -->|Yes| Empty["Return Left: emptyName<br/>Skip the repository"]
    Blank -->|No| Lookup["Call repository.findByName with the cleaned name"]
    Lookup --> Match{"DemoPokemonRepository:<br/>is the name exactly pikachu?"}
    Match -->|Yes| Hit["Return Right: Pokemon with apiId 25 and name pikachu"]
    Match -->|No| Miss["Return Left: notFound"]
    Hit --> Fold["Back in PokemonBloc: result.fold turns the result into a state"]
    Miss --> Fold
    Empty --> Fold
    Fold -->|Right| Found["SearchFound carries the Pokemon"]
    Fold -->|Left| Failed["SearchFailed carries the reason"]
    Found --> Show["BlocBuilder displays: #25 pikachu"]
    Failed --> Msg["BlocBuilder displays: Enter a Pokémon name.<br/>or: Pokémon not found."]
```

## Files to open beside the diagram

| File | What to look for |
| --- | --- |
| [`main.dart`](../lib/main.dart) | Startup wiring. It gives `SearchPokemon` a `DemoPokemonRepository` and provides the Bloc to the page. This happens before the tap. |
| [`search_page.dart`](../lib/features/pokemon/presentation/pages/search_page.dart) | `onPressed: submit` starts the flow. `BlocBuilder` renders the resulting states, including a progress indicator for `SearchLoading`. |
| [`pokemon_bloc.dart`](../lib/features/pokemon/presentation/bloc/pokemon_bloc.dart) | `on<SearchSubmitted>` receives the event. `await search(event.name)` gets the result. `fold` chooses the failure or success state. |
| [`search_pokemon.dart`](../lib/features/pokemon/domain/usecases/search_pokemon.dart) | `input.trim().toLowerCase()` normalizes the name. Blank input returns immediately; other names go to the repository. |
| [`pokemon_repository.dart`](../lib/features/pokemon/domain/repositories/pokemon_repository.dart) | Declares the lookup contract and failure reasons. This interface is not an extra runtime step. |
| [`demo_pokemon_repository.dart`](../lib/features/pokemon/data/repositories/demo_pokemon_repository.dart) | Implements the lookup with an exact comparison against `pikachu`. No network or database call occurs. |
| [`pokemon.dart`](../lib/features/pokemon/domain/entities/pokemon.dart) | Defines `Pokemon`, the value the repository returns on success. The UI reads its `apiId` and `name`. |

**Trace it aloud:** “The page sends what I typed. The use case decides what to look up. The repository answers. The Bloc turns the answer into a state, and the page displays it.”
