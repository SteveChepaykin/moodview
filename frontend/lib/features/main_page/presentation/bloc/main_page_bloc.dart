import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/features/favorites/domain/usecases/add_to_favorites_use_case.dart';
import 'package:frontend/features/favorites/domain/usecases/get_favorites_use_case.dart';
import 'package:frontend/features/favorites/domain/usecases/remove_from_favorites_use_case.dart';
import 'package:frontend/features/main_page/domain/usecases/send_query_use_case.dart';

part 'main_page_event.dart';
part 'main_page_state.dart';

class MainPageBloc extends Bloc<MainPageEvent, MainPageState> {
  MainPageBloc({
    required GetFavoritesUseCase getFavoritesUseCase,
    required SendQueryUseCase sendQueryUseCase,
    required AddToFavoritesUseCase addToFavoritesUseCase,
    required RemoveFromFavoritesUseCase removeFromFavoritesUseCase,
  })  : _getFavoritesUseCase = getFavoritesUseCase,
        _addToFavoritesUseCase = addToFavoritesUseCase,
        _removeFromFavoritesUseCase = removeFromFavoritesUseCase,
        _sendQueryUseCase = sendQueryUseCase,
        super(InitialMainPageState()) {
    on<InitializeMainPageEvent>(_onInitializeMainPageEvent);
    on<SendQueryMainPageEvent>(_onSendQueryEvent);
    on<ClearQueryInputMainPageEvent>(_onClearQueryInputEvent);
    on<AddToFavoritesMainPageEvent>(_onAddToFavoritesEvent);
    on<RemoveFromFavoritesMainPageEvent>(_onRemoveFromFavoritesEvent);

    add(InitializeMainPageEvent());
  }

  final GetFavoritesUseCase _getFavoritesUseCase;
  final SendQueryUseCase _sendQueryUseCase;
  final AddToFavoritesUseCase _addToFavoritesUseCase;
  final RemoveFromFavoritesUseCase _removeFromFavoritesUseCase;

  FutureOr<void> _onInitializeMainPageEvent(
    InitializeMainPageEvent event,
    Emitter<MainPageState> emit,
  ) async {
    emit(AwaitingInputMainPageState());
  }

  FutureOr<void> _onSendQueryEvent(
    SendQueryMainPageEvent event,
    Emitter<MainPageState> emit,
  ) async {
    emit(LoadingQueryMainPageState());

    // send query!

    emit(LoadedQueryMainPageState());
  }

  FutureOr<void> _onClearQueryInputEvent(
    ClearQueryInputMainPageEvent event,
    Emitter<MainPageState> emit,
  ) async {
    emit(AwaitingInputMainPageState());
  }

  FutureOr<void> _onAddToFavoritesEvent(
    AddToFavoritesMainPageEvent event,
    Emitter<MainPageState> emit,
  ) async {
    
  }

  FutureOr<void> _onRemoveFromFavoritesEvent(
    RemoveFromFavoritesMainPageEvent event,
    Emitter<MainPageState> emit,
  ) async {
    
  }
}