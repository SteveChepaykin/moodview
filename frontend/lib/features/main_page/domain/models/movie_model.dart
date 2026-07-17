import 'package:collection/collection.dart';

final class MovieModel {
  const MovieModel({
    required this.id,
    required this.name,
    this.favoriteId,
    this.modifiers,
  });

  final String id;
  final String? favoriteId;
  final String name;
  final List<FavoriteProductModifierModel>? modifiers;

  bool areListsEqual(List<FavoriteProductModifierModel>? list1, List<FavoriteProductModifierModel>? list2) {
    if(list1 == null && list2 == null) return true;

    if ((list1 ?? []).length != (list2 ?? []).length) {
      return false;
    }

    (list1 ?? <FavoriteProductModifierModel>[]).sort((e1, e2) => e1.id.compareTo(e2.id));
    (list2 ?? <FavoriteProductModifierModel>[]).sort((e1, e2) => e1.id.compareTo(e2.id));

    return const ListEquality().equals(list1, list2);
  }

  @override
  bool operator ==(other) {
    return other is ButtonFavoriteProductModel && id == other.id && areListsEqual(modifiers, other.modifiers);
  }

  @override
  int get hashCode => Object.hash(
        id,
        modifiers?.join(),
      );
}
