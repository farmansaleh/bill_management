import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../shared/models/invoice.dart';
import '../../../shared/models/customer.dart';
import '../../../shared/models/invoice_item.dart';
import '../../../shared/models/specification.dart';
import '../../../shared/services/invoice_service.dart';
import '../../../shared/services/database_service.dart';

/// Invoice list provider with lazy loading
final invoiceListProvider = FutureProvider<List<Invoice>>((ref) async {
  // Wait for database initialization before loading data
  await DatabaseService.waitForInitialization();
  return InvoiceService.getAllInvoices();
});

/// Invoice search provider
final invoiceSearchProvider = StateProvider<String>((ref) => '');

/// Filtered invoices provider
final filteredInvoicesProvider = Provider<List<Invoice>>((ref) {
  final searchQuery = ref.watch(invoiceSearchProvider);
  final invoices = ref.watch(invoiceListProvider).value ?? [];
  
  if (searchQuery.isEmpty) return invoices;
  
  return invoices.where((invoice) {
    return invoice.invoiceNumber.toLowerCase().contains(searchQuery.toLowerCase()) ||
           invoice.customer.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
           (invoice.customer.email?.toLowerCase().contains(searchQuery.toLowerCase()) ?? false);
  }).toList();
});

/// Invoice statistics provider
final invoiceStatsProvider = Provider<Map<String, dynamic>>((ref) {
  final invoices = ref.watch(invoiceListProvider).value ?? [];
  
  final totalRevenue = invoices
      .fold(0.0, (sum, invoice) => sum + invoice.totalAmount);
  
  return {
    'totalInvoices': invoices.length,
    'totalRevenue': totalRevenue,
  };
});

/// Invoice notifier for CRUD operations
class InvoiceNotifier extends StateNotifier<AsyncValue<List<Invoice>>> {
  InvoiceNotifier() : super(const AsyncValue.loading()) {
    _loadInvoices();
  }

  Future<void> _loadInvoices() async {
    try {
      // Wait for database initialization before loading
      await DatabaseService.waitForInitialization();
      final invoices = InvoiceService.getAllInvoices();
      state = AsyncValue.data(invoices);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> addInvoice({
    required String invoiceNumber,
    required Customer customer,
    required List<InvoiceItem> items,
    required DateTime issueDate,
    double subtotal = 0.0,
    double taxRate = 0.0,
    double taxAmount = 0.0,
    double discountAmount = 0.0,
    double totalAmount = 0.0,
    String? notes,
    String? terms,
    String? paymentTerms,
    List<Specification> specifications = const [],
    String? deliveryAddress,
  }) async {
    try {
      final invoice = Invoice(
        id: const Uuid().v4(),
        invoiceNumber: invoiceNumber,
        customer: customer,
        items: items,
        issueDate: issueDate,
        subtotal: subtotal,
        taxRate: taxRate,
        taxAmount: taxAmount,
        discountAmount: discountAmount,
        totalAmount: totalAmount,
        notes: notes,
        terms: terms,
        paymentTerms: paymentTerms,
        specifications: specifications,
        deliveryAddress: deliveryAddress,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await InvoiceService.createInvoice(invoice);
      await _loadInvoices();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> updateInvoice(Invoice invoice) async {
    try {
      final updatedInvoice = invoice.copyWith(updatedAt: DateTime.now());
      await InvoiceService.updateInvoice(updatedInvoice);
      await _loadInvoices();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> deleteInvoice(String id) async {
    try {
      await InvoiceService.deleteInvoice(id);
      await _loadInvoices();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> refresh() async {
    await _loadInvoices();
  }
}

final invoiceNotifierProvider = StateNotifierProvider<InvoiceNotifier, AsyncValue<List<Invoice>>>(
  (ref) => InvoiceNotifier(),
);
