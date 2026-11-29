import 'package:filmo/core/network/api_failure.dart';
import 'package:filmo/features/collections/domain/collection_detail_entry.dart';
import 'package:filmo/features/collections/presentation/widgets/collection_items_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_collections_repository.dart';

void main() {
  late List<CollectionDetailEntry> removed;
  late int retries;

  setUp(() {
    removed = [];
    retries = 0;
  });

  Future<void> pumpView(
    WidgetTester tester,
    AsyncValue<List<CollectionDetailEntry>> items, {
    Object? removeError,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CollectionItemsView(
            items: items,
            onRefresh: () async {},
            onRetry: () => retries++,
            onRemove: (item) async {
              if (removeError != null) throw removeError;
              removed.add(item);
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> askRemove(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Actions').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Retirer de la collection'));
    await tester.pumpAndSettle();
  }

  testWidgets('lists titles with who added them', (tester) async {
    await pumpView(
      tester,
      AsyncValue.data([
        fakeItem(),
        fakeItem(titleId: 't2', title: 'Frieren', addedBy: null),
      ]),
    );

    expect(find.text('Dune'), findsOneWidget);
    expect(find.text('Frieren'), findsOneWidget);
    expect(find.textContaining('Ajouté par Léo'), findsOneWidget);
  });

  testWidgets('shows an empty state', (tester) async {
    await pumpView(tester, const AsyncValue.data([]));

    expect(find.textContaining('Aucun titre'), findsOneWidget);
  });

  testWidgets('offers a retry on error', (tester) async {
    await pumpView(
      tester,
      const AsyncValue.error(ApiNotFound(), StackTrace.empty),
    );
    expect(find.text('Introuvable.'), findsOneWidget);

    await tester.tap(find.text('Réessayer'));
    expect(retries, 1);
  });

  testWidgets('removes only after confirming', (tester) async {
    final dune = fakeItem();
    await pumpView(tester, AsyncValue.data([dune]));

    await askRemove(tester);
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    expect(removed, isEmpty);

    await askRemove(tester);
    await tester.tap(find.text('Confirmer'));
    await tester.pumpAndSettle();
    expect(removed, [dune]);
  });

  testWidgets('a failed removal shows a snackbar', (tester) async {
    await pumpView(
      tester,
      AsyncValue.data([fakeItem()]),
      removeError: const ApiOffline(),
    );

    await askRemove(tester);
    await tester.tap(find.text('Confirmer'));
    await tester.pumpAndSettle();

    expect(find.text(const ApiOffline().message), findsOneWidget);
  });
}
