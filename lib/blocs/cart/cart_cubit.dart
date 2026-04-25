
import 'package:laza_shop_app/models/cart_item_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_shop_app/models/products_model.dart'; // Add this line
part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState(items: [], totalPrice: 0.0));
 
  void addToCart(ProductModel product) {
    final items = List<CartItemModel>.from(state.items);
 
    final existingIndex =
        items.indexWhere((item) => item.product.id == product.id);
 
    if (existingIndex != -1) {
      items[existingIndex] = items[existingIndex].copyWith(
        quantity: items[existingIndex].quantity + 1,
      );
    } else {
      items.add(CartItemModel(product: product));
    }
 
    emit(state.copyWith(
      items: items,
      totalPrice: _calculateTotal(items),
    ));
  }
 
  void removeFromCart(int productId) {
    final items =
        state.items.where((item) => item.product.id != productId).toList();
 
    emit(state.copyWith(
      items: items,
      totalPrice: _calculateTotal(items),
    ));
  }
 
  void clearCart() {
    emit(const CartState(items: [], totalPrice: 0.0));
  }
 
  double _calculateTotal(List<CartItemModel> items) {
    return items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }
}
 

