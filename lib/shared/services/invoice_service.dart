import 'package:hive_flutter/hive_flutter.dart';
import '../models/invoice.dart';
import '../models/customer.dart';

class InvoiceService {
  static const String _boxName = 'invoices';
  static Box<Invoice>? _box;

  static Future<void> initialize() async {
    _box = await Hive.openBox<Invoice>(_boxName);
  }

  static Box<Invoice> get box {
    if (_box == null) {
      throw Exception('InvoiceService not initialized. Call initialize() first.');
    }
    return _box!;
  }

  // Create a new invoice
  static Future<Invoice> createInvoice(Invoice invoice) async {
    await box.put(invoice.id, invoice);
    return invoice;
  }

  // Get all invoices
  static List<Invoice> getAllInvoices() {
    return box.values.toList();
  }

  // Get invoice by ID
  static Invoice? getInvoiceById(String id) {
    return box.get(id);
  }

  // Get invoice by number
  static Invoice? getInvoiceByNumber(String invoiceNumber) {
    return box.values.firstWhere(
      (invoice) => invoice.invoiceNumber == invoiceNumber,
      orElse: () => throw StateError('No invoice found with number: $invoiceNumber'),
    );
  }

  // Update invoice
  static Future<Invoice> updateInvoice(Invoice invoice) async {
    await box.put(invoice.id, invoice);
    return invoice;
  }

  // Delete invoice
  static Future<void> deleteInvoice(String id) async {
    await box.delete(id);
  }

  // Search invoices
  static List<Invoice> searchInvoices(String query) {
    if (query.isEmpty) return getAllInvoices();
    
    return box.values.where((invoice) {
      return invoice.invoiceNumber.toLowerCase().contains(query.toLowerCase()) ||
             invoice.customer.name.toLowerCase().contains(query.toLowerCase()) ||
             (invoice.customer.email?.toLowerCase().contains(query.toLowerCase()) ?? false);
    }).toList();
  }


  // Get invoices by payment status
  static List<Invoice> getInvoicesByPaymentStatus(PaymentStatus paymentStatus) {
    return box.values.where((invoice) => invoice.paymentStatus == paymentStatus).toList();
  }

  // Get invoices by customer
  static List<Invoice> getInvoicesByCustomer(String customerId) {
    return box.values.where((invoice) => invoice.customer.id == customerId).toList();
  }


  // Get paid invoices
  static List<Invoice> getPaidInvoices() {
    return getInvoicesByPaymentStatus(PaymentStatus.paid);
  }

  // Get pending invoices
  static List<Invoice> getPendingInvoices() {
    return getInvoicesByPaymentStatus(PaymentStatus.pending);
  }

  // Get overdue invoices (simplified - no due date concept)
  static List<Invoice> getOverdueInvoices() {
    return []; // No overdue concept in simplified invoices
  }

  // Get invoice statistics
  static Map<String, dynamic> getInvoiceStats() {
    final invoices = getAllInvoices();
    final paidInvoices = getPaidInvoices();
    final pendingInvoices = getPendingInvoices();
    final overdueInvoices = getOverdueInvoices();
    
    final totalRevenue = paidInvoices.fold(0.0, (sum, invoice) => sum + invoice.totalAmount);
    final pendingAmount = pendingInvoices.fold(0.0, (sum, invoice) => sum + invoice.totalAmount);
    final overdueAmount = overdueInvoices.fold(0.0, (sum, invoice) => sum + invoice.totalAmount);
    
    return {
      'totalInvoices': invoices.length,
      'paidInvoices': paidInvoices.length,
      'pendingInvoices': pendingInvoices.length,
      'overdueInvoices': overdueInvoices.length,
      'totalRevenue': totalRevenue,
      'pendingAmount': pendingAmount,
      'overdueAmount': overdueAmount,
    };
  }

  // Generate next invoice number
  static String generateInvoiceNumber() {
    final now = DateTime.now();
    final year = now.year.toString();
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    
    // Get count of invoices for today
    final todayInvoices = box.values.where((invoice) {
      final invoiceDate = invoice.issueDate;
      return invoiceDate.year == now.year &&
             invoiceDate.month == now.month &&
             invoiceDate.day == now.day;
    }).length;
    
    final sequence = (todayInvoices + 1).toString().padLeft(3, '0');
    return 'INV-$year$month$day-$sequence';
  }
}
