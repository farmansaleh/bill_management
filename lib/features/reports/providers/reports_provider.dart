import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/invoice.dart';
import '../../../shared/models/customer.dart';
import '../../../shared/models/product.dart';
import '../../invoices/providers/invoice_provider.dart';
import '../../customers/providers/customer_provider.dart';
import '../../products/providers/product_provider.dart';

/// Report statistics provider
final reportStatsProvider = Provider<ReportStats>((ref) {
  final invoices = ref.watch(invoiceNotifierProvider).value ?? [];
  final customers = ref.watch(customerNotifierProvider).value ?? [];
  final products = ref.watch(productNotifierProvider).value ?? [];

  return ReportStats.calculate(
    invoices: invoices,
    customers: customers,
    products: products,
  );
});

/// Sales report by period provider
final salesReportProvider = Provider.family<SalesReport, DateRange>((ref, dateRange) {
  final invoices = ref.watch(invoiceNotifierProvider).value ?? [];
  
  final filteredInvoices = invoices.where((invoice) {
    return invoice.issueDate.isAfter(dateRange.start) &&
           invoice.issueDate.isBefore(dateRange.end);
  }).toList();

  return SalesReport.calculate(filteredInvoices);
});

/// Report statistics model
class ReportStats {
  final int totalInvoices;
  final int paidInvoices;
  final int pendingInvoices;
  final int overdueInvoices;
  final double totalRevenue;
  final double pendingRevenue;
  final double averageInvoiceValue;
  final int totalCustomers;
  final int activeCustomers;
  final int totalProducts;

  ReportStats({
    required this.totalInvoices,
    required this.paidInvoices,
    required this.pendingInvoices,
    required this.overdueInvoices,
    required this.totalRevenue,
    required this.pendingRevenue,
    required this.averageInvoiceValue,
    required this.totalCustomers,
    required this.activeCustomers,
    required this.totalProducts,
  });

  factory ReportStats.calculate({
    required List<Invoice> invoices,
    required List<Customer> customers,
    required List<Product> products,
  }) {
    final paidInvoices = invoices.where((i) => i.paymentStatus == PaymentStatus.paid).length;
    final pendingInvoices = invoices.where((i) => i.paymentStatus == PaymentStatus.pending).length;
    final overdueInvoices = invoices.where((i) => i.isOverdue && i.paymentStatus != PaymentStatus.paid).length;

    final totalRevenue = invoices
        .where((i) => i.paymentStatus == PaymentStatus.paid)
        .fold(0.0, (sum, invoice) => sum + invoice.totalAmount);

    final pendingRevenue = invoices
        .where((i) => i.paymentStatus == PaymentStatus.pending)
        .fold(0.0, (sum, invoice) => sum + invoice.totalAmount);

    final averageInvoiceValue = invoices.isEmpty ? 0.0 : totalRevenue / paidInvoices;

    final activeCustomers = customers.where((c) => c.status == CustomerStatus.active).length;

    return ReportStats(
      totalInvoices: invoices.length,
      paidInvoices: paidInvoices,
      pendingInvoices: pendingInvoices,
      overdueInvoices: overdueInvoices,
      totalRevenue: totalRevenue,
      pendingRevenue: pendingRevenue,
      averageInvoiceValue: averageInvoiceValue,
      totalCustomers: customers.length,
      activeCustomers: activeCustomers,
      totalProducts: products.length,
    );
  }
}

/// Sales report model
class SalesReport {
  final double totalSales;
  final int invoiceCount;
  final double averageValue;
  final double highestInvoice;
  final double lowestInvoice;

  SalesReport({
    required this.totalSales,
    required this.invoiceCount,
    required this.averageValue,
    required this.highestInvoice,
    required this.lowestInvoice,
  });

  factory SalesReport.calculate(List<Invoice> invoices) {
    if (invoices.isEmpty) {
      return SalesReport(
        totalSales: 0,
        invoiceCount: 0,
        averageValue: 0,
        highestInvoice: 0,
        lowestInvoice: 0,
      );
    }

    final paidInvoices = invoices.where((i) => i.paymentStatus == PaymentStatus.paid).toList();
    final totalSales = paidInvoices.fold(0.0, (sum, invoice) => sum + invoice.totalAmount);
    final amounts = paidInvoices.map((i) => i.totalAmount).toList();

    return SalesReport(
      totalSales: totalSales,
      invoiceCount: paidInvoices.length,
      averageValue: paidInvoices.isEmpty ? 0 : totalSales / paidInvoices.length,
      highestInvoice: amounts.isEmpty ? 0 : amounts.reduce((a, b) => a > b ? a : b),
      lowestInvoice: amounts.isEmpty ? 0 : amounts.reduce((a, b) => a < b ? a : b),
    );
  }
}

/// Date range model
class DateRange {
  final DateTime start;
  final DateTime end;

  DateRange({required this.start, required this.end});

  factory DateRange.today() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = DateTime(now.year, now.month, now.day, 23, 59, 59);
    return DateRange(start: start, end: end);
  }

  factory DateRange.thisWeek() {
    final now = DateTime.now();
    final weekday = now.weekday;
    final start = now.subtract(Duration(days: weekday - 1));
    final end = start.add(const Duration(days: 6, hours: 23, minutes: 59, seconds: 59));
    return DateRange(
      start: DateTime(start.year, start.month, start.day),
      end: end,
    );
  }

  factory DateRange.thisMonth() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, 1);
    final end = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
    return DateRange(start: start, end: end);
  }

  factory DateRange.thisYear() {
    final now = DateTime.now();
    final start = DateTime(now.year, 1, 1);
    final end = DateTime(now.year, 12, 31, 23, 59, 59);
    return DateRange(start: start, end: end);
  }

  factory DateRange.lastMonth() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month - 1, 1);
    final end = DateTime(now.year, now.month, 0, 23, 59, 59);
    return DateRange(start: start, end: end);
  }

  factory DateRange.lastYear() {
    final now = DateTime.now();
    final start = DateTime(now.year - 1, 1, 1);
    final end = DateTime(now.year - 1, 12, 31, 23, 59, 59);
    return DateRange(start: start, end: end);
  }
}


