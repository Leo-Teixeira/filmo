import 'package:filmo/core/router/app_routes.dart';
import 'package:filmo/features/collections/domain/collection_detail_entry.dart';
import 'package:filmo/features/common_widget/poster.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CollectionItemTile extends StatelessWidget {
  const CollectionItemTile({
    super.key,
    required this.item,
    required this.onRemove,
  });

  final CollectionDetailEntry item;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final title = item.title;
    final addedBy = item.addedBy?.displayName;
    return ListTile(
      leading: Poster(path: title.posterPath, width: 40, size: 'w92'),
      title: Text(title.title),
      subtitle: Text(
        [title.subtitle, if (addedBy != null) 'Ajouté par $addedBy'].join('\n'),
      ),
      isThreeLine: addedBy != null,
      trailing: PopupMenuButton<void>(
        tooltip: 'Actions',
        itemBuilder: (_) => [
          PopupMenuItem(
            onTap: onRemove,
            child: const Text('Retirer de la collection'),
          ),
        ],
      ),
      // push, not go: back returns to the collection.
      onTap: () => context.push(AppRoutes.titleDetail(title.id)),
    );
  }
}
