import 'package:bloc/bloc.dart';
import 'package:fluuter_bloc_tutorial/data/cart_items.dart';
import 'package:fluuter_bloc_tutorial/data/grocery_data.dart';
import 'package:fluuter_bloc_tutorial/data/wishlist_item.dart';
import 'package:fluuter_bloc_tutorial/features/home/models/home_product_data_model.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeInitialEvent>((event, emit) async {
      // Here you can fetch products from an API or database
      emit(HomeLoadingState());
      await Future.delayed(Duration(seconds: 2)); // Simulate a delay
      emit(
        HomeLoadedSuccessState(
          products:
              GroceryData.groceries
                  .map(
                    (e) => HomeProductDataModel(
                      category: e["category"],
                      name: e["name"],
                      imageUrl: e["imageUrl"],
                      price: e["price"],
                      id: e["id"],
                      quantity: e["quantity"],
                      unit: e["unit"],
                      isOrganic: e["isOrganic"],
                    ),
                  )
                  .toList(),
        ),
      );
    });

    on<HomeProductWishListClickedEvent>((event, emit) {
      productsWish.add(event.product);
      emit(HomeProductAddedToWishListActionState());
    });
    on<HomeProductCartClickedEvent>((event, emit) {
      productsCart.add(event.product);
      emit(HomeProductAddedToCartActionState());
    });
    on<HomeWishListNavigateEvent>((event, emit) {
      // Navigation logic can be handled in the UI layer
      emit(HomeNavigateToWishListPageActionState());
    });
    on<HomeCartNavigateEvent>((event, emit) {
      // Navigation logic can be handled in the UI layer
      emit(HomeNavigateToCartPageActionState());
    });
  }
}
