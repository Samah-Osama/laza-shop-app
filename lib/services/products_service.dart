import 'package:dio/dio.dart';
import 'package:laza_shop_app/models/products_model.dart';

class ProductService {
  final Dio _dio;

  static const String _baseUrl = 'https://fakestoreapi.com';

  ProductService()
      : _dio = Dio(
          BaseOptions(
            baseUrl: _baseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        );

  Future<List<ProductModel>> getProducts() async {
    final response = await _dio.get<List<dynamic>>('/products');
    final data = response.data;
    if (data == null) return [];
    return data
        .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}