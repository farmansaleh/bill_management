import 'package:hive_flutter/hive_flutter.dart';
import '../models/product.dart';

class ProductService {
  static const String _boxName = 'products';
  static Box<Product>? _box;

  static Future<void> initialize() async {
    _box = await Hive.openBox<Product>(_boxName);
  }

  static Box<Product> get box {
    if (_box == null) {
      throw Exception('ProductService not initialized. Call initialize() first.');
    }
    return _box!;
  }

  // Create a new product
  static Future<Product> createProduct(Product product) async {
    await box.put(product.id, product);
    return product;
  }

  // Get all products
  static List<Product> getAllProducts() {
    return box.values.toList();
  }

  // Get product by ID
  static Product? getProductById(String id) {
    return box.get(id);
  }

  // Update product
  static Future<Product> updateProduct(Product product) async {
    await box.put(product.id, product);
    return product;
  }

  // Delete product
  static Future<void> deleteProduct(String id) async {
    await box.delete(id);
  }

  // Search products by name
  static List<Product> searchProducts(String query) {
    if (query.isEmpty) return getAllProducts();
    
    return box.values.where((product) {
      return product.name.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Get product statistics
  static Map<String, dynamic> getProductStats() {
    final products = getAllProducts();
    
    return {
      'totalProducts': products.length,
    };
  }
}
