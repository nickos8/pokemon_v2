import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokemon_app/main.dart';

import 'fakes/fake_collection_repository.dart';
import 'fakes/fake_pokemon_repository.dart';

Future<void> openPikachu(
  WidgetTester tester,
  FakePokemonRepository catalog,
  FakeCollectionRepository collection,
) async {
  await tester.pumpWidget(
    MainApp(repository: catalog, collectionRepository: collection),
  );
  await tester.tap(find.widgetWithText(FilledButton, 'Collect Pokémon'));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextField), 'pikachu');
  await tester.tap(find.widgetWithText(FilledButton, 'Search'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('#25 pikachu'));
  await tester.pumpAndSettle();
  await tester.ensureVisible(find.widgetWithText(FilledButton, 'Collect'));
}

void main() {
  testWidgets(
    'collects from Detail and shows the saved entry without extra API calls',
    (tester) async {
      final catalog = FakePokemonRepository();
      final collection = FakeCollectionRepository();
      await openPikachu(tester, catalog, collection);
      await tester.tap(find.widgetWithText(FilledButton, 'Collect'));
      await tester.pumpAndSettle();
      expect(
        find.widgetWithText(FilledButton, 'Collect Pokémon'),
        findsOneWidget,
      );
      expect(find.text('Added to your collection.'), findsOneWidget);
      expect(find.text('#25 pikachu'), findsOneWidget);
      expect(find.text('ELECTRIC'), findsOneWidget);
      expect(collection.saved.length, 1);
      expect(catalog.calls, 1);
    },
  );

  testWidgets('duplicate collect displays notice and keeps one entry', (
    tester,
  ) async {
    final collection = FakeCollectionRepository();
    await openPikachu(tester, FakePokemonRepository(), collection);
    await tester.tap(find.widgetWithText(FilledButton, 'Collect'));
    await tester.pumpAndSettle();
    expect(
      find.widgetWithText(FilledButton, 'Collect Pokémon'),
      findsOneWidget,
    );

    await tester.tap(find.text('#25 pikachu'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Collect'));
    await tester.pumpAndSettle();

    expect(
      find.widgetWithText(FilledButton, 'Collect Pokémon'),
      findsOneWidget,
    );
    expect(find.text('Already in your collection.'), findsOneWidget);
    expect(collection.saved.length, 1);
  });

  testWidgets('failed save displays error and allows retry', (tester) async {
    final collection = FakeCollectionRepository()..failWrites = true;
    await openPikachu(tester, FakePokemonRepository(), collection);
    await tester.tap(find.widgetWithText(FilledButton, 'Collect'));
    await tester.pumpAndSettle();
    expect(
      find.text('Unable to save Pokémon. Please try again.'),
      findsOneWidget,
    );
    expect(collection.saved, isEmpty);
    collection.failWrites = false;
    await tester.tap(find.widgetWithText(FilledButton, 'Collect'));
    await tester.pumpAndSettle();
    expect(find.text('Added to your collection.'), findsOneWidget);
    expect(collection.saved.length, 1);
  });

  testWidgets('Collection starts empty and offers a retry when loading fails', (
    tester,
  ) async {
    final collection = FakeCollectionRepository()..failReads = true;
    await tester.pumpWidget(
      MainApp(
        repository: FakePokemonRepository(),
        collectionRepository: collection,
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Unable to load collection. Please try again.'),
      findsOneWidget,
    );
    collection.failReads = false;
    await tester.tap(find.byTooltip('Reload collection'));
    await tester.pumpAndSettle();
    expect(
      find.text('No collected Pokémon yet. Search and collect one!'),
      findsOneWidget,
    );
  });
}
