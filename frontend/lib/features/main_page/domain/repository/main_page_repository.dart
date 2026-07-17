import 'package:frontend/features/main_page/domain/models/movie_model.dart';
import 'package:frontend/features/main_page/domain/models/query_input_model.dart';

abstract interface class MainPageRepository {
  Future<List<MovieModel>> sendQuery({required QueryInputModel input});
}