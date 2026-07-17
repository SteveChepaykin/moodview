import 'package:frontend/core/use_case/use_case.dart';
import 'package:frontend/features/favorites/domain/models/favorite_movie_model.dart';
import 'package:frontend/features/favorites/domain/repository/favorites_repository.dart';

class GetFavoritesUseCase extends UseCase<List<FavoriteMovieModel>, EmptyUseCaseParams> {
  GetFavoritesUseCase({
    required FavoritesRepository favoritesRepository,
  }) : _favoritesRepository = favoritesRepository;

  final FavoritesRepository _favoritesRepository;

  @override
  Future<List<FavoriteMovieModel>> makeRequest(params) {
    return _favoritesRepository.getFavorites();
  }
}
