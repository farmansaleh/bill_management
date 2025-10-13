import 'dart:async';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/customer.dart';
import '../models/product.dart';
import '../models/invoice.dart';
import '../models/invoice_item.dart';
import '../models/company.dart';
import '../models/specification.dart';
import 'customer_service.dart';
import 'product_service.dart';
import 'invoice_service.dart';

/// Database service for managing local storage with Hive
class DatabaseService {
  static const String _customersBoxName = 'customers';
  static const String _productsBoxName = 'products';
  static const String _invoicesBoxName = 'invoices';
  static const String _companyBoxName = 'company';

  static Box<Customer>? _customersBox;
  static Box<Product>? _productsBox;
  static Box<Invoice>? _invoicesBox;
  static Box<Company>? _companyBox;
  
  // Lazy initialization support
  static bool _isInitialized = false;
  static final Completer<void> _initCompleter = Completer<void>();

  /// Initialize the database with parallel loading for better performance
  static Future<void> initialize() async {
    if (_isInitialized) return;
    
    try {
      await Hive.initFlutter();
      
      // Register adapters
      _registerAdapters();

      // Open boxes in parallel for faster initialization
      final futures = [
        Hive.openBox<Customer>(_customersBoxName),
        Hive.openBox<Product>(_productsBoxName),
        Hive.openBox<Invoice>(_invoicesBoxName),
        Hive.openBox<Company>(_companyBoxName),
      ];
      
      final boxes = await Future.wait(futures);
      _customersBox = boxes[0] as Box<Customer>;
      _productsBox = boxes[1] as Box<Product>;
      _invoicesBox = boxes[2] as Box<Invoice>;
      _companyBox = boxes[3] as Box<Company>;
      
      // Initialize services in parallel
      await Future.wait([
        CustomerService.initialize(),
        ProductService.initialize(),
        InvoiceService.initialize(),
      ]);
      
      _isInitialized = true;
      _initCompleter.complete();
      
      // Database initialized successfully
    } catch (e) {
      _initCompleter.completeError(e);
      // Database initialization failed
      rethrow;
    }
  }
  
  /// Register all Hive adapters
  static void _registerAdapters() {
    Hive.registerAdapter(CustomerAdapter());
    Hive.registerAdapter(CustomerStatusAdapter());
    Hive.registerAdapter(ProductAdapter());
    Hive.registerAdapter(InvoiceAdapter());
    Hive.registerAdapter(InvoiceItemAdapter());
    Hive.registerAdapter(InvoiceItemStatusAdapter());
    Hive.registerAdapter(CompanyAdapter());
    Hive.registerAdapter(CompanyTypeAdapter());
    Hive.registerAdapter(CompanyStatusAdapter());
    Hive.registerAdapter(SpecificationAdapter());
  }
  
  /// Wait for database initialization to complete
  static Future<void> waitForInitialization() async {
    await _initCompleter.future;
  }
  
  /// Check if database is initialized
  static bool get isInitialized => _isInitialized;

  /// Get customers box
  static Box<Customer> get customersBox {
    if (_customersBox == null) {
      throw Exception('Database not initialized. Call DatabaseService.initialize() first.');
    }
    return _customersBox!;
  }

  /// Get products box
  static Box<Product> get productsBox {
    if (_productsBox == null) {
      throw Exception('Database not initialized. Call DatabaseService.initialize() first.');
    }
    return _productsBox!;
  }

  /// Get invoices box
  static Box<Invoice> get invoicesBox {
    if (_invoicesBox == null) {
      throw Exception('Database not initialized. Call DatabaseService.initialize() first.');
    }
    return _invoicesBox!;
  }

  /// Get company box
  static Box<Company> get companyBox {
    if (_companyBox == null) {
      throw Exception('Database not initialized. Call DatabaseService.initialize() first.');
    }
    return _companyBox!;
  }

  /// Close all boxes
  static Future<void> close() async {
    await _customersBox?.close();
    await _productsBox?.close();
    await _invoicesBox?.close();
    await _companyBox?.close();
  }

  /// Clear all data
  static Future<void> clearAll() async {
    await customersBox.clear();
    await productsBox.clear();
    await invoicesBox.clear();
    await companyBox.clear();
  }

  /// Get database statistics with caching
  static Map<String, int> _cachedStats = {};
  static DateTime? _lastStatsUpdate;
  
  static Map<String, int> getStats() {
    final now = DateTime.now();
    
    // Cache stats for 5 seconds to avoid repeated calculations
    if (_cachedStats.isEmpty || 
        _lastStatsUpdate == null || 
        now.difference(_lastStatsUpdate!).inSeconds > 5) {
      _cachedStats = {
        'customers': customersBox.length,
        'products': productsBox.length,
        'invoices': invoicesBox.length,
        'company': companyBox.length,
      };
      _lastStatsUpdate = now;
    }
    
    return Map.from(_cachedStats);
  }
  
  /// Clear stats cache
  static void clearStatsCache() {
    _cachedStats.clear();
    _lastStatsUpdate = null;
  }

  /// Backup data to JSON
  static Map<String, dynamic> backupData() {
    return {
      'customers': customersBox.values.map((e) => e.toJson()).toList(),
      'products': productsBox.values.map((e) => e.toJson()).toList(),
      'invoices': invoicesBox.values.map((e) => e.toJson()).toList(),
      'company': companyBox.values.map((e) => e.toJson()).toList(),
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  /// Restore data from JSON
  static Future<void> restoreData(Map<String, dynamic> data) async {
    // Clear existing data
    await clearAll();

    // Restore customers
    if (data['customers'] != null) {
      for (final customerData in data['customers']) {
        final customer = Customer.fromJson(customerData);
        await customersBox.put(customer.id, customer);
      }
    }

    // Restore products
    if (data['products'] != null) {
      for (final productData in data['products']) {
        final product = Product.fromJson(productData);
        await productsBox.put(product.id, product);
      }
    }

    // Restore invoices
    if (data['invoices'] != null) {
      for (final invoiceData in data['invoices']) {
        final invoice = Invoice.fromJson(invoiceData);
        await invoicesBox.put(invoice.id, invoice);
      }
    }

    // Restore company
    if (data['company'] != null) {
      for (final companyData in data['company']) {
        final company = Company.fromJson(companyData);
        await companyBox.put(company.id, company);
      }
    }
  }
}
