import 'package:frontend/features/favorites/domain/models/favorite_movie_model.dart';

abstract interface class FavoritesRepository {
  Future<bool> addToFavorites({required String input});

  Future<bool> removeFromFavorites({required String input});

  Future<List<FavoriteMovieModel>> getFavorites();
}