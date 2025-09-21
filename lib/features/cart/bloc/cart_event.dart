part of 'cart_bloc.dart';

@immutable
sealed class CartEvent {}

abstract class CartActionEvent extends CartEvent {}

class CartInitialEvent extends CartEvent {}

class RemoveFromCardEvent extends CartEvent {
  final HomeProductDataModel product;
  RemoveFromCardEvent({required this.product});
}
