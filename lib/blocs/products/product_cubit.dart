import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:laza_shop_app/models/products_model.dart';
import 'package:laza_shop_app/services/cache_helper.dart';
import 'package:laza_shop_app/services/products_service.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductService _productService;
 
  static const String _cacheKey = 'cached_products';
 
  ProductCubit({required ProductService productService})
      : _productService = productService,
        super(ProductInitialState());
 
  Future<void> fetchProducts() async {
    emit(ProductLoadingState());
    try {
      final cached = CacheHelper.getData(key: _cacheKey);
      if (cached != null) {
        final products = (jsonDecode(cached as String) as List)
            .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
            .toList();
        emit(ProductLoadedState(products));
        return;
      }
 
      final products = await _productService.getProducts();
 
      await CacheHelper.saveData(
        key: _cacheKey,
        value: jsonEncode(products.map((e) => e.toJson()).toList()),
      );
 
      emit(ProductLoadedState(products));
    } catch (e) {
      emit(ProductErrorState(e.toString()));
    }
  }
 
  Future<void> refreshProducts() async {
    await CacheHelper.removeData(key: _cacheKey);
    await fetchProducts();
  }
}