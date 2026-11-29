import 'package:filmo/core/network/retry.dart';
import 'package:filmo/features/collections/data/collections_repository.dart';
import 'package:filmo/features/collections/domain/collection_detail_entry.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'my_collections_controller.dart';

part 'collection_items_controller.g.dart';

@Riverpod(retry: retryTransient)
class CollectionItemsController extends _$CollectionItemsController {
  @override
  Future<List<CollectionDetailEntry>> build(String id) async {
    return ref.watch(collectionsRepositoryProvider).getById(id);
  }

  Future<void> removeItem(String titleId) async {
    final previousState = state.value;
    if (previousState == null) return;

    state = AsyncData(
      previousState.where((item) => item.title.id != titleId).toList(),
    );

    try {
      await ref.read(collectionsRepositoryProvider).removeItem(id, titleId);
    } catch (_) {
      if (ref.mounted) state = AsyncData(previousState);
      rethrow;
    }
    if (!ref.mounted) return;
    ref.read(myCollectionsControllerProvider.notifier).changeItemCount(id, -1);
  }
}
