import 'package:filmo/core/network/api_failure.dart';
import 'package:filmo/features/collections/domain/collection_detail_entry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'collection_item_tile.dart';
import 'confirm_then.dart';
import 'scrollable_message.dart';

/// Pure view of a collection's titles: the screen owns the data and the mutations.
class CollectionItemsView extends StatelessWidget {
  const CollectionItemsView({
    super.key,
    required this.items,
    required this.onRefresh,
    required this.onRetry,
    required this.onRemove,
  });

  final AsyncValue<List<CollectionDetailEntry>> items;
  final Future<void> Function() onRefresh;
  final VoidCallback onRetry;
  final Future<void> Function(CollectionDetailEntry item) onRemove;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: items.when(
        data: (list) => list.isEmpty
            ? const ScrollableMessage(
                'Aucun titre pour l\'instant. Ajoute-en depuis la fiche d\'un titre.',
              )
            : ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, i) => CollectionItemTile(
                  item: list[i],
                  onRemove: () => confirmThen(
                    context,
                    'Retirer « ${list[i].title.title} » de la collection ?',
                    () => onRemove(list[i]),
                  ),
                ),
              ),
        error: (error, _) => ScrollableMessage(
          userMessage(error),
          action: TextButton(
            onPressed: items.isLoading ? null : onRetry,
            child: const Text('Réessayer'),
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
