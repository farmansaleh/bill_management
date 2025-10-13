import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../shared/models/customer.dart';
import '../../../shared/services/customer_service.dart';
import '../../../shared/services/database_service.dart';

/// Customer list provider with lazy loading
final customerListProvider = FutureProvider<List<Customer>>((ref) async {
  // Wait for database initialization before loading data
  await DatabaseService.waitForInitialization();
  return CustomerService.getAllCustomers();
});

/// Customer search provider
final customerSearchProvider = StateProvider<String>((ref) => '');

/// Filtered customers provider
final filteredCustomersProvider = Provider<List<Customer>>((ref) {
  final searchQuery = ref.watch(customerSearchProvider);
  final customers = ref.watch(customerListProvider).value ?? [];
  
  if (searchQuery.isEmpty) return customers;
  
  return customers.where((customer) {
    return customer.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
           (customer.email?.toLowerCase().contains(searchQuery.toLowerCase()) ?? false) ||
           customer.mobile.contains(searchQuery);
  }).toList();
});

/// Customer statistics provider
final customerStatsProvider = Provider<Map<String, dynamic>>((ref) {
  final customers = ref.watch(customerListProvider).value ?? [];
  
  final activeCustomers = customers.where((c) => c.status == CustomerStatus.active).length;
  final totalRevenue = customers.fold(0.0, (sum, customer) => sum + customer.totalAmount);
  
  return {
    'totalCustomers': customers.length,
    'activeCustomers': activeCustomers,
    'totalRevenue': totalRevenue,
  };
});

/// Customer notifier for CRUD operations
class CustomerNotifier extends StateNotifier<AsyncValue<List<Customer>>> {
  CustomerNotifier() : super(const AsyncValue.loading()) {
    _loadCustomers();
  }

  Future<void> _loadCustomers() async {
    try {
      // Wait for database initialization before loading
      await DatabaseService.waitForInitialization();
      final customers = await CustomerService.getAllCustomers();
      state = AsyncValue.data(customers);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> addCustomer({
    required String name,
    required String mobile,
    String? email,
    String? notes,
    CustomerStatus status = CustomerStatus.active,
  }) async {
    try {
      // Check for duplicate mobile number
      if (CustomerService.isDuplicateMobile(mobile)) {
        throw Exception('A customer with this mobile number already exists');
      }

      // Check for duplicate email if provided
      if (email != null && email.isNotEmpty && CustomerService.isDuplicateEmail(email)) {
        throw Exception('A customer with this email already exists');
      }

      final customer = Customer(
        id: const Uuid().v4(),
        name: name,
        mobile: mobile,
        email: email,
        notes: notes,
        status: status,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await CustomerService.createCustomer(customer);
      await _loadCustomers();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow; // Rethrow so UI can show specific error message
    }
  }

  Future<void> updateCustomer(Customer customer) async {
    try {
      // Check for duplicate mobile number (excluding current customer)
      if (CustomerService.isDuplicateMobile(customer.mobile, excludeId: customer.id)) {
        throw Exception('Another customer with this mobile number already exists');
      }

      // Check for duplicate email if provided (excluding current customer)
      if (customer.email != null && 
          customer.email!.isNotEmpty && 
          CustomerService.isDuplicateEmail(customer.email!, excludeId: customer.id)) {
        throw Exception('Another customer with this email already exists');
      }

      final updatedCustomer = customer.copyWith(updatedAt: DateTime.now());
      await CustomerService.updateCustomer(updatedCustomer);
      await _loadCustomers();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow; // Rethrow so UI can show specific error message
    }
  }

  Future<void> deleteCustomer(String id) async {
    try {
      await CustomerService.deleteCustomer(id);
      await _loadCustomers();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> refresh() async {
    await _loadCustomers();
  }
}

final customerNotifierProvider = StateNotifierProvider<CustomerNotifier, AsyncValue<List<Customer>>>(
  (ref) => CustomerNotifier(),
);
