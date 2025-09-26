part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();
  @override
  List<Object?> get props => [];
}

class HomeStarted extends HomeEvent {
  const HomeStarted();
}

class HomeSelectCategory extends HomeEvent {
  final String? category; // null => See All
  const HomeSelectCategory({this.category});
  @override
  List<Object?> get props => [category];
}

class HomeRefresh extends HomeEvent {
  const HomeRefresh();
}
