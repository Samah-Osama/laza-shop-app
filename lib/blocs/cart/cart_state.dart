part of 'cart_cubit.dart';

class CartState {
  final List<CartItemModel> items;
  final double totalPrice;
 
  const CartState({
    required this.items,
    required this.totalPrice,
  });
 
  CartState copyWith({
    List<CartItemModel>? items,
    double? totalPrice,
  }) {
    return CartState(
      items: items ?? this.items,
      totalPrice: totalPrice ?? this.totalPrice,
    );
  }
 
  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);
 
  bool get isEmpty => items.isEmpty;
}
