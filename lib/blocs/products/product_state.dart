part of 'product_cubit.dart';

abstract class ProductState {}
 
class ProductInitialState extends ProductState {}
 
class ProductLoadingState extends ProductState {}
 
class ProductLoadedState extends ProductState {
  final List<ProductModel> products;
 
  ProductLoadedState(this.products);
}
 
class ProductErrorState extends ProductState {
  final String message;
 
  ProductErrorState(this.message);
}
