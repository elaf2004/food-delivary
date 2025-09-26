import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery/features/cart/cubit/cart_state.dart';
import 'package:food_delivery/features/cart/data/model.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit()
    : super(
        CartState(
          items: [
            CartItem(
              name: "Burger With Meat",
              image: "assets/images/image39.png",
              price: 12230,
              quantity: 1,
            ),
            CartItem(
              name: "Ordinary Burgers",
              image: "assets/images/image39.png",
              price: 12230,
              quantity: 2,
            ),
            CartItem(
              name: "Ordinary Burgers",
              image: "assets/images/image39.png",
              price: 12230,
              quantity: 1,
            ),
          ],
        ),
      );

  void increaseQuantity(int index) {
    state.items[index].quantity++;
    emit(CartState(items: List.from(state.items)));
  }

  void decreaseQuantity(int index) {
    if (state.items[index].quantity > 1) {
      state.items[index].quantity--;
      emit(CartState(items: List.from(state.items)));
    }
  }

  void removeItem(int index) {
    state.items.removeAt(index);
    emit(CartState(items: List.from(state.items)));
  }
}
