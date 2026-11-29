import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokemon_app/main.dart';

import 'fakes/fake_pokemon_repository.dart';
import 'fakes/fake_collection_repository.dart';

void main() {
  testWidgets('looks up the normalized name only after submit', (tester) async {
    await tester.pumpWidget(
      MainApp(
        repository: FakePokemonRepository(),
        collectionRepository: FakeCollectionRepository(),
      ),
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Collect Pokémon'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), ' PIKACHU ');
    await tester.pumpAndSettle();
    expect(find.text('#25 pikachu'), findsNothing);
    await tester.tap(find.widgetWithText(FilledButton, 'Search'));
    await tester.pumpAndSettle();
    expect(find.text('#25 pikachu'), findsOneWidget);
  });

  testWidgets('does not treat a partial name as an exact match', (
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
    await tester.enterText(find.byType(TextField), 'pika');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.text('Pokémon not found.'), findsOneWidget);
  });
}
