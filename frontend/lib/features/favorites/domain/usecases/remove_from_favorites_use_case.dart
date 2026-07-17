import 'package:frontend/core/use_case/use_case.dart';
import 'package:frontend/features/favorites/domain/models/favorite_movie_model.dart';
import 'package:frontend/features/favorites/domain/repository/favorites_repository.dart';
import 'package:frontend/features/main_page/domain/models/movie_model.dart';

class RemoveFromFavoritesUseCase extends UseCase<List<FavoriteMovieModel>, MovieModel> {
  RemoveFromFavoritesUseCase({
    required FavoritesRepository favoritesRepository,
  }) : _favoritesRepository = favoritesRepository;

  final FavoritesRepository _favoritesRepository;

  @override
  Future<List<FavoriteMovieModel>> makeRequest(params) async {
    final removingRes = await _favoritesRepository.removeFromFavorites(
      input: params.id
    );
    if(removingRes) {
      return _favoritesRepository.getFavorites();
    } else {
      return [];
    }
  }
}
