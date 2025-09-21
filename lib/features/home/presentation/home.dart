import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluuter_bloc_tutorial/features/cart/presentation/cart.dart';
import 'package:fluuter_bloc_tutorial/features/home/bloc/home_bloc.dart';
import 'package:fluuter_bloc_tutorial/features/home/presentation/product_tile_widget.dart';
import 'package:fluuter_bloc_tutorial/features/wishlist/presentation/wishlist.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final homeBloc = HomeBloc();

  @override
  void initState() {
    homeBloc.add(HomeInitialEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      bloc: homeBloc,
      listener: (context, state) {
        if (state is HomeNavigateToWishListPageActionState) {
          // Navigate to WishList Page
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Wishlist()),
          );
        } else if (state is HomeNavigateToCartPageActionState) {
          // Navigate to Cart Page
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Cart()),
          );
        } else if (state is HomeProductAddedToWishListActionState) {
          final snackBar = SnackBar(
            content: Text('Product added to WishList!'),
            duration: Duration(seconds: 1),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else if (state is HomeProductAddedToCartActionState) {
          final snackBar = SnackBar(
            content: Text('Product added to Cart!'),
            duration: Duration(seconds: 1),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      },
      listenWhen: (previous, current) => current is HomeActionState,
      buildWhen: (previous, current) => current is! HomeActionState,
      builder: (context, state) {
        switch (state.runtimeType) {
          case HomeLoadingState:
            return Scaffold(body: Center(child: CircularProgressIndicator()));
          case HomeLoadedSuccessState:
            final sucessState = state as HomeLoadedSuccessState;
            return Scaffold(
              appBar: AppBar(
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                title: Text("Marche Nomaou"),
                actions: [
                  IconButton(
                    onPressed: () {
                      homeBloc.add(HomeWishListNavigateEvent());
                    },
                    icon: Icon(Icons.favorite),
                  ),
                  IconButton(
                    onPressed: () {
                      homeBloc.add(HomeCartNavigateEvent());
                    },
                    icon: Icon(Icons.shopping_cart),
                  ),
                ],
              ),
              body: Center(
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    return ProductTileWidget(
                      product: sucessState.products[index],
                      homeBloc: homeBloc,
                    );
                  },
                  itemCount: sucessState.products.length,
                ),
              ),
            );
          case HomeErrorState:
            return Scaffold(body: Center(child: Text("An error occurred!")));
          default:
            return Scaffold(body: Center(child: Text("Something went wrong!")));
        }
      },
    );
  }
}
