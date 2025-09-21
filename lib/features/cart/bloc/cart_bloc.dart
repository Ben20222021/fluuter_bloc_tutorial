import 'package:bloc/bloc.dart';
import 'package:fluuter_bloc_tutorial/data/cart_items.dart';
import 'package:fluuter_bloc_tutorial/features/home/models/home_product_data_model.dart';
import 'package:meta/meta.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial()) {
    on<CartEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<CartInitialEvent>((event, emit) {
      emit(CartSuccessState(products: productsCart));
    });
    on<RemoveFromCardEvent>((event, emit) {
      // Here you can implement the logic to remove an item from the cart
      // For example, you might want to remove the last item added
      if (productsCart.contains(event.product)) {
        productsCart.remove(event.product);
      }
      emit(CartSuccessState(products: List.from(productsCart)));
    });
  }
}
