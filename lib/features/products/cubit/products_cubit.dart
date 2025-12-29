import 'dart:convert';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskk1/features/products/cubit/product_state.dart';
import 'package:taskk1/features/products/models/product_model.dart';
import 'package:taskk1/features/products/repository/products_repository.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this.repo) : super(ProductsLoading()) {
    loadProducts();  
  }

  final ProductsRepository repo;
  List<Product> _products = [];

   
  Future<void> loadProducts() async {
    emit(ProductsLoading());
    final prefs = await SharedPreferences.getInstance();
    final List<String>? storedProducts = prefs.getStringList('products');

    if (storedProducts != null && storedProducts.isNotEmpty) {
      _products = storedProducts
          .map((p) => Product.fromJson(jsonDecode(p)))
          .toList();
      emit(ProductsLoaded(List.from(_products)));
    } else {
      fetchProducts();
    }
  }

   Future<void> saveProducts() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> productList =
        _products.map((p) => jsonEncode(p.toJson())).toList();
    await prefs.setStringList('products', productList);
  }

   Future<void> fetchProducts() async {
    try {
      emit(ProductsLoading());
      _products = await repo.getProducts();
      emit(ProductsLoaded(List.from(_products)));
      saveProducts(); 
    } catch (e) {
      emit(ProductsError('Failed to fetch products: $e'));
    }
  }

   Future<bool> updateProduct(
      int id, String title, String description, double price,
      {String? imagePath}) async {
    emit(ProductsLoaded(List.from(_products), processing: true));
    try {
      final updated = await repo.updateProduct(
        id: id,
        title: title,
        description: description,
        price: price,
        imageFile: null,  
      );

      final index = _products.indexWhere((p) => p.id == id);
      if (index != -1) {
        _products[index] = _products[index].copyWith(
          title: updated.title,
          description: updated.description,
          price: updated.price,
          image: imagePath ?? updated.image,
        );

         final moved = _products.removeAt(index);
        _products.insert(0, moved);
      }

      emit(ProductsLoaded(List.from(_products), message: 'Product updated'));
      saveProducts();  
      return true;
    } catch (e) {
      emit(ProductsLoaded(List.from(_products)));
      emit(ProductsError('Failed to update product: $e'));
      return false;
    }
  }

  
  Future<bool> addProduct(String title, String description, double price,
      {String? imagePath, File? imageFile}) async {
    emit(ProductsLoaded(List.from(_products), processing: true));
    try {
      final newProduct = await repo.addProduct(
        title: title,
        description: description,
        price: price,
        imageFile: null,
      );

      _products.insert(
        0,
        newProduct.copyWith(image: imagePath ?? newProduct.image),
      );

      emit(ProductsLoaded(List.from(_products), message: 'Product added'));
      saveProducts(); 
      return true;
    } catch (e) {
      emit(ProductsLoaded(List.from(_products)));
      emit(ProductsError('Failed to add product: $e'));
      return false;
    }
  }

 
  Future<bool> deleteProduct(int id) async {
    emit(ProductsLoaded(List.from(_products), processing: true));
    try {
      final success = await repo.deleteProduct(id);
      if (success) {
        _products.removeWhere((p) => p.id == id);
        emit(ProductsLoaded(List.from(_products), message: 'Product deleted'));
        saveProducts(); 
        return true;
      } else {
        emit(ProductsLoaded(List.from(_products)));
        emit(ProductsError('Failed to delete product (server)'));
        return false;
      }
    } catch (e) {
      emit(ProductsLoaded(List.from(_products)));
      emit(ProductsError('Failed to delete product: $e'));
      return false;
    }
  }
}
