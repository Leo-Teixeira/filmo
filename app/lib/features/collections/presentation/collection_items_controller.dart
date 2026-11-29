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

  final _removing = <String>{};

  /// Optimistic: the item disappears at once and comes back if the API refuses.
  Future<void> removeItem(String titleId) async {
    final current = state.value;
    final removed = current?.where((i) => i.title.id == titleId).firstOrNull;
    if (removed == null || !_removing.add(titleId)) return;
    _drop(titleId);

    try {
      await ref.read(collectionsRepositoryProvider).removeItem(id, titleId);
    } catch (_) {
      if (ref.mounted) _restore(removed);
      rethrow;
    } finally {
      _removing.remove(titleId);
    }
    if (!ref.mounted) return;
    // A reload during the request may have brought it back.
    _drop(titleId);
    ref.read(myCollectionsControllerProvider.notifier).changeItemCount(id, -1);
  }

  void _drop(String titleId) {
    final list = state.value;
    if (list == null) return;
    state = AsyncData(list.where((i) => i.title.id != titleId).toList());
  }

  // Into the current list, not a snapshot, so other changes made meanwhile survive.
  void _restore(CollectionDetailEntry item) {
    final list = state.value;
    if (list == null || list.any((i) => i.title.id == item.title.id)) return;
    // Same order as the API: newest first.
    state = AsyncData(
      [...list, item]..sort((a, b) => b.addedAt.compareTo(a.addedAt)),
    );
  }
}
