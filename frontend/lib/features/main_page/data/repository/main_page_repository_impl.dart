import 'package:frontend/features/favorites/domain/repository/favorites_repository.dart';
import 'package:frontend/features/main_page/domain/models/movie_model.dart';
import 'package:frontend/features/main_page/domain/models/query_input_model.dart';
import 'package:frontend/features/main_page/domain/repository/main_page_repository.dart';

class MainPageRepositoryImpl implements MainPageRepository {
  const MainPageRepositoryImpl({
    required MainPageRemoteDataSource mainPageRemoteDataSource,
  })  : _mainPageRemoteDataSource = mainPageRemoteDataSource;

  final MainPageRemoteDataSource _mainPageRemoteDataSource;

  @override
  Future<List<MovieModel>> sendQuery({required QueryInputModel input}) async {
    final response = await _mainPageRemoteDataSource.getAllFavorites(
      variables: GGetAllFavoritesQueryVars(),
    );
    return response.toDomain();
  }
}
