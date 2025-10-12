import 'package:hive_flutter/hive_flutter.dart';
import '../models/customer.dart';

class CustomerService {
  static const String _boxName = 'customers';
  static Box<Customer>? _box;

  static Future<void> initialize() async {
    _box = await Hive.openBox<Customer>(_boxName);
  }

  static Box<Customer> get box {
    if (_box == null) {
      throw Exception('CustomerService not initialized. Call initialize() first.');
    }
    return _box!;
  }

  // Create a new customer
  static Future<Customer> createCustomer(Customer customer) async {
    await box.put(customer.id, customer);
    return customer;
  }

  // Get all customers
  static List<Customer> getAllCustomers() {
    return box.values.toList();
  }

  // Get customer by ID
  static Customer? getCustomerById(String id) {
    return box.get(id);
  }

  // Update customer
  static Future<Customer> updateCustomer(Customer customer) async {
    await box.put(customer.id, customer);
    return customer;
  }

  // Delete customer
  static Future<void> deleteCustomer(String id) async {
    await box.delete(id);
  }

  // Search customers by name
  static List<Customer> searchCustomers(String query) {
    if (query.isEmpty) return getAllCustomers();
    
    return box.values.where((customer) {
      return customer.name.toLowerCase().contains(query.toLowerCase()) ||
             (customer.email?.toLowerCase().contains(query.toLowerCase()) ?? false) ||
             customer.mobile.contains(query);
    }).toList();
  }

  // Get customers by status
  static List<Customer> getCustomersByStatus(CustomerStatus status) {
    return box.values.where((customer) => customer.status == status).toList();
  }

  // Get active customers
  static List<Customer> getActiveCustomers() {
    return getCustomersByStatus(CustomerStatus.active);
  }

  // Get customer statistics
  static Map<String, dynamic> getCustomerStats() {
    final customers = getAllCustomers();
    final activeCustomers = getActiveCustomers();
    
    return {
      'totalCustomers': customers.length,
      'activeCustomers': activeCustomers.length,
      'inactiveCustomers': customers.length - activeCustomers.length,
      'totalRevenue': customers.fold(0.0, (sum, customer) => sum + customer.totalAmount),
    };
  }

  // Check if customer exists by mobile number
  static Customer? getCustomerByMobile(String mobile) {
    try {
      return box.values.firstWhere(
        (customer) => customer.mobile == mobile,
      );
    } catch (e) {
      return null;
    }
  }

  // Check if customer exists by email
  static Customer? getCustomerByEmail(String email) {
    try {
      return box.values.firstWhere(
        (customer) => customer.email?.toLowerCase() == email.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  // Check for duplicate mobile (excluding specific customer ID for updates)
  static bool isDuplicateMobile(String mobile, {String? excludeId}) {
    return box.values.any(
      (customer) => customer.mobile == mobile && customer.id != excludeId,
    );
  }

  // Check for duplicate email (excluding specific customer ID for updates)
  static bool isDuplicateEmail(String email, {String? excludeId}) {
    if (email.isEmpty) return false;
    return box.values.any(
      (customer) => 
        customer.email?.toLowerCase() == email.toLowerCase() && 
        customer.id != excludeId,
    );
  }
}
