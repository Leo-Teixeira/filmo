import 'package:filmo/features/collections/domain/collection_entry.dart';
import 'package:filmo/features/collections/presentation/collection_errors.dart';
import 'package:filmo/features/collections/presentation/my_collections_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_failure.dart';
import '../../library/presentation/library_section.dart';
import '../domain/media_title.dart';
import 'title_detail_provider.dart';
import '../../../core/widgets/poster.dart';
import 'widgets/tmdb_attribution.dart';

class TitleDetailScreen extends ConsumerWidget {
  const TitleDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final title = ref.watch(titleDetailProvider(id));

    return Scaffold(
      appBar: AppBar(title: Text(title.value?.title ?? '')),
      body: switch (title) {
        AsyncData(:final value) => _Details(title: value),
        AsyncError(:final error) => Center(child: Text(userMessage(error))),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _Details extends ConsumerWidget {
  const _Details({required this.title});

  final MediaTitle title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Poster(path: title.posterPath, width: 120),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title.title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title.subtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            AddToCollection(
              add: (collection) async {
                // Captured before the await: the page may be closed by the time the API answers.
                final messenger = ScaffoldMessenger.of(context);
                try {
                  await ref
                      .read(myCollectionsControllerProvider.notifier)
                      .addItem(collection.id, title.id);
                  messenger.showSnackBar(
                    SnackBar(content: Text('Ajouté à « ${collection.name} ».')),
                  );
                } catch (e) {
                  messenger.showSnackBar(
                    SnackBar(content: Text(addItemErrorMessage(e))),
                  );
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 20),
        LibrarySection(title: title),
        const SizedBox(height: 20),
        Text(title.overview ?? 'Pas de synopsis disponible.'),
        const TmdbAttribution(),
      ],
    );
  }
}

class AddToCollection extends ConsumerWidget {
  const AddToCollection({super.key, required this.add});

  final Future<void> Function(CollectionEntry collection) add;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final collections = ref.watch(myCollectionsControllerProvider);

    return collections.when(
      data: (collections) => PopupMenuButton<CollectionEntry>(
        tooltip: 'Ajouter à une collection',
        itemBuilder: (_) => [
          for (final collection in collections)
            PopupMenuItem(value: collection, child: Text(collection.name)),
        ],
        onSelected: add,
      ),
      error: (error, _) => const Text('Erreur, réessaie plus tard.'),
      loading: () => const Center(child: CircularProgressIndicator()),
    );
  }
}
