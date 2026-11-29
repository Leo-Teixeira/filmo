import 'dart:async';

import 'package:filmo/core/network/api_failure.dart';
import 'package:filmo/features/collections/data/collections_repository.dart';
import 'package:filmo/features/collections/presentation/collection_items_controller.dart';
import 'package:filmo/features/collections/presentation/my_collections_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_collections_repository.dart';

void main() {
  late FakeCollectionsRepository repo;
  late ProviderContainer container;
  final provider = collectionItemsControllerProvider('col-1');

  CollectionItemsController controller() => container.read(provider.notifier);
  List<String>? titleIds() =>
      container.read(provider).value?.map((i) => i.title.id).toList();
  int? itemCount() =>
      container.read(myCollectionsControllerProvider).value?.first.itemCount;

  setUp(() async {
    repo = FakeCollectionsRepository([fakeCollection()])
      // Newest first, as the API sends them.
      ..items = [
        fakeItem(titleId: 'a', addedAt: DateTime(2026, 11, 28)),
        fakeItem(titleId: 'b', addedAt: DateTime(2026, 11, 27)),
        fakeItem(titleId: 'c', addedAt: DateTime(2026, 11, 26)),
      ];
    container = ProviderContainer.test(
      overrides: [collectionsRepositoryProvider.overrideWithValue(repo)],
    );
    container.listen(provider, (_, _) {});
    container.listen(myCollectionsControllerProvider, (_, _) {});
    await container.read(provider.future);
    await container.read(myCollectionsControllerProvider.future);
  });

  test('removes at once, then lowers the item count once confirmed', () async {
    final held = repo.heldRemovals['b'] = Completer<void>();

    final removal = controller().removeItem('b');
    expect(titleIds(), ['a', 'c']);
    expect(itemCount(), 2);

    held.complete();
    await removal;
    expect(repo.removedItems, [('col-1', 'b')]);
    expect(itemCount(), 1);
  });

  test(
    'a failure brings back only that item, at its place, and rethrows',
    () async {
      final heldA = repo.heldRemovals['a'] = Completer<void>();

      final failing = controller().removeItem('a');
      await controller().removeItem('b');
      expect(titleIds(), ['c']);

      heldA.completeError(const ApiOffline());
      await expectLater(failing, throwsA(isA<ApiOffline>()));

      expect(titleIds(), ['a', 'c']);
      expect(itemCount(), 1);
    },
  );

  test(
    'a restored item goes back to its place in the newest-first order',
    () async {
      final heldB = repo.heldRemovals['b'] = Completer<void>();

      final failing = controller().removeItem('b');
      await controller().removeItem('a');
      heldB.completeError(const ApiOffline());
      await expectLater(failing, throwsA(isA<ApiOffline>()));

      expect(titleIds(), ['b', 'c']);
    },
  );

  test(
    'a reload mid-request neither resends the removal nor keeps the item',
    () async {
      final held = repo.heldRemovals['a'] = Completer<void>();

      final first = controller().removeItem('a');
      // The server still lists it until the DELETE lands.
      container.invalidate(provider);
      await container.read(provider.future);
      expect(titleIds(), ['a', 'b', 'c']);

      await controller().removeItem('a');
      held.complete();
      await first;

      expect(repo.removedItems, [('col-1', 'a')]);
      expect(titleIds(), ['b', 'c']);
    },
  );
}
