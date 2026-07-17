part of 'main_page_bloc.dart';

sealed class MainPageState {}

final class InitialMainPageState extends MainPageState {}

final class AwaitingInputMainPageState extends MainPageState {}

final class LoadingQueryMainPageState extends MainPageState {}

final class LoadedQueryMainPageState extends MainPageState {
  // You might want to add data here, e.g., final List<Item> items;
  // const LoadedMainPageState(this.items);
}

final class ErrorMainPageState extends MainPageState {
  ErrorMainPageState({required this.message});

  final String message;
}
