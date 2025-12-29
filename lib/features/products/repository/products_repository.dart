import 'dart:io';

import 'package:dio/dio.dart';
import '../../../core/api/api_manager.dart';
import '../models/product_model.dart';

class ProductsRepository {
  final Dio _dio = ApiManager.dio;

  Future<List<Product>> getProducts() async {
    try {
      final response = await _dio.get('/products');
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is List) {
          return data.map((e) => Product.fromJson(e)).toList();
        } else {
          throw Exception('Unexpected API response format');
        }
      } else {
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> deleteProduct(int id) async {
    try {
      final response = await _dio.delete('/products/$id');
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      rethrow;
    }
  }

  Future<Product> updateProduct({
    required int id,
    required String title,
    required String description,
    required double price, required imageFile,
  }) async {
    try {
      final response = await _dio.put(
        '/products/$id',
        data: {'title': title, 'description': description, 'price': price},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return Product.fromJson(response.data);
      } else {
        return Product(
          id: id,
          title: title,
          description: description,
          price: price,
          image: '',
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<Product> addProduct({
    required String title,
    required String description,
    required double price, File? imageFile,
  }) async {
    try {
      final response = await _dio.post(
        '/products',
        data: {'title': title, 'description': description, 'price': price},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Product.fromJson(response.data);
      } else {
        return Product(
          id: DateTime.now().millisecondsSinceEpoch,
          title: title,
          description: description,
          price: price,
          image: '',
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
