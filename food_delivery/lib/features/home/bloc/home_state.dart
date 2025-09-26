part of 'home_bloc.dart';

abstract class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeData extends HomeState {
  final List<FoodItem> all;
  final List<FoodItem> visible;
  final String? selectedCategory;
  final bool refreshing;

  const HomeData({
    required this.all,
    required this.visible,
    required this.selectedCategory,
    this.refreshing = false,
  });

  HomeData copyWith({
    List<FoodItem>? all,
    List<FoodItem>? visible,
    String? selectedCategory,
    bool? refreshing,
  }) {
    return HomeData(
      all: all ?? this.all,
      visible: visible ?? this.visible,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      refreshing: refreshing ?? this.refreshing,
    );
  }

  @override
  List<Object?> get props => [all, visible, selectedCategory, refreshing];
}

class HomeEmpty extends HomeState {
  const HomeEmpty();
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
  @override
  List<Object?> get props => [message];
}
