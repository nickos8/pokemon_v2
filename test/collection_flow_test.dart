import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/collection_stats_sheet.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/collection_widget.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/search_widget.dart';
import 'package:pokemon_app/main.dart';

import 'fakes/fake_collection_repository.dart';
import 'fakes/fake_pokemon_repository.dart';

const savedPikachu = Pokemon(
  apiId: 25,
  name: 'pikachu',
  types: ['electric'],
  hp: 35,
  attack: 55,
  defense: 40,
  specialAttack: 50,
  specialDefense: 50,
  speed: 90,
);

Future<void> showCollection(
  WidgetTester tester,
  FakeCollectionRepository collection,
  FakePokemonRepository catalog,
) async {
  await tester.pumpWidget(
    MainApp(repository: catalog, collectionRepository: collection),
  );
  await tester.pumpAndSettle();
}

Future<void> closeSheetIfOpen(WidgetTester tester) async {
  final sheet = find.byType(BottomSheet);
  if (sheet.evaluate().isNotEmpty) {
    Navigator.of(tester.element(sheet.last)).pop();
    await tester.pumpAndSettle();
  }
}

Future<void> openPikachuSheet(WidgetTester tester) async {
  await closeSheetIfOpen(tester);
  final card = find.descendant(
    of: find.byType(CollectionWidget),
    matching: find.text('pikachu'),
  );
  await tester.ensureVisible(card);
  await tester.pumpAndSettle();
  await tester.tap(card);
  await tester.pumpAndSettle();
}

Future<void> tapSheetButton(WidgetTester tester, String label) async {
  final button = find.widgetWithText(FilledButton, label);
  await tester.ensureVisible(button.last);
  await tester.pumpAndSettle();
  await tester.tap(button.last);
  await tester.pumpAndSettle();
}

Future<void> editPikachuStats(WidgetTester tester) async {
  await openPikachuSheet(tester);
  await tapSheetButton(tester, 'Edit');
}

Future<void> enterStat(WidgetTester tester, String label, String value) async {
  final field = find.widgetWithText(TextFormField, label);
  await tester.ensureVisible(field);
  await tester.enterText(field, value);
}

Future<void> saveStats(WidgetTester tester) async {
  await tester.tap(find.widgetWithText(FilledButton, 'Save changes'));
  await tester.pumpAndSettle();
}

Future<void> openPikachu(
  WidgetTester tester,
  FakePokemonRepository catalog,
  FakeCollectionRepository collection,
) async {
  await tester.pumpWidget(
    MainApp(repository: catalog, collectionRepository: collection),
  );
  await tester.enterText(find.byType(TextField), 'pikachu');
  await tester.tap(find.byTooltip('Search').last);
      await tester.pumpAndSettle();
  await tester.pumpAndSettle();
  await tester.tap(find.text('pikachu').last);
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
      expect(find.text('Added to your collection.'), findsWidgets);
      expect(find.text('pikachu'), findsWidgets);
      expect(find.text('ELECTRIC'), findsNothing);
      expect(collection.saved.length, 1);
      expect(catalog.calls, 1);
    },
  );

  testWidgets('collection renders as photo+name grid cards only', (
    tester,
  ) async {
    final collection = FakeCollectionRepository()..saved[25] = savedPikachu;
    await showCollection(tester, collection, FakePokemonRepository());
    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('pikachu'), findsOneWidget);
    expect(find.text('ELECTRIC'), findsNothing);
    expect(find.byTooltip('Edit stats for pikachu'), findsNothing);
    expect(find.byTooltip('Remove pikachu'), findsNothing);
    expect(find.text('HP'), findsNothing);
  });

  testWidgets('collection card tap opens stats bottom sheet with actions', (
    tester,
  ) async {
    final collection = FakeCollectionRepository()..saved[25] = savedPikachu;
    await showCollection(tester, collection, FakePokemonRepository());
    await openPikachuSheet(tester);
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text('PIKACHU'), findsWidgets);
    expect(find.text('HP'), findsWidgets);
    expect(find.text('35'), findsWidgets);
    expect(find.widgetWithText(FilledButton, 'Edit'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Delete'), findsOneWidget);

    await tapSheetButton(tester, 'Edit');
    expect(find.byType(AlertDialog), findsOneWidget);
  });

  testWidgets('duplicate collect displays notice and keeps one entry', (
    tester,
  ) async {
    final collection = FakeCollectionRepository();
    await openPikachu(tester, FakePokemonRepository(), collection);
    await tester.tap(find.widgetWithText(FilledButton, 'Collect'));
    await tester.pumpAndSettle();
    final pikachu = find
        .descendant(
          of: find.byType(SearchWidget),
          matching: find.text('pikachu'),
        )
        .last;
    await tester.ensureVisible(pikachu);
    await tester.pumpAndSettle();
    await tester.tap(pikachu);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.widgetWithText(FilledButton, 'Collect'));
    await tester.tap(find.widgetWithText(FilledButton, 'Collect'));
    await tester.pumpAndSettle();
    expect(find.text('Already in your collection.'), findsWidgets);
    expect(collection.saved.length, 1);
  });

  testWidgets('failed save displays error and allows retry', (tester) async {
    final collection = FakeCollectionRepository()..failWrites = true;
    await openPikachu(tester, FakePokemonRepository(), collection);
    await tester.tap(find.widgetWithText(FilledButton, 'Collect'));
    await tester.pumpAndSettle();
    expect(
      find.text('Unable to save Pokémon. Please try again.'),
      findsWidgets,
    );
    expect(collection.saved, isEmpty);
    collection.failWrites = false;
    await tester.tap(find.widgetWithText(FilledButton, 'Collect'));
    await tester.pumpAndSettle();
    expect(find.text('Added to your collection.'), findsWidgets);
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
    final reload = find.byTooltip('Reload collection');
    await tester.ensureVisible(reload);
    await tester.pumpAndSettle();
    await tester.tap(reload);
    await tester.pumpAndSettle();
    expect(
      find.text('No collected Pokémon yet. Search and collect one!'),
      findsOneWidget,
    );
  });

  testWidgets(
    'edit prefills and saves all six stats without a catalog lookup',
    (tester) async {
      final collection = FakeCollectionRepository()..saved[25] = savedPikachu;
      final catalog = FakePokemonRepository();
      await showCollection(tester, collection, catalog);
      await editPikachuStats(tester);
      const original = {
        'HP': '35',
        'Attack': '55',
        'Defense': '40',
        'Special Attack': '50',
        'Special Defense': '50',
        'Speed': '90',
      };
      expect(find.byType(TextFormField), findsNWidgets(6));
      expect(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('PIKACHU'),
        ),
        findsOneWidget,
      );
      for (final entry in original.entries) {
        final field = find.descendant(
          of: find.widgetWithText(TextFormField, entry.key),
          matching: find.byType(TextField),
        );
        expect(tester.widget<TextField>(field).controller!.text, entry.value);
      }
      const values = {
        'HP': '0',
        'Attack': '101',
        'Defense': '102',
        'Special Attack': '103',
        'Special Defense': '104',
        'Speed': '105',
      };
      for (final entry in values.entries) {
        await enterStat(tester, entry.key, entry.value);
      }
      await saveStats(tester);
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Stats updated.'), findsOneWidget);
      expect(
        collection.saved[25],
        const Pokemon(
          apiId: 25,
          name: 'pikachu',
          types: ['electric'],
          hp: 0,
          attack: 101,
          defense: 102,
          specialAttack: 103,
          specialDefense: 104,
          speed: 105,
        ),
      );
      expect(catalog.calls, 0);
      await closeSheetIfOpen(tester);
      await openPikachuSheet(tester);
      expect(find.text('105'), findsWidgets);
    },
  );

  testWidgets('invalid input cannot save and all six fields validate', (
    tester,
  ) async {
    final collection = FakeCollectionRepository()..saved[25] = savedPikachu;
    await showCollection(tester, collection, FakePokemonRepository());
    await editPikachuStats(tester);
    const invalid = {
      'HP': '',
      'Attack': '-1',
      'Defense': '1.5',
      'Special Attack': 'abc',
      'Special Defense': '0x10',
      'Speed': '99999999999999999999999999999',
    };
    for (final entry in invalid.entries) {
      await enterStat(tester, entry.key, entry.value);
    }
    await saveStats(tester);
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(
      find.text('Enter a whole number of zero or more.'),
      findsNWidgets(6),
    );
    expect(collection.writeCalls, 0);
    expect(collection.saved[25], savedPikachu);
  });

  testWidgets('canceling an edit leaves saved stats intact', (tester) async {
    final collection = FakeCollectionRepository()..saved[25] = savedPikachu;
    await showCollection(tester, collection, FakePokemonRepository());
    await editPikachuStats(tester);
    await enterStat(tester, 'HP', '999');
    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(collection.writeCalls, 0);
    await editPikachuStats(tester);
    expect(find.text('35'), findsWidgets);
    expect(find.text('999'), findsNothing);
  });

  testWidgets('failed stat save keeps saved values and allows retry', (
    tester,
  ) async {
    final collection = FakeCollectionRepository()
      ..saved[25] = savedPikachu
      ..failUpdates = true;
    await showCollection(tester, collection, FakePokemonRepository());
    await editPikachuStats(tester);
    await enterStat(tester, 'Attack', '777');
    await saveStats(tester);
    expect(
      find.text('Unable to update stats. Please try again.'),
      findsOneWidget,
    );
    expect(collection.saved[25], savedPikachu);
    collection.failUpdates = false;
    await editPikachuStats(tester);
    await enterStat(tester, 'Attack', '777');
    await saveStats(tester);
    expect(find.text('Stats updated.'), findsOneWidget);
    expect(collection.saved[25]!.attack, 777);
  });

  testWidgets(
    'remove requires confirmation and removes only the selected row',
    (tester) async {
      final collection = FakeCollectionRepository()
        ..saved[25] = savedPikachu
        ..saved[1] = const Pokemon(apiId: 1, name: 'bulbasaur');
      final catalog = FakePokemonRepository();
      await showCollection(tester, collection, catalog);
      await openPikachuSheet(tester);
      await tapSheetButton(tester, 'Delete');
      expect(find.text('Remove Pokémon?'), findsOneWidget);
      expect(collection.writeCalls, 0);
      await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('pikachu'), findsWidgets);
      expect(collection.writeCalls, 0);
      await tapSheetButton(tester, 'Delete');
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Remove'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(CollectionWidget),
          matching: find.text('pikachu'),
        ),
        findsNothing,
      );
      expect(find.text('bulbasaur'), findsOneWidget);
      expect(find.text('Removed from your collection.'), findsOneWidget);
      expect(collection.saved.keys, [1]);
      expect(catalog.calls, 0);
    },
  );

  testWidgets(
    'failed removal keeps the row and retry can empty the collection',
    (tester) async {
      final collection = FakeCollectionRepository()
        ..saved[25] = savedPikachu
        ..failRemovals = true;
      await showCollection(tester, collection, FakePokemonRepository());
      await openPikachuSheet(tester);
      await tapSheetButton(tester, 'Delete');
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Remove'));
      await tester.pumpAndSettle();
      expect(find.text('pikachu'), findsWidgets);
      expect(
        find.text('Unable to remove Pokémon. Please try again.'),
        findsOneWidget,
      );
      expect(find.byType(CollectionStatsSheet), findsNothing);
      collection.failRemovals = false;
      await openPikachuSheet(tester);
      await tapSheetButton(tester, 'Delete');
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Remove'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(CollectionWidget),
          matching: find.text('pikachu'),
        ),
        findsNothing,
      );
      expect(
        find.text('No collected Pokémon yet. Search and collect one!'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'collection edits remain local while searches show official stats',
    (tester) async {
      final collection = FakeCollectionRepository()..saved[25] = savedPikachu;
      final catalog = FakePokemonRepository();
      await showCollection(tester, collection, catalog);
      await editPikachuStats(tester);
      await enterStat(tester, 'Attack', '777');
      await saveStats(tester);
      await closeSheetIfOpen(tester);
      await tester.ensureVisible(find.byType(TextField));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'pikachu');
      final searchButton = find.byTooltip('Search').last;
      await tester.ensureVisible(searchButton);
      await tester.pumpAndSettle();
      await tester.tap(searchButton);
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();
      final search = find.byType(SearchWidget);
      expect(
        find.descendant(
          of: search,
          matching: find.byTooltip('Edit stats for pikachu'),
        ),
        findsNothing,
      );
      expect(
        find.descendant(of: search, matching: find.byTooltip('Remove pikachu')),
        findsNothing,
      );
      final searchResult = find
          .descendant(of: search, matching: find.text('pikachu'))
          .last;
      await tester.ensureVisible(searchResult);
      await tester.pumpAndSettle();
      await tester.tap(searchResult);
      await tester.pumpAndSettle();
      expect(find.text('55'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(DraggableScrollableSheet),
          matching: find.text('777'),
        ),
        findsNothing,
      );
      await tester.ensureVisible(find.widgetWithText(FilledButton, 'Collect'));
      await tester.tap(find.widgetWithText(FilledButton, 'Collect'));
      await tester.pumpAndSettle();
      expect(collection.saved[25]!.attack, 777);
      expect(catalog.calls, 1);
      final collectionTile = find.descendant(
        of: find.byType(CollectionWidget),
        matching: find.text('pikachu'),
      );
      await tester.ensureVisible(collectionTile);
      await tester.pumpAndSettle();
      await tester.tap(collectionTile);
      await tester.pumpAndSettle();
      expect(find.text('777'), findsWidgets);
    },
  );

  testWidgets('failed reload locks editing until saved values are loaded', (
    tester,
  ) async {
    final collection = FakeCollectionRepository()..saved[25] = savedPikachu;
    await showCollection(tester, collection, FakePokemonRepository());
    await editPikachuStats(tester);
    await enterStat(tester, 'HP', '100');
    collection.failReads = true;
    await saveStats(tester);
    expect(find.byType(AlertDialog), findsNothing);
    expect(collection.saved[25]!.hp, 100);
    expect(find.byType(CollectionStatsSheet), findsNothing);

    await openPikachuSheet(tester);
    final editButton = find.widgetWithText(FilledButton, 'Edit');
    expect(tester.widget<FilledButton>(editButton).onPressed, isNull);

    await closeSheetIfOpen(tester);
    final reload = find.byTooltip('Reload collection');
    await tester.ensureVisible(reload);
    await tester.pumpAndSettle();
    await tester.tap(reload);
    await tester.pumpAndSettle();
    expect(
      find.text('Unable to load collection. Please try again.'),
      findsOneWidget,
    );

    await openPikachuSheet(tester);
    expect(
      tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Edit'))
          .onPressed,
      isNull,
    );
    await closeSheetIfOpen(tester);

    collection.failReads = false;
    final reloadAgain = find.byTooltip('Reload collection');
    await tester.ensureVisible(reloadAgain);
    await tester.pumpAndSettle();
    await tester.tap(reloadAgain);
    await tester.pumpAndSettle();

    await openPikachuSheet(tester);
    expect(
      tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Edit'))
          .onPressed,
      isNotNull,
    );
    await tapSheetButton(tester, 'Edit');
    expect(find.text('100'), findsWidgets);
    await enterStat(tester, 'Attack', '200');
    await saveStats(tester);
    expect(collection.saved[25]!.hp, 100);
    expect(collection.saved[25]!.attack, 200);
  });

  testWidgets(
    'stat form remains usable on a narrow phone with keyboard inset',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      tester.view.viewInsets = const FakeViewPadding(bottom: 220);
      addTearDown(tester.view.reset);
      final collection = FakeCollectionRepository()..saved[25] = savedPikachu;
      await showCollection(tester, collection, FakePokemonRepository());
      await tester.scrollUntilVisible(
        find.text('My Collection'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await editPikachuStats(tester);
      await enterStat(tester, 'Speed', '222');
      await saveStats(tester);
      expect(tester.takeException(), isNull);
      expect(collection.saved[25]!.speed, 222);
    },
  );
}
