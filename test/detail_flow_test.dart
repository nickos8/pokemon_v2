import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokemon_app/main.dart';

import 'fakes/fake_pokemon_repository.dart';
import 'fakes/fake_collection_repository.dart';

void main() {
  testWidgets('opens returned Pokémon details without another lookup', (
    tester,
  ) async {
    final repository = FakePokemonRepository();
    await tester.pumpWidget(
      MainApp(
        repository: repository,
        collectionRepository: FakeCollectionRepository(),
      ),
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Collect Pokémon'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'pikachu');
    await tester.tap(find.widgetWithText(FilledButton, 'Search'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('#25 pikachu'));
    await tester.pumpAndSettle();
    expect(find.text('ELECTRIC'), findsOneWidget);
    for (final label in [
      'HP',
      'Attack',
      'Defense',
      'Special Attack',
      'Special Defense',
      'Speed',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text('90'), findsOneWidget);
    expect(repository.calls, 1);
  });

  testWidgets('blank search skips repository', (tester) async {
    final repository = FakePokemonRepository();
    await tester.pumpWidget(
      MainApp(
        repository: repository,
        collectionRepository: FakeCollectionRepository(),
      ),
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Collect Pokémon'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '   ');
    await tester.tap(find.widgetWithText(FilledButton, 'Search'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a Pokémon name.'), findsOneWidget);
    expect(repository.calls, 0);
  });

  testWidgets('service failure does not claim Pokémon is missing', (
    tester,
  ) async {
    await tester.pumpWidget(
      MainApp(
        repository: FakePokemonRepository(),
        collectionRepository: FakeCollectionRepository(),
      ),
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Collect Pokémon'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'offline');
    await tester.tap(find.widgetWithText(FilledButton, 'Search'));
    await tester.pumpAndSettle();
    expect(
      find.text('Unable to reach PokéAPI. Please try again.'),
      findsOneWidget,
    );
    expect(find.text('Pokémon not found.'), findsNothing);
  });
}
