import 'package:taskk1/features/products/models/product_model.dart';

abstract class ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsLoaded extends ProductsState {
  final List<Product> products;
  final bool processing;  
  final String? message;  
  ProductsLoaded(this.products, {this.processing = false, this.message});
}

class ProductsError extends ProductsState {
  final String message;
  ProductsError(this.message);
}
