part of 'main_page_bloc.dart';

sealed class MainPageEvent {}

final class InitializeMainPageEvent extends MainPageEvent {}

final class SendQueryMainPageEvent extends MainPageEvent {}

final class ClearQueryInputMainPageEvent extends MainPageEvent {}

final class AddToFavoritesMainPageEvent extends MainPageEvent {}

final class RemoveFromFavoritesMainPageEvent extends MainPageEvent {}