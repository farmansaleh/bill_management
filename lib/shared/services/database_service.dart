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

  /// Initialize the database
  static Future<void> initialize() async {
    await Hive.initFlutter();
    
    // Register adapters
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

    // Open boxes
    _customersBox = await Hive.openBox<Customer>(_customersBoxName);
    _productsBox = await Hive.openBox<Product>(_productsBoxName);
    _invoicesBox = await Hive.openBox<Invoice>(_invoicesBoxName);
    _companyBox = await Hive.openBox<Company>(_companyBoxName);
    
    // Initialize services
    await CustomerService.initialize();
    await ProductService.initialize();
    await InvoiceService.initialize();
  }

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

  /// Get database statistics
  static Map<String, int> getStats() {
    return {
      'customers': customersBox.length,
      'products': productsBox.length,
      'invoices': invoicesBox.length,
      'company': companyBox.length,
    };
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
