# Live search checkpoint

## Implemented

- Exact-name search calls PokéAPI through Dio.
- Freezed DTOs parse the JSON and map to the domain entity.
- HTTP 404 is distinct from service, network, timeout, and parsing failures.
- Detail opens with the existing search entity and shows all six stats.
- Generated DI creates the production repository, use case, and factory Bloc.
- The latest submitted search wins when requests overlap.

## Verified in this session

- `dart run build_runner build -d`: completed; generated DTO and DI files.
- `flutter analyze`: `No issues found!`.
- `flutter test --reporter expanded`: `+16: All tests passed!` after the review fix.
- `flutter run -d emulator-5554 --no-resident`: debug APK built, installed, and launched.
- On emulator `emulator-5554`, entered `charmander` and pressed Search. Android UI inspection showed `#4 charmander`.
- Tapped that result. Detail showed `FIRE`, HP 39, Attack 52, Defense 43, Special Attack 60, Special Defense 50, and Speed 65.

Artwork loading was not visually verified. JSON lookup and Detail labels were verified through Android UI inspection.

## Review

A fresh reviewer found that missing stats became zeroes rather than a parsing failure. A regression test reproduced the issue before the fix. DTO mapping now requires each named stat exactly once; repository error handling reports malformed data as `serviceUnavailable`.

## Decisions

- Use case DI registration stays in `core/di/network_module.dart`, keeping domain free of injectable annotations.
- `MainApp(repository: ...)` allows isolated widget tests without initializing global DI.
- The previous offline diagrams remain as historical study material. The current diagram is `docs/live-search-flow.md`.
- Work remains on `feature/live-pokemon-search`. No merge or push is authorized by this checkpoint.

## Next milestone

SQLite collection, followed by edit and confirmed deletion. These actions are not yet implemented.
