part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

class HomeInitialEvent extends HomeEvent {}

class HomeProductWishListClickedEvent extends HomeEvent {
  final HomeProductDataModel product;
  HomeProductWishListClickedEvent({required this.product});
}

class HomeProductCartClickedEvent extends HomeEvent {
  final HomeProductDataModel product;
  HomeProductCartClickedEvent({required this.product});
}

class HomeWishListNavigateEvent extends HomeEvent {}

class HomeCartNavigateEvent extends HomeEvent {}
