import 'package:filmo/core/network/retry.dart';
import 'package:filmo/features/collections/data/collections_repository.dart';
import 'package:filmo/features/collections/domain/collection_detail_entry.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'collection_items_controller.g.dart';

@Riverpod(retry: retryTransient)
class CollectionItemsController extends _$CollectionItemsController {
  @override
  Future<List<CollectionDetailEntry>> build(String id) async {
    return ref.watch(collectionsRepositoryProvider).getById(id);
  }
}
