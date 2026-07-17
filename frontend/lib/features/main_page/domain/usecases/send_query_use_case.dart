import 'package:frontend/core/use_case/use_case.dart';
import 'package:frontend/features/main_page/domain/models/movie_model.dart';
import 'package:frontend/features/main_page/domain/models/query_input_model.dart';
import 'package:frontend/features/main_page/domain/repository/main_page_repository.dart';

class SendQueryUseCase extends UseCase<List<MovieModel>, String> {
  SendQueryUseCase({
    required MainPageRepository mainPageRepository,
  }) : _mainPageRepository = mainPageRepository;

  final MainPageRepository _mainPageRepository;

  @override
  Future<List<MovieModel>> makeRequest(inputQuery) async {
    final currentModifiers = await _mainPageRepository.getModifiers();
    
    return _mainPageRepository.sendQuery(
      input: QueryInputModel(
        query: inputQuery,
        modifiers: currentModifiers
      )
    );
  }
}
