import 'package:filmo/features/collections/domain/collection_detail_entry.dart';
import 'package:filmo/features/collections/domain/collection_members_entry.dart';
import 'package:filmo/features/collections/presentation/collection_items_controller.dart';
import 'package:filmo/features/titles/domain/media_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'my_collections_controller.dart';
import 'widgets/collection_items_view.dart';

class CollectionsDetailScreen extends ConsumerWidget {
  const CollectionsDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref
        .watch(myCollectionsControllerProvider)
        .value
        ?.where((c) => c.id == id)
        .firstOrNull
        ?.name;

    // TODO(S30): replace the demo data with ref.watch(<items provider>(id)) and wire the callbacks.
    final items = ref.watch(collectionItemsControllerProvider(id));

    return Scaffold(
      appBar: AppBar(title: Text(name ?? 'Collection')),
      body: CollectionItemsView(
        items: items,
        onRefresh: () async {},
        onRetry: () {},
        onRemove: (item) async {},
      ),
    );
  }
}
