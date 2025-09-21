import 'package:flutter/material.dart';
import 'package:fluuter_bloc_tutorial/features/cart/bloc/cart_bloc.dart';
import 'package:fluuter_bloc_tutorial/features/home/bloc/home_bloc.dart';
import 'package:fluuter_bloc_tutorial/features/home/models/home_product_data_model.dart';

class CartTileWidget extends StatelessWidget {
  final HomeProductDataModel product;
  final CartBloc cartBloc;
  const CartTileWidget({
    super.key,
    required this.product,
    required this.cartBloc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: NetworkImage(product.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Text(
            "${product.name}",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text("${product.category}", style: TextStyle(color: Colors.grey)),
          Row(
            children: [
              Text(
                "FG ${product.price * 10000}",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              Spacer(),
              IconButton(onPressed: () {}, icon: Icon(Icons.favorite_border)),
              IconButton(
                onPressed: () {
                  cartBloc.add(RemoveFromCardEvent(product: product));
                },
                icon: Icon(Icons.shopping_bag),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
