import 'package:bloc/bloc.dart';
import 'package:taskk1/features/products/cubit/product_state.dart';
import 'package:taskk1/features/products/models/product_model.dart';
import 'package:taskk1/features/products/repository/products_repository.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this.repo) : super(ProductsLoading());

  final ProductsRepository repo;

  List<Product> _products = [];

  Future<void> fetchProducts() async {
    try {
      emit(ProductsLoading());
      _products = await repo.getProducts();
      print('Fetched products: $_products');  
      emit(ProductsLoaded(List.from(_products)));
    } catch (e) {
      print('Error fetching products: $e');  
      emit(ProductsError());
    }
  }

  Future<void> updateProduct(int id, String title, double price) async {
    await repo.updateProduct(id: id, title: title, price: price);

    final index = _products.indexWhere((p) => p.id == id);
    if (index == -1) return;

    final oldProduct = _products[index];

    final updatedProduct = oldProduct.copyWith(title: title, price: price);

    _products.removeAt(index);
    _products.insert(0, updatedProduct);

    emit(ProductsLoaded(List.from(_products)));
  }

  Future<void> addProduct(
    String title,
    String description,
    double price,
  ) async {
    final newProduct = await repo.addProduct(
      title: title,
      description: description,
      price: price,
    );

    _products.insert(0, newProduct);

    emit(ProductsLoaded(List.from(_products)));
  }

  Future<void> deleteProduct(int id) async {
    await repo.deleteProduct(id);

    _products.removeWhere((p) => p.id == id);

    emit(ProductsLoaded(List.from(_products)));
  }
}
