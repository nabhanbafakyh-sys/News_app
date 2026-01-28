part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

class News extends HomeState {
  final dynamic data;
  News({required this.data});
}
