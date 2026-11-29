import 'package:filmo/features/collections/domain/collection_members_entry.dart';
import 'package:filmo/features/titles/domain/media_title.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'collection_detail_entry.freezed.dart';
part 'collection_detail_entry.g.dart';

@freezed
abstract class CollectionDetailEntry with _$CollectionDetailEntry {
  const factory CollectionDetailEntry({
    required String collectionId,
    required String titleId,
    required String? addedById,
    // Null once the member who added it has left or deleted their account.
    MemberProfile? addedBy,
    required DateTime addedAt,
    required MediaTitle title,
  }) = _CollectionDetailEntry;

  factory CollectionDetailEntry.fromJson(Map<String, dynamic> json) =>
      _$CollectionDetailEntryFromJson(json);
}
