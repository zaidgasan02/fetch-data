import 'package:dio/dio.dart';
import '../../../core/api/api_manager.dart';
import '../models/product_model.dart';

class ProductsRepository {
  final Dio _dio = ApiManager.dio;

  Future<List<Product>> getProducts() async {
    final response = await _dio.get('/products');
    print('API response: ${response.data}');
    final data = response.data;

    if (data is List) {
      return data.map((e) => Product.fromJson(e)).toList();
    }

    throw Exception('Unexpected API response');
  }

  Future<void> deleteProduct(int id) async {
    await _dio.delete('/products/$id');
  }

  Future<void> updateProduct({
    required int id,
    required String title,
    required double price,
  }) async {
    await _dio.put('/products/$id', data: {'title': title, 'price': price});
  }

  Future<Product> addProduct({
    required String title,
    required String description,
    required double price,
  }) async {
    final product = Product(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
      description: description,
      price: price,
      image: '',
    );

    // API / Firebase save
    return product;
  }
}
