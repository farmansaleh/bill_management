import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../shared/models/product.dart';
import '../../../shared/services/product_service.dart';

/// Product list provider
final productListProvider = FutureProvider<List<Product>>((ref) async {
  return await ProductService.getAllProducts();
});

/// Product search provider
final productSearchProvider = StateProvider<String>((ref) => '');

/// Filtered products provider
final filteredProductsProvider = Provider<List<Product>>((ref) {
  final searchQuery = ref.watch(productSearchProvider);
  final products = ref.watch(productListProvider).value ?? [];
  
  if (searchQuery.isEmpty) return products;
  
  return products.where((product) {
    return product.name.toLowerCase().contains(searchQuery.toLowerCase());
  }).toList();
});

/// Product statistics provider
final productStatsProvider = Provider<Map<String, dynamic>>((ref) {
  final products = ref.watch(productListProvider).value ?? [];
  
  return {
    'totalProducts': products.length,
  };
});

/// Product notifier for CRUD operations
class ProductNotifier extends StateNotifier<AsyncValue<List<Product>>> {
  ProductNotifier() : super(const AsyncValue.loading()) {
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    try {
      final products = await ProductService.getAllProducts();
      state = AsyncValue.data(products);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> addProduct({
    required String name,
  }) async {
    try {
      final product = Product(
        id: const Uuid().v4(),
        name: name,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await ProductService.createProduct(product);
      await _loadProducts();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> updateProduct(Product product) async {
    try {
      final updatedProduct = product.copyWith(updatedAt: DateTime.now());
      await ProductService.updateProduct(updatedProduct);
      await _loadProducts();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> deleteProduct(String id) async {
    try {
      await ProductService.deleteProduct(id);
      await _loadProducts();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> refresh() async {
    await _loadProducts();
  }
}

final productNotifierProvider = StateNotifierProvider<ProductNotifier, AsyncValue<List<Product>>>(
  (ref) => ProductNotifier(),
);
