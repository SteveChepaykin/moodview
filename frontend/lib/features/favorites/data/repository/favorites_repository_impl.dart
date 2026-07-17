import 'package:frontend/features/favorites/domain/repository/favorites_repository.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  const FavoritesRepositoryImpl({
    required FavoritesRemoteDataSource favoritesRemoteDataSource,
    required FavoritesLocalDataSource favoritesLocalDataSource,
  })  : _favoritesRemoteDataSource = favoritesRemoteDataSource,
        _favoritesLocalDataSource = favoritesLocalDataSource;

  final FavoritesRemoteDataSource _favoritesRemoteDataSource;
  final FavoritesLocalDataSource _favoritesLocalDataSource;

  @override
  Future<bool> addToFavorites({required String input}) async {
    final variables = GAddToFavoritesMutationVars(
      (v) => v
        ..product_id = input.productId
        ..meta_info = input.modifiers != null
            ? ListBuilder<GfavoriteItemModifierInput>(
                input.modifiers!.map(
                  (item) => GfavoriteItemModifierInput(
                    (addItem) {
                      addItem.product_id = item.productId;
                      addItem.amount = item.amount;
                      addItem.group_id = item.groupId;
                    },
                  ),
                ),
              )
            : ListBuilder<GfavoriteItemModifierInput>([]),
    );

    final response = await _favoritesRemoteDataSource.addToFavorites(
      variables: variables,
    );

    return response.toDomain();
  }

  @override
  Future<bool> removeFromFavorites({required String input}) async {
    final variables = GRemoveFromFavoritesMutationVars(
      (v) => v
        ..product_id = input.productId
        ..meta_info = input.modifiers != null
            ? ListBuilder<GfavoriteItemModifierInput>(
                input.modifiers!.map(
                  (item) => GfavoriteItemModifierInput(
                    (addItem) {
                      addItem.product_id = item.productId;
                      addItem.amount = item.amount;
                      addItem.group_id = item.groupId;
                    },
                  ),
                ),
              )
            : ListBuilder<GfavoriteItemModifierInput>([]),
    );

    final response = await _favoritesRemoteDataSource.removeFromFavorites(
      variables: variables,
    );

    return response.toDomain();
  }

  @override
  Future<List<FavoriteMovieModel>> getFavorites() async {
    final response = await _favoritesRemoteDataSource.getAllFavorites(
      variables: GGetAllFavoritesQueryVars(),
    );
    return response.toDomain();
  }
}
